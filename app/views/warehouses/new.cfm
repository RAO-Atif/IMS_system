<!--- Warehouse Creation Form --->
<cfparam name="warehouse">
<cfoutput>
<h1>Create New Warehouse</h1>
#errorMessagesFor("warehouse")#
#startFormTag(id="warehouseNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create Warehouse")#
#endFormTag()#
</cfoutput>