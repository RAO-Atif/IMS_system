<!--- Inventory_transaction Edit Form --->
<cfparam name="inventory_transaction">
<cfoutput>
<h1>Edit Inventory_transaction</h1>
#errorMessagesFor("inventory_transaction")#
#startFormTag(id="inventory_transactionEditForm", route="Inventory_transaction", method="patch", key=params.key)#
	#includePartial("form")#
	#submitTag(value="Update Inventory_transaction")#
#endFormTag()#
</cfoutput>
