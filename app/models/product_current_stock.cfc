component extends="Model" {

    function config() {
        table("product_current_stocks");

        belongsTo(name="product", model="product", foreignKey="product_id");
        belongsTo(name="warehouse", model="warehouse", foreignKey="warehouse_id");

        validatesPresenceOf(properties="product_id,warehouse_id");
        validatesNumericalityOf(property="current_stock", onlyInteger=true);
    }
    public function updateStock(required numeric product_id, required numeric newStock) {
        var record = this.findOne(where="product_id = #arguments.product_id#");
        if (isNull(record)) {
            return this.create({
                product_id = arguments.product_id,
                current_stock = arguments.newStock
            });
        } else {

            return record.update({
                current_stock = arguments.newStock
            });
        }
    }
}