<!--- Supplier Creation Form --->
<cfparam name="supplier">
<cfoutput>
<h1>Create New Supplier</h1>
#errorMessagesFor("supplier")#
#startFormTag(id="supplierNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create Supplier")#
#endFormTag()#
</cfoutput>