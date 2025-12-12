component extends="Controller" {

	function config() {
		verifies(except="index,new,create", params="key", paramsTypes="integer", handler="objectNotFound");
	}

	/**
	* View all Categories
	**/
	function index() {
		categories=model("category").findAll();
	}

	/**
	* View Category
	**/
	function show() {
		category=model("category").findByKey(params.key);
	}

	/**
	* Add New Category
	**/
	function new() {
		category=model("category").new();
	}

	/**
	* Create Category
	**/
	function create() {
		category=model("category").create(params.category);
		if(category.hasErrors()){
			renderView(action="new");
		} else {
			redirectTo(action="index", success="Category successfully created");
		}
	}

	/**
	* Edit Category
	**/
	function edit() {
		category=model("category").findByKey(params.key);
	}

	/**
	* Update Category
	**/
	function update() {
		category=model("category").findByKey(params.key);
		if(category.update(params.category)){
			redirectTo(action="index", success="Category successfully updated");
		} else {
			renderView(action="edit");
		}
	}

	/**
	* Delete Category
	**/
	function delete() {
		category=model("category").deleteByKey(params.key);
		redirectTo(action="index", success="Category successfully deleted");
	}

	/**
	* Redirect away if verifies fails, or if an object can't be found
	**/
	function objectNotFound() {
		redirectTo(action="index", error="That Category wasn't found");
	}

}
