<!--- Category Edit Form --->
<cfparam name="category">
<cfoutput>
<h1>Edit Category</h1>
#errorMessagesFor("category")#
#startFormTag(id="categoryEditForm", route="Category", method="patch", key=params.key)#
	#includePartial("form")#
	#submitTag(value="Update Category")#
#endFormTag()#
</cfoutput>
