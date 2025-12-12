component extends="Controller" {

    function config() {
        verifies(except="index,new,create,getAvailableStock", params="key", paramsTypes="integer", handler="objectNotFound");

       
    }

    private function loadLists() {
        return {
            warehouseTypes = ["Main Warehouse - Downtown","East Distribution Center"],
            TransactionTypes = ["in","out","transfer","adjustment"]
        };
    }
    function getAvailableStock() {
        layout(false);
        if (!isAjax()) {
            renderText("AJAX Requests Only", statusCode=400);
            return;
        }
        var productId   = params.product_id;
        var warehouseId = params.warehouse_id;
        var stockRecord = model("product_current_stock").findOne(
            where="product_id = #productId# AND warehouse_id = #warehouseId#"
        );
        var response = {
            current_stock = (isObject(stockRecord) ? stockRecord.current_stock : 0)
        };
        renderWith(data=response);
    }


    function index() {
        inventory_transactions = model("inventory_transaction").findAll(
            include="product,user,supplier,customer",
            order="id ASC"
        );
        renderView(inventory_transactions=inventory_transactions);
    }
    function new() {
        inventory_transaction = model("inventory_transaction").new();
        product = model("product").findAll();
        warehouse = model("warehouse").findAll();
        TransactionTypes = ["in","out","transfer","adjustment"];
        renderView(
            inventory_transaction = inventory_transaction,
            warehouse = warehouse,
            TransactionTypes = TransactionTypes,
            product = product
        );
    }
    function create() {
        inventory_transaction = model("inventory_transaction").create(params.inventory_transaction);
           if (inventory_transaction.hasErrors()) {
            lists = loadLists();
            product = model("product").findAll();
            warehouse = model("warehouse").findAll();
            renderView(
                action = "new",
                inventory_transaction = inventory_transaction,
                warehouseTypes = lists.warehouseTypes,
                TransactionTypes = lists.TransactionTypes,
                product = product,
                warehouse = warehouse
            );
            return;
        }
        inventory_transaction.afterCreate();
        redirectTo(action="index", success="Inventory Transaction successfully created");
    }
    function edit() {
        inventory_transaction = model("inventory_transaction").findByKey(params.key);
        lists = loadLists();
        product = model("product").findAll();
        warehouse = model("warehouse").findAll();

        renderView(
            inventory_transaction = inventory_transaction,
            warehouseTypes = lists.warehouseTypes,
            product = product,
            warehouse = warehouse,
            TransactionTypes = lists.TransactionTypes
        );
    }
    function update() {
        inventory_transaction = model("inventory_transaction").findByKey(params.key);
        if (!inventory_transaction.update(params.inventory_transaction)) {
            lists = loadLists();
            product = model("product").findAll();
            warehouse = model("warehouse").findAll();
            renderView(
                action="edit",
                inventory_transaction = inventory_transaction,
                warehouseTypes = lists.warehouseTypes,
                TransactionTypes = lists.TransactionTypes,
                product = product,
                warehouse = warehouse
            );
            return;
        }
        redirectTo(action="index", success="Inventory Transaction successfully updated");
    }

    function delete() {
        model("inventory_transaction").deleteByKey(params.key);
        redirectTo(action="index", success="Inventory Transaction successfully deleted");
    }

    function objectNotFound() {
        redirectTo(action="index", error="Inventory Transaction not found");
    }
}
