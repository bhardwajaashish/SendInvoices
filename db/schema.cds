namespace ac.manufacturing;

using { cuid, managed, Currency } from '@sap/cds/common';

entity Customers : cuid, managed {
    Name     : String(100)  @mandatory  @title: 'Customer Name';
    Email    : String(150)  @mandatory  @title: 'Email';
    Phone    : String(30)               @title: 'Phone';
    Region   : String(50)              @title: 'Region';
    Address  : String(200)             @title: 'Address';
    Invoices : Association to many Invoices on Invoices.Customer = $self;
}

entity Products : cuid, managed {
    Model       : String(100)   @mandatory  @title: 'AC Model';
    CapacityBTU : Integer                   @title: 'Capacity (BTU)';
    EnergyRating: String(10)                @title: 'Energy Rating';
    UnitPrice   : Decimal(10,2)             @title: 'Unit Price';
    Currency    : Currency                  @title: 'Currency';
}

entity Invoices : cuid, managed {
    InvoiceNo   : String(20)                @title: 'Invoice No.';
    InvoiceDate : Date          @mandatory  @title: 'Invoice Date';
    DueDate     : Date                      @title: 'Due Date';
    Quantity    : Integer                   @title: 'Quantity';
    Amount      : Decimal(12,2)             @title: 'Amount';
    Currency    : Currency                  @title: 'Currency';
    Status      : String(20)   @assert.range enum { Draft; Sent; Paid; Cancelled }  @title: 'Status';
    Customer    : Association to Customers  @title: 'Customer';
    Product     : Association to Products   @title: 'Product';
}
