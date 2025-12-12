<!--- Product Show --->
<cfparam name="product">
<cfoutput>
<h1>View Product</h1>
<p>
	<strong>Category_id:</strong> #encodeForHTML(product.category_id)#
</p>
<p>
	<strong>Name:</strong> #encodeForHTML(product.name)#
</p>
<p>
	<strong>Sku:</strong> #encodeForHTML(product.sku)#
</p>
<p>
	<strong>Unit:</strong> #encodeForHTML(product.unit)#
</p>
<p>
	<strong>Qr_code:</strong> #encodeForHTML(product.qr_code)#
</p>
<p>
	<strong>Min_stock_level:</strong> #encodeForHTML(product.min_stock_level)#
</p>
<p>
	<strong>Cost_price:</strong> #encodeForHTML(product.cost_price)#
</p>
<p>
	<strong>Sale_price:</strong> #encodeForHTML(product.sale_price)#
</p>

<p>
	#linkTo(route="editProduct", key=product.key(), text="Edit", class="btn btn-primary")#
	#linkTo(route="products", text="Back to List", class="btn btn-default")#
</p>
</cfoutput>