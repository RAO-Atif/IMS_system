component extends="Model" {

    function config() {

        table("supplier_products");

        /**
        * RELATIONSHIPS
        */
        belongsTo(name="supplier", model="supplier", foreignKey="supplier_id");
        belongsTo(name="product", model="product", foreignKey="product_id");

        /**
        * VALIDATIONS
        */
        validatesPresenceOf(properties="supplier_id, product_id, cost_price");

        validatesNumericalityOf(properties="cost_price", message="Cost price must be a number.");

        validatesNumericalityOf(properties="lead_time_days", onlyInteger=true);

        validatesUniquenessOf(
            properties="supplier_id, product_id",
            message="This supplier already has pricing for this product."
        );

    }
}
