const cds = require('@sap/cds');
const { SELECT, UPDATE } = require('@sap/cds/lib/ql/cds-ql');

class CatalogService extends cds.ApplicationService
{
    init()
    {
        const { Books } = this.entities;

        // Add discount for overstocked books
        this.after('READ', Books, this.grantDiscount);

        // Reduce stock of the ordered book according to the ordered quantity
        this.on('submitOrder', this.reduceStock);

        return super.init();
        /**
         * return super.init(); Ensures the CAP framework finishes:
         * Registering your handlers
         * Connecting your service to HTTP routes
         * Enabling built-in features (like ETags, drafts, etc.)
         */
    }

    grantDiscount(results)
    {
        for(let b of results)
        {
            if(b.stock > 200)
            {
                b.title += '-- 11% Discount'
            }
        }
    }

    async reduceStock(req)
    {
        const { Books } = this.entities;
        const { book, quantity } = req.data;

        if(quantity < 1)
        {
            // return req.error('The quantity must be at least 1');
            return req.error('INVALID_QUANTITY');            
        }

        // let stock = 10;
        // return { stock };

        // In MS SQL: SELECT stock FROM Books WHERE ID = :book LIMIT 1;
        const b = await SELECT.one.from(Books).where({ID: book}).columns(b => {b.stock});

        if (!b)
        {
            // return req.error(`Book with ID ${book} does not exist.`);
            return req.error('BOOK_NOT_FOUND', [book]);
        }

        let { stock } = b;
        if (quantity > stock)
        {
            // return req.error(`${quantity} exceeds stock ${book} does not exist.`);
            return req.error('ORDER_EXCEEDS_STOCK', [quantity, stock, book]);
        }

        // In a query: UPDATE Books SET stock = stock - :quantityWHERE ID = :book;
        await UPDATE(Books).where({ ID:book }).with({ stock: { '-=': quantity } });
        return { stock: stock - quantity};

    }

}

module.exports = CatalogService;