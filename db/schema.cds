namespace ac.manufacturing;

using { cuid, managed } from '@sap/cds/common';

entity Customers : cuid, managed {
    Name   : String(100)  @mandatory;
    Email  : String(150)  @mandatory;
    Region : String(50);
    Invoices : Association to many Invoices on Invoices.Customer = $self;
}

entity Products : cuid, managed {
    Model       : String(100) @mandatory;
    CapacityBTU : Integer;
    UnitPrice   : Decimal(10,2);
}

entity Invoices : cuid, managed {
    InvoiceDate : Date        @mandatory;
    Amount      : Decimal(12,2);
    Status      : String(20)  @assert.range enum { Draft; Sent; Paid; Cancelled };
    Customer    : Association to Customers;
}
