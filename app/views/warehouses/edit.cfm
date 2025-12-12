<!--- Warehouse Edit Form --->
<cfparam name="warehouse">
<cfoutput>
<h1>Edit Warehouse</h1>
#errorMessagesFor("warehouse")#
#startFormTag(id="warehouseEditForm", route="Warehouse", method="patch", key=params.key)#
	#includePartial("form")#
	#submitTag(value="Update Warehouse")#
#endFormTag()#
</cfoutput>
