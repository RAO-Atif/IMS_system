<!--- User Creation Form --->
<cfparam name="user">
<cfoutput>
<h1>Create New User</h1>
#errorMessagesFor("user")#
#startFormTag(id="userNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create User")#
#endFormTag()#
</cfoutput>