<!--- User Show --->
<cfparam name="user">
<cfoutput>
<h1>View User</h1>
<!--- CLI-Appends-Here --->
<p>
	<strong>Name:</strong> #encodeForHTML(user.name)#
</p>
<p>
	<strong>Email:</strong> #encodeForHTML(user.email)#
</p>
<p>
	<strong>Password:</strong> #encodeForHTML(user.password)#
</p>
<p>
    <strong>Role:</strong> #encodeForHTML(user.role_id)#

<p>
	#linkTo(route="editUser", key=user.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="users", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>