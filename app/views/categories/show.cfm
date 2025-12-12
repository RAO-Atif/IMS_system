<!--- Category Show --->
<cfparam name="category">
<cfoutput>
<h1>View Category</h1>
<p>
	<strong>Name:</strong> #encodeForHTML(category.name)#
</p>
<p>
	<strong>Description:</strong> #encodeForHTML(category.description)#
</p>
<p>
	<strong>Is_active:</strong> #encodeForHTML(category.is_active)#
</p>

<p>
	#linkTo(route="editCategory", key=category.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="categories", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>