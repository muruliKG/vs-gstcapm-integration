require('dotenv').config();
const cds = require('@sap/cds');
const axios = require('axios');

module.exports = cds.service.impl(function () {

  const { BillingDocuments } = this.entities;

  this.on("SubmitEVAT", async (req) => {

    const BillingDocument = req.params[0].BillingDocument;
    const tx = cds.transaction(req);

    const doc = await tx.read(BillingDocuments)
      .where({ BillingDocument });

    if (!doc.length)
      return req.error(404, "Document not found");

    if (doc[0].eVATStatus === "Completed")
      return req.error(400, "Already Completed");

    // 🔥 Convert to GST API format
    const payload = {
      invoiceNo: doc[0].BillingDocument,
      invoiceDate: doc[0].CreatedOn,
      customer: doc[0].CreatedBy
    };

    try {

      const response = await axios.post(
        `${process.env.EVAT_BASE_URL}/v1/submit`,
        payload,
        {
          headers: {
            Authorization: `Bearer ${process.env.EVAT_TOKEN}`,
            'x-api-key': process.env.EVAT_API_KEY,
            'Content-Type': 'application/json'
          }
        }
      );

      // Update based on API response
      await tx.update(BillingDocuments)
        .set({ eVATStatus: "Submitted" })
        .where({ BillingDocument });

      return response.data;

    } catch (error) {

      await tx.update(BillingDocuments)
        .set({ eVATStatus: "Error" })
        .where({ BillingDocument });

      return req.error(500, error.message);
    }

  });

});