<!--- Product Index --->
<cfparam name="products">
<cfoutput>
	<h1>Products index</h1>
	<p>#linkTo(route="newProduct", text="Create New Product", class="btn btn-default")#</p>

	<cfif products.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <th>Category_id</th>
					<th>Name</th>
					<th>Sku</th>
					<th>Unit</th>
					<th>Qr_code</th>
					<th>Min_stock_level</th>
					<th>Cost_price</th>
					<th>Sale_price</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="products">
				<tr>
					<td>
						#id#
					</td>
                    <td>
							#products.category_id#
						</td>
					<td>
							#products.name#
						</td>
					<td>
							#products.sku#
						</td>
					<td>
							#products.unit#
						</td>
					<td>
							#products.qr_code#
						</td>
					<td>
							#products.min_stock_level#
						</td>
					<td>
							#products.cost_price#
						</td>
					<td>
							#products.sale_price#
						</td>
					<td>
						<div class="btn-group">
							#linkTo(route="Product", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editProduct", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Product", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Products yet</p>
	</cfif>
</cfoutput>
