component extends="Controller" {

	function config() {
		verifies(except="index,new,create", params="key", paramsTypes="integer", handler="objectNotFound");
	}

	/**
	* View all Suppliers
	**/
	function index() {
		suppliers=model("supplier").findAll();
	}

	/**
	* View Supplier
	**/
	function show() {
		supplier=model("supplier").findByKey(params.key);
	}

	/**
	* Add New Supplier
	**/
	function new() {
		supplier=model("supplier").new();
	}

	/**
	* Create Supplier
	**/
	function create() {
		supplier=model("supplier").create(params.supplier);
		if(supplier.hasErrors()){
			renderView(action="new");
		} else {
			redirectTo(action="index", success="Supplier successfully created");
		}
	}

	/**
	* Edit Supplier
	**/
	function edit() {
		supplier=model("supplier").findByKey(params.key);
	}

	/**
	* Update Supplier
	**/
	function update() {
		supplier=model("supplier").findByKey(params.key);
		if(supplier.update(params.supplier)){
			redirectTo(action="index", success="Supplier successfully updated");
		} else {
			renderView(action="edit");
		}
	}

	/**
	* Delete Supplier
	**/
	function delete() {
		supplier=model("supplier").deleteByKey(params.key);
		redirectTo(action="index", success="Supplier successfully deleted");
	}

	/**
	* Redirect away if verifies fails, or if an object can't be found
	**/
	function objectNotFound() {
		redirectTo(action="index", error="That Supplier wasn't found");
	}

}
