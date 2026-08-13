sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"capstone/loyalty/ui/loyalty/test/integration/pages/CustomersList.gen",
	"capstone/loyalty/ui/loyalty/test/integration/pages/CustomersObjectPage.gen"
], function (JourneyRunner, CustomersListGenerated, CustomersObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('capstone/loyalty/ui/loyalty') + '/test/flp.html#app-preview',
        pages: {
			onTheCustomersListGenerated: CustomersListGenerated,
			onTheCustomersObjectPageGenerated: CustomersObjectPageGenerated
        },
        async: true
    });

    return runner;
});

