<!--- Inventory_transaction Creation Form --->
<cfparam name="inventory_transaction">
<cfoutput>
<h1>Create New Inventory_transaction</h1>
#errorMessagesFor("inventory_transaction")#
#startFormTag(id="inventory_transactionNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create Inventory_transaction")#
#endFormTag()#
</cfoutput>