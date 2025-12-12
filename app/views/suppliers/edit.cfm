<!--- Supplier Edit Form --->
<cfparam name="supplier">
<cfoutput>
<h1>Edit Supplier</h1>
#errorMessagesFor("supplier")#
#startFormTag(id="supplierEditForm", route="Supplier", method="patch", key=params.key)#
	#includePartial("form")#
	#submitTag(value="Update Supplier")#
#endFormTag()#
</cfoutput>
