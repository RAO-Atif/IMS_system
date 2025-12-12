<!--- Warehouse Show --->
<cfparam name="warehouse">
<cfoutput>
<h1>View Warehouse</h1>
<p>
	<strong>Name:</strong> #encodeForHTML(warehouse.name)#
</p>
<p>
	<strong>Code:</strong> #encodeForHTML(warehouse.code)#
</p>
<p>
	<strong>Description:</strong> #encodeForHTML(warehouse.description)#
</p>

<p>
	#linkTo(route="editWarehouse", key=warehouse.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="warehouses", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>