using LoyaltyService as service from '../../srv/loyalty-service';

annotate service.Customers with @(

    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [

            {
                $Type : 'UI.DataField',
                Label : 'Name',
                Value : name
            },

            {
                $Type : 'UI.DataField',
                Label : 'Email',
                Value : email
            },

            {
                $Type : 'UI.DataField',
                Label : 'Total Points',
                Value : totalPoints
            },

            {
                $Type : 'UI.DataField',
                Label : 'Tier',
                Value : tier
            }
        ]
    },

    UI.Facets : [

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneralInfo',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'TransactionsFacet',
            Label : 'Transactions',
            Target : 'transactions/@UI.LineItem'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'RedemptionsFacet',
            Label : 'Redemptions',
            Target : 'redemptions/@UI.LineItem'
        }
    ],

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Name',
            Value : name
        },

        {
            $Type : 'UI.DataField',
            Label : 'Email',
            Value : email
        },

        {
            $Type : 'UI.DataField',
            Label : 'Total Points',
            Value : totalPoints
        },

        {
            $Type : 'UI.DataField',
            Label : 'Tier',
            Value : tier
        }
    ],

    UI.Identification : [

        {
            $Type : 'UI.DataFieldForAction',
            Action : 'LoyaltyService.redeemPoints',
            Label : 'Redeem Points'
        }
    ]
);

annotate service.Transactions with @(

    Capabilities.InsertRestrictions : {
        Insertable : true
    },

    Capabilities.UpdateRestrictions : {
        Updatable : true
    },

    Capabilities.DeleteRestrictions : {
        Deletable : true
    },

    UI.CreateHidden : false,

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Channel',
            Value : channel
        },

        {
            $Type : 'UI.DataField',
            Label : 'Amount',
            Value : amount
        },

        {
            $Type : 'UI.DataField',
            Label : 'Points Earned',
            Value : pointsEarned
        },

        {
            $Type : 'UI.DataField',
            Label : 'Transaction Date',
            Value : txnDate
        }
    ]
);

annotate service.Redemptions with @(

    Capabilities.InsertRestrictions : {
        Insertable : true
    },

    Capabilities.UpdateRestrictions : {
        Updatable : true
    },

    Capabilities.DeleteRestrictions : {
        Deletable : true
    },

    UI.CreateHidden : false,

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Points Used',
            Value : pointsUsed
        },

        {
            $Type : 'UI.DataField',
            Label : 'Redeem Date',
            Value : redeemDate
        },

        {
            $Type : 'UI.DataField',
            Label : 'Remarks',
            Value : remarks
        }
    ]
);