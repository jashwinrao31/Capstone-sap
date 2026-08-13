const cds = require('@sap/cds');

// =====================================================
// TIER CALCULATION FUNCTION
// =====================================================
function calculateTier(totalPoints) {
    if (totalPoints >= 500) return 'Platinum';
    if (totalPoints >= 250) return 'Gold';
    if (totalPoints >= 100) return 'Silver';
    return 'Bronze';
}

module.exports = cds.service.impl(async function () {

    const { Customers, Transactions, Redemptions } = this.entities;

    // =====================================================
    // BEFORE CREATE TRANSACTION
    // =====================================================
    this.before('CREATE', Transactions, async (req) => {

        const amount = req.data.amount || 0;
        const channel = req.data.channel;

        let points = 0;

        if (channel === 'Online') {
            points = Math.floor(amount * 0.05);
        } else {
            points = Math.floor(amount * 0.03);
        }

        req.data.pointsEarned = points;
        req.data.txnDate = new Date();
    });

    // =====================================================
    // AFTER CREATE TRANSACTION
    // =====================================================
    this.after('CREATE', Transactions, async (data, req) => {

        const tx = cds.transaction(req);

        const customer = await tx.run(
            SELECT.one.from(Customers)
                .where({ ID: data.customer_ID })
        );

        if (customer) {

            // ADD THIS
            const newTotal =
                customer.totalPoints + data.pointsEarned;

            await tx.run(
                UPDATE(Customers)
                    .set({
                        totalPoints: newTotal,
                        tier: calculateTier(newTotal)
                    })
                    .where({ ID: data.customer_ID })
            );
        }
    });

    // =====================================================
    // REDEEM POINTS ACTION
    // =====================================================
    this.on('redeemPoints', async (req) => {

        const customerID = req.params[0].ID;

        const { pointsUsed, remarks } = req.data;

        const tx = cds.transaction(req);

        const customer = await tx.run(
            SELECT.one.from(Customers)
                .where({ ID: customerID })
        );

        if (!customer) {
            return req.error(404, 'Customer not found');
        }

        if (customer.totalPoints < pointsUsed) {
            return req.error(
                400,
                'Insufficient loyalty points'
            );
        }

        // Create redemption
        await tx.run(
            INSERT.into(Redemptions).entries({
                ID: `R${Date.now()}`,
                customer_ID: customerID,
                pointsUsed: pointsUsed,
                redeemDate: new Date(),
                remarks: remarks
            })
        );

        // ADD THIS
        const newTotal =
            customer.totalPoints - pointsUsed;

        await tx.run(
            UPDATE(Customers)
                .set({
                    totalPoints: newTotal,
                    tier: calculateTier(newTotal)
                })
                .where({ ID: customerID })
        );

        return `Successfully redeemed ${pointsUsed} points`;
    });

});