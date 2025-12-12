component extends="Model" {

    function config() {

        table("warehouses");

        /**
        * RELATIONSHIPS
        */

        // Warehouse has product stock records
        hasMany(
            name="productCurrentStock",
            model="product_current_stock",
            foreignKey="warehouse_id"
        );

        // Warehouse participates in inventory transactions
        hasMany(
            name="inventoryTransactions",
            model="inventory_transaction",
            foreignKey="warehouse_id"
        );

        // Warehouse has many inventory movement logs
        hasMany(
            name="inventoryMovement",
            model="inventory_movement",
            foreignKey="warehouse_id"
        );


        /**
        * VALIDATIONS
        */

        // Required fields
        validatesPresenceOf(properties="name,code");

        // Unique name and code
        validatesUniquenessOf(properties="name,code");

        // Limit code length
        validatesLengthOf(properties="code", maximum=20);

    }

}
