component extends="Model" {

    function config() {

        table("users");

        /**
        * RELATIONSHIPS
        */
        belongsTo(name="role", model="role", foreignKey="role_id");
        hasMany(name="inventoryTransactions", model="inventory_transaction", foreignKey="user_id");

        /**
        * VALIDATIONS
        */
        validatesPresenceOf(properties="name, email, password, role_id");

        validatesFormatOf(properties="email", type="email");

        validatesUniquenessOf(properties="email");

    }

}
