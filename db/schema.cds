namespace evat;

entity BillingDocuments {
    key BillingDocument : String(20);
    SDDocumentCategory  : String(2);
    eVATStatus          : String(10);
    BillingCategory     : String(2);
    BillingType         : String(4);
    CreatedBy           : String(20);
    CreatedOn           : Date;
    Time                : Time;
    ChangedOn           : DateTime;
    Cancelled           : Boolean;
}