using InvoiceService as service from '../../srv/invoice-service';

// ===================================================================
//  INVOICES – List Report + Object Page
// ===================================================================

annotate service.Invoices with @(

    UI: {
        // ---------- Header ----------
        HeaderInfo: {
            TypeName       : 'Invoice',
            TypeNamePlural : 'Invoices',
            Title          : { Value: InvoiceNo },
            Description    : { Value: CustomerName }
        },

        // ---------- Filter Bar ----------
        SelectionFields: [
            InvoiceNo,
            InvoiceDate,
            Status,
            Customer_ID,
            Product_ID,
            Amount
        ],

        // ---------- List Report Table ----------
        LineItem: [
            { $Type: 'UI.DataField', Value: InvoiceNo,     Label: 'Invoice No.',  ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: InvoiceDate,   Label: 'Invoice Date', ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: CustomerName,  Label: 'Customer',     ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: ProductModel,  Label: 'Product',      ![@UI.Importance]: #Medium },
            { $Type: 'UI.DataField', Value: Quantity,       Label: 'Qty' },
            { $Type: 'UI.DataField', Value: Amount,         Label: 'Amount',       ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: Currency,       Label: 'Currency' },
            { $Type: 'UI.DataField', Value: DueDate,        Label: 'Due Date' },
            { $Type: 'UI.DataField', Value: Status,         Label: 'Status',
              Criticality: StatusCriticality,  ![@UI.Importance]: #High }
        ],

        // ---------- Object Page Header Facets ----------
        HeaderFacets: [
            { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#HeaderStatus',   Label: 'Status' },
            { $Type: 'UI.ReferenceFacet', Target: '@UI.DataPoint#Amount',          Label: 'Amount' },
            { $Type: 'UI.ReferenceFacet', Target: '@UI.DataPoint#InvoiceDate',     Label: 'Invoice Date' }
        ],

        DataPoint#Amount: {
            Value: Amount,
            Title: 'Total Amount'
        },

        DataPoint#InvoiceDate: {
            Value: InvoiceDate,
            Title: 'Invoice Date'
        },

        FieldGroup#HeaderStatus: {
            Data: [
                { $Type: 'UI.DataField', Value: Status, Criticality: StatusCriticality }
            ]
        },

        // ---------- Object Page Sections ----------
        Facets: [
            { $Type: 'UI.CollectionFacet', Label: 'General Information', ID: 'GeneralInfo',
              Facets: [
                  { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#InvoiceInfo', Label: 'Invoice Details' },
                  { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#ProductInfo',  Label: 'Product Details' }
              ]
            },
            { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#CustomerInfo', Label: 'Customer Information' },
            { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#AdminInfo',    Label: 'Administrative' }
        ],

        // --- Section: Invoice Details ---
        FieldGroup#InvoiceInfo: {
            Data: [
                { $Type: 'UI.DataField', Value: InvoiceNo,    Label: 'Invoice No.' },
                { $Type: 'UI.DataField', Value: InvoiceDate,  Label: 'Invoice Date' },
                { $Type: 'UI.DataField', Value: DueDate,      Label: 'Due Date' },
                { $Type: 'UI.DataField', Value: Quantity,      Label: 'Quantity' },
                { $Type: 'UI.DataField', Value: Amount,        Label: 'Amount' },
                { $Type: 'UI.DataField', Value: Currency,      Label: 'Currency' },
                { $Type: 'UI.DataField', Value: Status,        Label: 'Status', Criticality: StatusCriticality }
            ]
        },

        // --- Section: Product Details ---
        FieldGroup#ProductInfo: {
            Data: [
                { $Type: 'UI.DataField', Value: Product_ID,            Label: 'Product' },
                { $Type: 'UI.DataField', Value: Product.Model,         Label: 'AC Model' },
                { $Type: 'UI.DataField', Value: Product.CapacityBTU,   Label: 'Capacity (BTU)' },
                { $Type: 'UI.DataField', Value: Product.EnergyRating,  Label: 'Energy Rating' },
                { $Type: 'UI.DataField', Value: Product.UnitPrice,     Label: 'Unit Price' }
            ]
        },

        // --- Section: Customer Info ---
        FieldGroup#CustomerInfo: {
            Data: [
                { $Type: 'UI.DataField', Value: Customer_ID,        Label: 'Customer' },
                { $Type: 'UI.DataField', Value: Customer.Name,      Label: 'Name' },
                { $Type: 'UI.DataField', Value: Customer.Email,     Label: 'Email' },
                { $Type: 'UI.DataField', Value: Customer.Phone,     Label: 'Phone' },
                { $Type: 'UI.DataField', Value: Customer.Region,    Label: 'Region' },
                { $Type: 'UI.DataField', Value: Customer.Address,   Label: 'Address' }
            ]
        },

        // --- Section: Admin / Audit ---
        FieldGroup#AdminInfo: {
            Data: [
                { $Type: 'UI.DataField', Value: createdBy,    Label: 'Created By' },
                { $Type: 'UI.DataField', Value: createdAt,    Label: 'Created On' },
                { $Type: 'UI.DataField', Value: modifiedBy,   Label: 'Changed By' },
                { $Type: 'UI.DataField', Value: modifiedAt,   Label: 'Changed On' }
            ]
        }
    }
) {
    StatusCriticality : Integer @Core.Computed;
};

// ===================================================================
//  INVOICES – Field-level annotations & value helps
// ===================================================================

// Status value help (fixed values)
annotate service.Invoices with {
    Status @(
        Common.ValueListWithFixedValues: true,
        Common.ValueList: {
            Label: 'Status',
            CollectionPath: 'Invoices',
            Parameters: [
                { $Type: 'Common.ValueListParameterOut', LocalDataProperty: Status, ValueListProperty: 'Status' }
            ]
        }
    );
};

// Customer value help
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
                      ValueListProperty: 'Email' },
                    { $Type: 'Common.ValueListParameterDisplayOnly',
                      ValueListProperty: 'Region' }
                ]
            }
        }
    );
};

// Product value help
annotate service.Invoices with {
    Product @(
        Common: {
            Text: Product.Model,
            TextArrangement: #TextOnly,
            ValueList: {
                Label         : 'Products',
                CollectionPath: 'Products',
                Parameters    : [
                    { $Type: 'Common.ValueListParameterInOut',
                      LocalDataProperty: Product_ID,
                      ValueListProperty: 'ID' },
                    { $Type: 'Common.ValueListParameterDisplayOnly',
                      ValueListProperty: 'Model' },
                    { $Type: 'Common.ValueListParameterDisplayOnly',
                      ValueListProperty: 'CapacityBTU' },
                    { $Type: 'Common.ValueListParameterDisplayOnly',
                      ValueListProperty: 'UnitPrice' }
                ]
            }
        }
    );
};


// ===================================================================
//  CUSTOMERS – List & Object Page annotations
// ===================================================================

annotate service.Customers with @(
    UI: {
        HeaderInfo: {
            TypeName       : 'Customer',
            TypeNamePlural : 'Customers',
            Title          : { Value: Name },
            Description    : { Value: Region }
        },
        SelectionFields: [ Name, Region, Email ],
        LineItem: [
            { $Type: 'UI.DataField', Value: Name,    Label: 'Name',    ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: Email,   Label: 'Email',   ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: Phone,   Label: 'Phone' },
            { $Type: 'UI.DataField', Value: Region,  Label: 'Region',  ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: Address, Label: 'Address' }
        ],
        Facets: [
            { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#CustomerDetails', Label: 'Customer Details' },
            { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#CustomerAdmin',   Label: 'Administrative' }
        ],
        FieldGroup#CustomerDetails: {
            Data: [
                { $Type: 'UI.DataField', Value: Name,    Label: 'Name' },
                { $Type: 'UI.DataField', Value: Email,   Label: 'Email' },
                { $Type: 'UI.DataField', Value: Phone,   Label: 'Phone' },
                { $Type: 'UI.DataField', Value: Region,  Label: 'Region' },
                { $Type: 'UI.DataField', Value: Address, Label: 'Address' }
            ]
        },
        FieldGroup#CustomerAdmin: {
            Data: [
                { $Type: 'UI.DataField', Value: createdBy,  Label: 'Created By' },
                { $Type: 'UI.DataField', Value: createdAt,  Label: 'Created On' },
                { $Type: 'UI.DataField', Value: modifiedBy, Label: 'Changed By' },
                { $Type: 'UI.DataField', Value: modifiedAt, Label: 'Changed On' }
            ]
        }
    }
);

annotate service.Customers with {
    ID @(
        Common: { Text: Name, TextArrangement: #TextLast }
    );
};


// ===================================================================
//  PRODUCTS – List & Object Page annotations
// ===================================================================

annotate service.Products with @(
    UI: {
        HeaderInfo: {
            TypeName       : 'Product',
            TypeNamePlural : 'Products',
            Title          : { Value: Model },
            Description    : { Value: EnergyRating }
        },
        SelectionFields: [ Model, CapacityBTU, EnergyRating ],
        LineItem: [
            { $Type: 'UI.DataField', Value: Model,        Label: 'AC Model',        ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: CapacityBTU,   Label: 'Capacity (BTU)',  ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: EnergyRating,  Label: 'Energy Rating' },
            { $Type: 'UI.DataField', Value: UnitPrice,     Label: 'Unit Price',      ![@UI.Importance]: #High },
            { $Type: 'UI.DataField', Value: Currency,       Label: 'Currency' }
        ],
        Facets: [
            { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#ProductDetails', Label: 'Product Details' }
        ],
        FieldGroup#ProductDetails: {
            Data: [
                { $Type: 'UI.DataField', Value: Model,        Label: 'AC Model' },
                { $Type: 'UI.DataField', Value: CapacityBTU,   Label: 'Capacity (BTU)' },
                { $Type: 'UI.DataField', Value: EnergyRating,  Label: 'Energy Rating' },
                { $Type: 'UI.DataField', Value: UnitPrice,     Label: 'Unit Price' },
                { $Type: 'UI.DataField', Value: Currency,       Label: 'Currency' }
            ]
        }
    }
);

annotate service.Products with {
    ID @(
        Common: { Text: Model, TextArrangement: #TextLast }
    );
};
