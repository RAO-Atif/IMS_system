<!--- User Index --->
<cfparam name="users">
<cfoutput>
	<h1>Users index</h1>
	<p>#linkTo(route="newUser", text="Create New User", class="btn btn-default")#</p>

	<cfif users.recordcount>
		<table class="table">
			<thead>
				<tr>
					<th>ID</th>
                    <!--- CLI-Appends-thead-Here --->
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<cfloop query="users">
				<tr>
					<td>
						#id#
					</td>
                    <!--- CLI-Appends-tbody-Here --->
					<td>
						<div class="btn-group">
							#linkTo(route="User", key=id, text="View", class="btn btn-xs btn-info", encode=false)#
							#linkTo(route="editUser", key=id, text="Edit", class="btn btn-xs btn-primary", encode=false)#
						</div>
						#buttonTo(route="User", method="delete", key=id, text="Delete", class="pull-right", inputClass="btn btn-danger btn-xs", encode=false)#
					</td>
				</tr>
				</cfloop>
			</tbody>
		</table>
	<cfelse>
		<p>Sorry, there are no Users yet</p>
	</cfif>
</cfoutput>
