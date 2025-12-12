<!--- Inventory_movement Edit Form --->
<cfparam name="inventory_movement">
<cfoutput>
<h1>Edit Inventory_movement</h1>
#errorMessagesFor("inventory_movement")#
#startFormTag(id="inventory_movementEditForm", route="Inventory_movement", method="patch", key=params.key)#
	#includePartial("form")#
	#submitTag(value="Update Inventory_movement")#
#endFormTag()#
</cfoutput>
