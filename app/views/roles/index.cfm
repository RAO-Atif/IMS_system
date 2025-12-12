<!--- Role Index --->
<cfparam name="roles">
<cfoutput>
	<h1>Roles index</h1>
	<p>#linkTo(route="newRole", text="Create New Role", class="btn btn-default")#</p>

	<cfif roles.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <!--- CLI-Appends-thead-Here --->
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="roles">
				<tr>
					<td>
						#id#
					</td>
                    <!--- CLI-Appends-tbody-Here --->
					<td>
						<div class="btn-group">
							#linkTo(route="Role", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editRole", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="Role", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Roles yet</p>
	</cfif>
</cfoutput>
