<!--- Supplier_product Index --->
<cfparam name="supplier_products">
<cfoutput>
	<h1>Supplier_products index</h1>
	<p>#linkTo(route="newSupplier_product", text="Create New Supplier_product", class="btn btn-default")#</p>

	<cfif supplier_products.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <th>Supplier_id</th>
					<th>Product_id</th>
					<th>Cost_price</th>
					<th>Lead_time_days</th>
					<th>Is_preferred</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="supplier_products">
				<tr>
					<td>
						#id#
					</td>
                    <td>
							#supplier_products.supplier_id#
						</td>
					<td>
							#supplier_products.product_id#
						</td>
					<td>
							#supplier_products.cost_price#
						</td>
					<td>
							#supplier_products.lead_time_days#
						</td>
					<td>
							#supplier_products.is_preferred#
						</td>
					<td>
						<div class="btn-group">
							#linkTo(route="Supplier_product", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editSupplier_product", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Supplier_product", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Supplier_products yet</p>
	</cfif>
</cfoutput>
