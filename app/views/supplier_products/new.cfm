<!--- Supplier_product Creation Form --->
<cfparam name="supplier_product">
<cfoutput>
<h1>Create New Supplier_product</h1>
#errorMessagesFor("supplier_product")#
#startFormTag(id="supplier_productNewForm", action="create")#
	#includePartial("form")#
	#submitTag(value="Create Supplier_product")#
#endFormTag()#
</cfoutput>