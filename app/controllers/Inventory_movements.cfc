component extends="Controller" {

	function config() {
		verifies(except="index,new,create", params="key", paramsTypes="integer", handler="objectNotFound");
	}

	/**
	* View all Inventory_movements
	**/
	function index() {
		inventory_movements=model("inventory_movement").findAll();
   
 
     
	}


	/**
	* View Inventory_movement
	**/
	function show() {
		inventory_movement=model("inventory_movement").findByKey(params.key);
	}

	/**
	* Add New Inventory_movement
	
	function new() {
		inventory_movement=model("inventory_movement").new();
	}
  
  **/

	 
	
	function create() {
   
		inventory_movement=model("inventory_movement").create(params.inventory_movement);
  
		if(inventory_movement.hasErrors()){

			renderView(action="new");
		} else {
			redirectTo(action="index", success="Inventory_movement successfully created");
		}
	}
    
	/**
	* Edit Inventory_movement
	sy
	function edit() {
		inventory_movement=model("inventory_movement").findByKey(params.key);
	}
**/
	/**
	* Update Inventory_movement
	
	function update() {
		inventory_movement=model("inventory_movement").findByKey(params.key);
		if(inventory_movement.update(params.inventory_movement)){
			redirectTo(action="index", success="Inventory_movement successfully updated");
		} 
    
  
    else {
			renderView(action="edit");
		}
	}
**/
	/**
	* Delete Inventory_movement
	
	function delete() {
		inventory_movement=model("inventory_movement").deleteByKey(params.key);
		redirectTo(action="index", success="Inventory_movement successfully deleted");
	}

  **/

	/**
	* Redirect away if verifies fails, or if an object can't be found
	**/
	function objectNotFound() {
		redirectTo(action="index", error="That Inventory_movement wasn't found");
	}

}
