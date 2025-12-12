<!--- Inventory_transaction Form Contents --->
<cfoutput>

<!---
#writedump(inventory_transaction)#;
abort;
--->
#select(
    objectName="inventory_transaction",
    property="product_id",
    label="Products",
    options=product,
    valueField="id",
    textField="name",
    includeBlank="Select Products",
    onChange='loadStock()'
)#
#select(
    objectName="inventory_transaction",
    property="warehouse_id",
    label="Warehouse",
    options=warehouse,
    valueField="id",
    textField="name",
    includeBlank="Select Warehouse",
    onChange='loadStock()'
)#
#select(
objectName="inventory_transaction",
property="transaction_type",
label="Transaction Type",
options =  TransactionTypes,
includeBlank="Select Transaction Type"    
)#
<p>Available stock: <span id="stockDisplay">Select product & warehouse</span></p>
#textField(
    objectName="inventory_transaction",
    property="qty",
    label="Qty",
    tagAttributes="id='qtyInput' min='0' step='1' required"
)#
#textField(objectName="inventory_transaction", property="unit_cost", label="Unit_cost")#
#textField(objectName="inventory_transaction", property="total_value", label="Total_value")#
#textField(objectName="inventory_transaction", property="reference_no", label="Reference_no")#
#textField(objectName="inventory_transaction", property="supplier_id", label="Supplier_id")#
#textField(objectName="inventory_transaction", property="user_id", label="User_id")#
#textField(objectName="inventory_transaction", property="notes", label="Notes")#
#textField(objectName="inventory_transaction", property="customer_id", label="Customer_id")#
<script>
function loadStock() {
    const productId = document.querySelector("[name='inventory_transaction[product_id]']").value;
    const warehouseId = document.querySelector("[name='inventory_transaction[warehouse_id]").value;
    if (!productId || !warehouseId) {
        document.getElementById("stockDisplay").innerText = "Select product & warehouse";
        return;
    }
    fetch(`getAvailableStock?product_id=${productId}&warehouse_id=${warehouseId}`)
        .then(response => response.json())
        .then(data => {
            const stock = data.current_stock;
            document.getElementById("stockDisplay").innerText = stock;
            const qtyField = document.getElementById("qtyInput");
            if (stock <= 0) {
                qtyField.value = "";
                qtyField.disabled = true;
            } else {
                qtyField.disabled = false;
                qtyField.max = stock;
                qtyField.min = 1;
            }
        
        })
        .catch(err => {
            console.log("Fetch error:", err);
            document.getElementById("stockDisplay").innerText = "Error loading stock";
        });
}
</script>
</cfoutput>