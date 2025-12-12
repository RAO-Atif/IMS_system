component extends="Controller" {

	function config() {
		verifies(except="index,new,create", params="key", paramsTypes="integer", handler="objectNotFound");
	}

	/**
	* View all Supplier_products
	**/
	function index() {
		supplier_products=model("supplier_product").findAll();
	}

	/**
	* View Supplier_product
	**/
	function show() {
		supplier_product=model("supplier_product").findByKey(params.key);
	}

	/**
	* Add New Supplier_product
	**/
	function new() {
		supplier_product=model("supplier_product").new();
	}

	/**
	* Create Supplier_product
	**/
	function create() {
		supplier_product=model("supplier_product").create(params.supplier_product);
		if(supplier_product.hasErrors()){
			renderView(action="new");
		} else {
			redirectTo(action="index", success="Supplier_product successfully created");
		}
	}

	/**
	* Edit Supplier_product
	**/
	function edit() {
		supplier_product=model("supplier_product").findByKey(params.key);
	}

	/**
	* Update Supplier_product
	**/
	function update() {
		supplier_product=model("supplier_product").findByKey(params.key);
		if(supplier_product.update(params.supplier_product)){
			redirectTo(action="index", success="Supplier_product successfully updated");
		} else {
			renderView(action="edit");
		}
	}

	/**
	* Delete Supplier_product
	**/
	function delete() {
		supplier_product=model("supplier_product").deleteByKey(params.key);
		redirectTo(action="index", success="Supplier_product successfully deleted");
	}

	/**
	* Redirect away if verifies fails, or if an object can't be found
	**/
	function objectNotFound() {
		redirectTo(action="index", error="That Supplier_product wasn't found");
	}

}
