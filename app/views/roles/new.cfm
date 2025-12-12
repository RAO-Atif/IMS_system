<!--- Role Creation Form --->
<cfparam name="role">
<cfoutput>
<h1>Create New Role</h1>
#errorMessagesFor("role")#
#startFormTag(id="roleNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create Role")#
#endFormTag()#
</cfoutput>