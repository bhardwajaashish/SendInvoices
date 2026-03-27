using InvoiceService as service from '../../srv/invoice-service';

// --------------- Invoices List Report Annotations ---------------

annotate service.Invoices with @(
    UI: {
        // Header info shown on the object page
        HeaderInfo: {
            TypeName       : 'Invoice',
            TypeNamePlural : 'Invoices',
            Title          : { Value: ID },
            Description    : { Value: Status }
        },

        // Selection fields shown in the filter bar
        SelectionFields: [
            InvoiceDate,
            Status,
            Customer_ID
        ],

        // Columns in the list report table
        LineItem: [
            { Value: ID,           Label: 'Invoice ID' },
            { Value: InvoiceDate,  Label: 'Invoice Date' },
            { Value: Customer.Name,Label: 'Customer' },
            { Value: Amount,       Label: 'Amount',
              ![@UI.Importance]: #High },
            { Value: Status,       Label: 'Status',
              Criticality: StatusCriticality }
        ],

        // Facets for the Object Page
        Facets: [
            {
                $Type  : 'UI.ReferenceFacet',
                Label  : 'Invoice Details',
                Target : '@UI.FieldGroup#Details'
            }
        ],

        FieldGroup#Details: {
            Data: [
                { Value: ID,            Label: 'Invoice ID' },
                { Value: InvoiceDate,   Label: 'Invoice Date' },
                { Value: Amount,        Label: 'Amount' },
                { Value: Status,        Label: 'Status' },
                { Value: Customer_ID,   Label: 'Customer' },
                { Value: Customer.Name, Label: 'Customer Name' },
                { Value: Customer.Email,Label: 'Customer Email' }
            ]
        }
    }
) {
    // Virtual element for status criticality coloring
    StatusCriticality : Integer @Core.Computed;
};

// Criticality mapping via calculated element
annotate service.Invoices with {
    Status @Common.Text: Status @Common.TextArrangement: #TextOnly;
};

// --------------- Customers Value Help ---------------

annotate service.Customers with {
    ID @(
        Common: {
            Text: Name,
            TextArrangement: #TextLast
        }
    );
};

annotate service.Invoices with {
    Customer @(
        Common: {
            Text: Customer.Name,
            TextArrangement: #TextOnly,
            ValueList: {
                Label         : 'Customers',
                CollectionPath: 'Customers',
                Parameters    : [
                    { $Type: 'Common.ValueListParameterInOut',
                      LocalDataProperty: Customer_ID,
                      ValueListProperty: 'ID' },
                    { $Type: 'Common.ValueListParameterDisplayOnly',
                      ValueListProperty: 'Name' },
                    { $Type: 'Common.ValueListParameterDisplayOnly',
                      ValueListProperty: 'Region' }
                ]
            }
        }
    );
};
