namespace capstone.loyalty;

using { managed } from '@sap/cds/common';

entity Customers : managed {
    key ID       : String(10);
    name         : String(100);
    email        : String(100);
    totalPoints  : Integer default 0;
    tier         : String(20);

    transactions : Composition of many Transactions
        on transactions.customer = $self;

    redemptions  : Composition of many Redemptions
        on redemptions.customer = $self;
}

entity Transactions : managed {
    key ID        : String(10);
    customer      : Association to Customers;
    channel       : String(20);
    amount        : Decimal(10,2);
    txnDate       : DateTime;
    pointsEarned  : Integer default 0;
}

entity Redemptions : managed {
    key ID        : String(10);
    customer      : Association to Customers;
    pointsUsed    : Integer;
    redeemDate    : DateTime;
    remarks       : String(255);
}