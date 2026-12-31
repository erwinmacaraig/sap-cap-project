namespace my.LDOshop;

entity Books {
    key ID: Integer;
        title: String;
        stock: Integer;

}

entity Customers {
    key ID: UUID;
        name: String(100) not null;
        email: String(150);
        phone: String(20);
        address: String(255);
        city: String(80);
        country: String(3);
        createdAt: Timestamp default CURRENT_TIMESTAMP;
}

entity Products {
    key ID: UUID;
        name: String(100) not null;
        category: String(40);
        price: Decimal(9,2); 
        currency: String(3);
        stock: Integer default 0;
}

entity Orders {
    key ID: UUID;
        orderNo: String(20) not null;
        customer: Association to Customers;
        orderDate: Date default CURRENT_DATE;
        status: String(20) default 'NEW';
        totalNet: Decimal(12,2);
        currency: String(3);
        createdAt: Timestamp default CURRENT_TIMESTAMP;
}

entity OrderItems {
    key ID: UUID;
        order: Association to Orders not null;
        product: Association to Products not null;
        quantity: Integer not null;
        unitPrice: Decimal(9,2) not null; 
        netPrice: Decimal(12,2);
}