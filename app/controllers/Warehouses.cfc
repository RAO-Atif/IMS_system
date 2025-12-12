component extends="Controller" {

	function config() {
		verifies(except="index,new,create", params="key", paramsTypes="integer", handler="objectNotFound");
	}

	/**
	* View all Warehouses
	**/
	function index() {
		warehouses=model("warehouse").findAll();
	}

	/**
	* View Warehouse
	**/
	function show() {
		warehouse=model("warehouse").findByKey(params.key);
	}

	/**
	* Add New Warehouse
	**/
	function new() {
		warehouse=model("warehouse").new();
	}

	/**
	* Create Warehouse
	**/
	function create() {
		warehouse=model("warehouse").create(params.warehouse);
		if(warehouse.hasErrors()){
			renderView(action="new");
		} else {
			redirectTo(action="index", success="Warehouse successfully created");
		}
	}

	/**
	* Edit Warehouse
	**/
	function edit() {
		warehouse=model("warehouse").findByKey(params.key);
	}

	/**
	* Update Warehouse
	**/
	function update() {
		warehouse=model("warehouse").findByKey(params.key);
		if(warehouse.update(params.warehouse)){
			redirectTo(action="index", success="Warehouse successfully updated");
		} else {
			renderView(action="edit");
		}
	}

	/**
	* Delete Warehouse
	**/
	function delete() {
		warehouse=model("warehouse").deleteByKey(params.key);
		redirectTo(action="index", success="Warehouse successfully deleted");
	}

	/**
	* Redirect away if verifies fails, or if an object can't be found
	**/
	function objectNotFound() {
		redirectTo(action="index", error="That Warehouse wasn't found");
	}

}
