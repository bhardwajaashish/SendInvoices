const cds = require('@sap/cds');

module.exports = class InvoiceService extends cds.ApplicationService {

    init() {
        const { Invoices } = this.entities;

        this.on('sendInvoices', async (req) => {
            const { startDate, endDate } = req.data;

            if (!startDate || !endDate) {
                return req.reject(400, 'Both startDate and endDate are required.');
            }
            if (startDate > endDate) {
                return req.reject(400, 'startDate must be before or equal to endDate.');
            }

            // Fetch all Paid invoices in the given date range, expanding the Customer
            const invoices = await SELECT.from(Invoices)
                .columns('ID', 'InvoiceDate', 'Amount', 'Status',
                    { ref: ['Customer'], expand: ['ID', 'Name', 'Email'] })
                .where({
                    Status: 'Paid',
                    InvoiceDate: { '>=': startDate, '<=': endDate }
                });

            if (invoices.length === 0) {
                return { count: 0, message: 'No paid invoices found in the given date range.' };
            }

            // Simulate sending each invoice
            for (const inv of invoices) {
                const customerName = inv.Customer?.Name ?? 'Unknown';
                const customerEmail = inv.Customer?.Email ?? 'no-email';
                console.log(
                    `[SendInvoice] Sending Invoice ${inv.ID} ` +
                    `(Date: ${inv.InvoiceDate}, Amount: ${inv.Amount}) ` +
                    `to ${customerName} <${customerEmail}>`
                );
            }

            const message = `Successfully sent ${invoices.length} invoice(s).`;
            console.log(`[SendInvoice] ${message}`);
            return { count: invoices.length, message };
        });

        return super.init();
    }
};
