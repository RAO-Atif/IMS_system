
<cfoutput>
	<h1>Inventory_transactions index</h1>
	<p>#linkTo(route="newInventory_transaction", text="Create New Inventory_transaction", class="btn btn-default")#</p>
    <p>#linkTo(
		controller = "inventory_movements",
		action = "index",
		text = "Go to Inventory movement",
		class = "btn btn-success"
	)#
	</p>
	<cfif inventory_transactions.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <th>ProductName</th>
					<th>Warehouse</th>
					<th>Transaction_type</th>
					<th>Qty</th>
					<th>Unit_cost</th>
					<th>Total_value</th>
					<th>Reference_no</th>
					<th>Supplier_Name</th>
					<th>UserName</th>
					<th>Notes</th>
					<th>CustomerName</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="inventory_transactions">
				<tr>
					<td>
						#id#
					</td>
                    <td>
							#name#
						</td>
					<td>
							#warehouse_id#
						</td>
					<td>
							#inventory_transactions.transaction_type#
						</td>
					<td>
							#inventory_transactions.qty#
						</td>
					<td>
							#inventory_transactions.unit_cost#
						</td>
					<td>
							#inventory_transactions.total_value#
						</td>
					<td>
							#inventory_transactions.reference_no#
						</td>
					<td>
							#suppliername#
						</td>
					<td>
                        
							#username#
						</td>
					<td>
							#inventory_transactions.notes#
						</td>
					<td>
							#customername#
						</td>
					<td>
						<div class="btn-group">
							#linkTo(route="Inventory_transaction", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editInventory_transaction", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Inventory_transaction", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Inventory_transactions yet</p>
	</cfif>
</cfoutput>
