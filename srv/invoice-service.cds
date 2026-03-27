using ac.manufacturing from '../db/schema';

service InvoiceService @(path: '/invoice') {

    entity Customers as projection on manufacturing.Customers;
    entity Products  as projection on manufacturing.Products;
    entity Invoices  as projection on manufacturing.Invoices {
        *,
        case Status
            when 'Paid'       then 3  // green
            when 'Sent'       then 2  // yellow
            when 'Draft'      then 0  // neutral
            when 'Cancelled'  then 1  // red
        end as StatusCriticality : Integer
    };

    // Custom action to simulate sending invoices to customers
    action sendInvoices(startDate : Date, endDate : Date) returns {
        count : Integer;
        message : String;
    };
}
