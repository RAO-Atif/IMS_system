<!--- Role Edit Form --->
<cfparam name="role">
<cfoutput>
<h1>Edit Role</h1>
#errorMessagesFor("role")#
#startFormTag(id="roleEditForm", route="Role", method="patch", key=params.key)#
	#includePartial("form")#
	#submitTag(value="Update Role")#
#endFormTag()#
</cfoutput>
