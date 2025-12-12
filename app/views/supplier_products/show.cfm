<!--- Supplier_product Show --->
<cfparam name="supplier_product">
<cfoutput>
<h1>View Supplier_product</h1>
<p>
	<strong>Supplier_id:</strong> #encodeForHTML(supplier_product.supplier_id)#
</p>
<p>
	<strong>Product_id:</strong> #encodeForHTML(supplier_product.product_id)#
</p>
<p>
	<strong>Cost_price:</strong> #encodeForHTML(supplier_product.cost_price)#
</p>
<p>
	<strong>Lead_time_days:</strong> #encodeForHTML(supplier_product.lead_time_days)#
</p>
<p>
	<strong>Is_preferred:</strong> #encodeForHTML(supplier_product.is_preferred)#
</p>

<p>
	#linkTo(route="editSupplier_product", key=supplier_product.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="supplier_products", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>