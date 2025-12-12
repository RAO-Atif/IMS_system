component extends="Controller" {

	function config() {
		verifies(except="index,new,create", params="key", paramsTypes="integer", handler="objectNotFound");
	}

	/**
	* View all Users
	**/
	function index() {
		users=model("user").findAll();
	}

	/**
	* View User
	**/
	function show() {
		user=model("user").findByKey(params.key);
	}

	/**
	* Add New User
	**/
	function new() {
		user=model("user").new();
	}

	/**
	* Create User
	**/
	function create() {
		user=model("user").create(params.user);
		if(user.hasErrors()){
			renderView(action="new");
		} else {
			redirectTo(action="index", success="User successfully created");
		}
	}

	/**
	* Edit User
	**/
	function edit() {
		user=model("user").findByKey(params.key);
	}

	/**
	* Update User
	**/
	function update() {
		user=model("user").findByKey(params.key);
		if(user.update(params.user)){
			redirectTo(action="index", success="User successfully updated");
		} else {
			renderView(action="edit");
		}
	}

	/**
	* Delete User
	**/
	function delete() {
		user=model("user").deleteByKey(params.key);
		redirectTo(action="index", success="User successfully deleted");
	}

	/**
	* Redirect away if verifies fails, or if an object can't be found
	**/
	function objectNotFound() {
		redirectTo(action="index", error="That User wasn't found");
	}

}
