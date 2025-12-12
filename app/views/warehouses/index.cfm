<!--- Warehouse Index --->
<cfparam name="warehouses">
<cfoutput>
	<h1>Warehouses index</h1>
	<p>#linkTo(route="newWarehouse", text="Create New Warehouse", class="btn btn-default")#</p>

	<cfif warehouses.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <th>Name</th>
					<th>Code</th>
					<th>Description</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="warehouses">
				<tr>
					<td>
						#id#
					</td>
                    <td>
							#warehouses.name#
						</td>
					<td>
							#warehouses.code#
						</td>
					<td>
							#warehouses.description#
						</td>
					<td>
						<div class="btn-group">
							#linkTo(route="Warehouse", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editWarehouse", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Warehouse", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Warehouses yet</p>
	</cfif>
</cfoutput>
