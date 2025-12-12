<!--- Supplier Index --->
<cfparam name="suppliers">
<cfoutput>
	<h1>Suppliers index</h1>
	<p>#linkTo(route="newSupplier", text="Create New Supplier", class="btn btn-default")#</p>

	<cfif suppliers.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <th>Name</th>
					<th>Email</th>
					<th>Phone</th>
					<th>Address</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="suppliers">
				<tr>
					<td>
						#id#
					</td>
                    <td>
							#suppliers.name#
						</td>
					<td>
							#suppliers.email#
						</td>
					<td>
							#suppliers.phone#
						</td>
					<td>
							#suppliers.address#
						</td>
					<td>
						<div class="btn-group">
							#linkTo(route="Supplier", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editSupplier", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Supplier", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Suppliers yet</p>
	</cfif>
</cfoutput>
