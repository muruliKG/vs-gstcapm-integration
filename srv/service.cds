using { evat as db } from '../db/schema';

service EVATService {

    entity BillingDocuments
        as projection on db.BillingDocuments
        actions {
            action SubmitEVAT() returns String;
            action CallBack() returns String;
        };

}
annotate EVATService.BillingDocuments with @(
    UI.LineItem: [
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'EVATService.SubmitEVAT',
            Label: 'Submit eVAT'
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'EVATService.CallBack',
            Label: 'Callback'
        }
    ]
);