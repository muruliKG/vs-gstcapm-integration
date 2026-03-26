using EVATService from './service';

annotate EVATService.BillingDocuments with 

    @UI.lineItem: [
        { $Type: 'UI.DataField', Value: BillingDocument },
        { $Type: 'UI.DataField', Value: eVATStatus },
        { $Type: 'UI.DataField', Value: BillingCategory },
        { $Type: 'UI.DataField', Value: BillingType },
        { $Type: 'UI.DataField', Value: CreatedBy },
        { $Type: 'UI.DataField', Value: CreatedOn },
        { $Type: 'UI.DataField', Value: Cancelled }
    ]

    @UI.selectionFields: [
        BillingDocument,
        eVATStatus,
        BillingType,
        CreatedBy,
        CreatedOn
    ]

