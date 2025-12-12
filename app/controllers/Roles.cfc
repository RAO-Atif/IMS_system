component extends="Controller" {

	function config() {
		verifies(except="index,new,create", params="key", paramsTypes="integer", handler="objectNotFound");
	}

	/**
	* View all Roles
	**/
	function index() {
		roles=model("role").findAll();
	}

	/**
	* View Role
	**/
	function show() {
		role=model("role").findByKey(params.key);
	}

	/**
	* Add New Role
	**/
	function new() {
		role=model("role").new();
	}

	/**
	* Create Role
	**/
	function create() {
		role=model("role").create(params.role);
		if(role.hasErrors()){
			renderView(action="new");
		} else {
			redirectTo(action="index", success="Role successfully created");
		}
	}

	/**
	* Edit Role
	**/
	function edit() {
		role=model("role").findByKey(params.key);
	}

	/**
	* Update Role
	**/
	function update() {
		role=model("role").findByKey(params.key);
		if(role.update(params.role)){
			redirectTo(action="index", success="Role successfully updated");
		} else {
			renderView(action="edit");
		}
	}

	/**
	* Delete Role
	**/
	function delete() {
		role=model("role").deleteByKey(params.key);
		redirectTo(action="index", success="Role successfully deleted");
	}

	/**
	* Redirect away if verifies fails, or if an object can't be found
	**/
	function objectNotFound() {
		redirectTo(action="index", error="That Role wasn't found");
	}

}
