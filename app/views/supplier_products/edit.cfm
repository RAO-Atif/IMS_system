<!--- Supplier_product Edit Form --->
<cfparam name="supplier_product">
<cfoutput>
<h1>Edit Supplier_product</h1>
#errorMessagesFor("supplier_product")#
#startFormTag(id="supplier_productEditForm", route="Supplier_product", method="patch", key=params.key)#
	#includePartial("form")#
	#submitTag(value="Update Supplier_product")#
#endFormTag()#
</cfoutput>
