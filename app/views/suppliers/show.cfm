<!--- Supplier Show --->
<cfparam name="supplier">
<cfoutput>
<h1>View Supplier</h1>
<p>
	<strong>Name:</strong> #encodeForHTML(supplier.name)#
</p>
<p>
	<strong>Email:</strong> #encodeForHTML(supplier.email)#
</p>
<p>
	<strong>Phone:</strong> #encodeForHTML(supplier.phone)#
</p>
<p>
	<strong>Address:</strong> #encodeForHTML(supplier.address)#
</p>

<p>
	#linkTo(route="editSupplier", key=supplier.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="suppliers", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>