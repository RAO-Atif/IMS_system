<!--- Role Show --->
<cfparam name="role">
<cfoutput>
<h1>View Role</h1>
<p>
	<strong>Name:</strong> #encodeForHTML(role.name)#
</p>
<p>
	<strong>Permissions:</strong> #encodeForHTML(role.permissions)#
</p>
<p>
	<strong>Is_active:</strong> #encodeForHTML(role.is_active)#
</p>

<p>
	#linkTo(route="editRole", key=role.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="roles", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>