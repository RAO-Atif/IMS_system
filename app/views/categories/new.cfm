<!--- Category Creation Form --->
<cfparam name="category">
<cfoutput>
<h1>Create New Category</h1>
#errorMessagesFor("category")#
#startFormTag(id="categoryNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create Category")#
#endFormTag()#
</cfoutput>