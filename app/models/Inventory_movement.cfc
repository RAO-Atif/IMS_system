component extends="Model" {
    function config() {
        table("inventory_movements");
        belongsTo(name="inventory_transaction",
        model="inventory_transaction",
        foreignKey="inventory_transactions_id");
        belongsTo(name="product", model="product", foreignKey="product_id");
    }
    function afterCreate() {
        updateStock();
    }
    private function updateStock() {
    
        transaction = model("inventory_transaction").findByKey(this.inventory_transactions_id);
        qty = transaction.quantity;
        productID = transaction.product_id;
        type = transaction.transaction_type;
        productStock = model("product_current_stock").findOne(
        where="product_id = #productID#"
        );
        if (!productStock) {
            productStock = model("product_current_stock").create({
                product_id = productID,
                quantity   = 0
            });
        }
        switch (type) {
            case "in":
                productStock.update({ quantity = productStock.quantity + qty });
                break;
            case "out":
                productStock.update({ quantity = productStock.quantity - qty });
                break;
        }
    }
}







