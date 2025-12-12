<!--- Inventory_movement Index --->
<cfparam name="inventory_movements">
<cfoutput>
	<h1>Inventory_movements index</h1>
	<p>#linkTo(route="newInventory_movement", text="Create New Inventory_movement", class="btn btn-default")#</p>
     <p>#linkTo(
		controller = "inventory_transactions",
		action = "index",
		text = "Go to inventory Transaction",
		class = "btn btn-success"
		)#
	 </p>
	<cfif inventory_movements.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
					<th>inventory_Transaction</th>
					<th>Products</th>
					<th>Warehouse</th>
					<th>Movement</th>
					<th>Quantity</th>
					<th>Balance</th>
					<th>Reference</th>
                    <!--- CLI-Appends-thead-Here --->
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="inventory_movements">
				<tr>
					<td>
						#id#
					</td>
					<td>
						#inventory_transactions_id#
					</td>
					<td> 
						#product_id#
					</td>
					<td>#warehouse_id#</td>
					<td>#movement_type#</td>
					<td>#qty#</td>
					<td>#balance_after#</td>
					<td>#reference#
                    <!--- CLI-Appends-tbody-Here --->
					<td>
						<div class="btn-group">
							#linkTo(route="Inventory_movement", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editInventory_movement", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Inventory_movement", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Inventory_movements yet</p>
	</cfif>
</cfoutput>
