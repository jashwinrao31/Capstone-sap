using { capstone.loyalty as db } from '../db/schema';

service LoyaltyService {

    @restrict: [
        { grant: 'READ', to: 'Customer' },
        { grant: 'ALL',  to: 'Admin' }
    ]
    entity Customers as projection on db.Customers;

    @restrict: [
        { grant: ['READ','CREATE'], to: 'RetailStaff' },
        { grant: 'ALL', to: 'Admin' }
    ]
    entity Transactions as projection on db.Transactions;

    @restrict: [
        { grant: ['READ','CREATE'], to: 'Customer' },
        { grant: 'ALL', to: 'Admin' }
    ]
    entity Redemptions as projection on db.Redemptions;
}

extend entity LoyaltyService.Customers with actions {

    @restrict: [
        { grant: 'EXECUTE', to: 'Customer' },
        { grant: 'ALL', to: 'Admin' }
    ]
    action redeemPoints(
        pointsUsed : Integer,
        remarks    : String
    ) returns String;
};