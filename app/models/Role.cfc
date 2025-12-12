component extends="Model" {

    function config() {

        table("roles");

        /**
        * RELATIONSHIPS
        */
        hasMany(name="users", model="user", foreignKey="role_id");

        /**
        * VALIDATIONS
        */
        validatesPresenceOf(properties="name");

        validatesUniquenessOf(properties="name");

    }

}
