<!--- Inventory_transaction Show --->
<cfparam name="inventory_transaction">
<cfoutput>
<h1>View Inventory_transaction</h1>
<p>
	<strong>Product_id:</strong> #encodeForHTML(inventory_transaction.product_id)#
</p>
<p>
	<strong>Warehouse_id:</strong> #encodeForHTML(inventory_transaction.warehouse_id)#
</p>
<p>
	<strong>Transaction_type:</strong> #encodeForHTML(inventory_transaction.transaction_type)#
</p>
<p>
	<strong>Qty:</strong> #encodeForHTML(inventory_transaction.qty)#
</p>
<p>
	<strong>Unit_cost:</strong> #encodeForHTML(inventory_transaction.unit_cost)#
</p>
<p>
	<strong>Total_value:</strong> #encodeForHTML(inventory_transaction.total_value)#
</p>
<p>
	<strong>Reference_no:</strong> #encodeForHTML(inventory_transaction.reference_no)#
</p>
<p>
	<strong>Supplier_id:</strong> #encodeForHTML(inventory_transaction.supplier_id)#
</p>
<p>
	<strong>User_id:</strong> #encodeForHTML(inventory_transaction.user_id)#
</p>
<p>
	<strong>Notes:</strong> #encodeForHTML(inventory_transaction.notes)#
</p>
<p>
	<strong>Customer_id:</strong> #encodeForHTML(inventory_transaction.customer_id)#
</p>

<p>
	#linkTo(route="editInventory_transaction", key=inventory_transaction.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="inventory_transactions", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>