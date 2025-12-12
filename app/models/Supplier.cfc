component extends="Model" {

    function config() {

        // Table name
        table("suppliers");

        /**
        * RELATIONSHIPS
        */

        // A supplier supplies many products (via supplier_products table)
        hasMany(
            name="supplierProducts",
            model="supplier_product",
            foreignKey="supplier_id"
        );

        // A supplier appears in inventory transactions (optional relationship)
        hasMany(
            name="inventoryTransactions",
            model="inventory_transaction",
            foreignKey="supplier_id"
        );


        /**
        * VALIDATIONS
        */

        // Required fields
        validatesPresenceOf(properties="name");

        // Email format validation (optional but recommended)
        validatesFormatOf(
            properties="email",
            type="email",
            message="Please enter a valid email address."
        );

        // Unique email (optional)
        validatesUniquenessOf(
            properties="email",
            message="This email is already registered."
        );

        // Phone length validation (optional)
        validatesLengthOf(
            properties="phone",
            maximum=25,
            message="Phone number cannot exceed 25 characters."
        );

    }

}
