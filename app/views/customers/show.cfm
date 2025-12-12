<!--- Customer Show --->
<cfparam name="customer">
<cfoutput>
<h1>View Customer</h1>
<p>
	<strong>Name:</strong> #encodeForHTML(customer.name)#
</p>
<p>
	<strong>Email:</strong> #encodeForHTML(customer.email)#
</p>
<p>
	<strong>Phone:</strong> #encodeForHTML(customer.phone)#
</p>
<p>
	<strong>Address:</strong> #encodeForHTML(customer.address)#
</p>
<p>
	<strong>Customer_type:</strong> #encodeForHTML(customer.customer_type)#
</p>
<p>
	<strong>Is_active:</strong> #encodeForHTML(customer.is_active)#
</p>

<p>
	#linkTo(route="editCustomer", key=customer.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="customers", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>