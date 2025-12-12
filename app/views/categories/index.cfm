<!--- Category Index --->
<cfparam name="categories">
<cfoutput>
	<h1>Categories index</h1>
	<p>#linkTo(route="newCategory", text="Create New Category", class="btn btn-default")#</p>

	<cfif categories.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <th>Name</th>
					<th>Description</th>
					<th>Is_active</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="categories">
				<tr>
					<td>
						#id#
					</td>
                    <td>
							#categories.name#
						</td>
					<td>
							#categories.description#
						</td>
					<td>
							#categories.is_active#
						</td>
					<td>
						<div class="btn-group">
							#linkTo(route="Category", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editCategory", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Category", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Categories yet</p>
	</cfif>
</cfoutput>
