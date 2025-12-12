<!--- Inventory_movement Creation Form --->
<cfparam name="inventory_movement">
<cfoutput>
<h1>Create New Inventory_movement</h1>
#errorMessagesFor("inventory_movement")#
#startFormTag(id="inventory_movementNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create Inventory_movement")#
#endFormTag()#
</cfoutput>