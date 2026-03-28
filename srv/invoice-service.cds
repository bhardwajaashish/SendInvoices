using ac.manufacturing from '../db/schema';

service InvoiceService @(path: '/invoice') {

    @odata.draft.enabled
    entity Customers as projection on manufacturing.Customers;

    @readonly
    entity Products  as projection on manufacturing.Products;

    @odata.draft.enabled
    entity Invoices  as projection on manufacturing.Invoices {
        *,
        Customer.Name    as CustomerName    : String @Core.Computed,
        Customer.Email   as CustomerEmail   : String @Core.Computed,
        Customer.Region  as CustomerRegion  : String @Core.Computed,
        Product.Model    as ProductModel    : String @Core.Computed,
        case Status
            when 'Paid'       then 3  // green
            when 'Sent'       then 2  // yellow
            when 'Draft'      then 0  // neutral
            when 'Cancelled'  then 1  // red
        end as StatusCriticality : Integer
    };

    // Custom action to simulate sending invoices to customers
    action sendInvoices(startDate : Date, endDate : Date) returns {
        count   : Integer;
        message : String;
    };
}
