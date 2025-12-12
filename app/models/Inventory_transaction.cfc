component extends="Model" {

    function config() {
        table("inventory_transactions");

        hasMany(name="inventory_movement", model="inventory_movement", foreignKey="inventory_transactions_id");

        belongsTo(name="product", model="product", foreignKey="product_id");
        belongsTo(name="warehouse", model="warehouse", foreignKey="warehouse_id");
        belongsTo(name="user", model="user", foreignKey="user_id");
        belongsTo(name="supplier", model="supplier", foreignKey="supplier_id", joinType="left");
        belongsTo(name="customer", model="customer", foreignKey="customer_id", joinType="left");
      
}
       
    function afterCreate() {

        productStock = model("product_current_stock").findOne(
            where = "product_id = #this.product_id# AND warehouse_id = #this.warehouse_id#"
        );

        if (!isObject(productStock)) {
            productStock = model("product_current_stock").create({
                product_id   = this.product_id,
                warehouse_id = this.warehouse_id,
                current_stock = 0
            });
        }

        currentStock = val(productStock.current_stock);
        qty = val(this.qty);

        switch (this.transaction_type) {
            case "in":  newBalance = currentStock + qty; break;
            case "out": newBalance = currentStock - qty; break;
            default:    newBalance = currentStock;
        }

        productStock.update({ current_stock = newBalance });

        model("inventory_movement").create({ 
            inventory_transactions_id = this.id,
            product_id  = this.product_id,
            warehouse_id = this.warehouse_id,
            movement_type = this.transaction_type,
            reference  = this.reference_no,
            qty = qty,
            balance_after = newBalance
        })

    }
}
