component extends="Model" {

    function config() {

        table("products");

        // Each product belongs to one category
        belongsTo(name="category",model="category",foreignKey="category_id");

        // Product stock in each warehouse
        hasMany(name="productCurrentStock",model="product_current_stock",foreignKey="product_id");

        // Supplier pricing for this product
        hasMany(name="supplierProducts",model="supplier_product",foreignKey="product_id");

        // Inventory transactions (in/out/transfer/adjustment)
        hasMany(name="inventoryTransactions",model="inventory_transaction",foreignKey="product_id");

        // Stock movement logs
        hasMany(
            name="inventoryMovement",
            model="inventory_movement",
            foreignKey="product_id"
        );

        // Required fields
        validatesPresenceOf(properties="name, sku, unit, category_id");
       

        // SKU must be unique
        validatesUniquenessOf(properties="sku");

        // QR code unique (optional)
        validatesUniquenessOf(properties="qr_code");

        // Prices must be numeric
        validatesNumericalityOf(properties="cost_price, sale_price");

        // min stock must be integer
        validatesNumericalityOf(
            properties="min_stock_level",
            onlyInteger=true
        );

    }

}
