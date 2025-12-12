<!--- Role Form Contents --->
<cfoutput>
#textField(objectName="role", property="name", label="Name")#
#textfield(objectName="role", property="description",label="description")#
#textField(objectName="role", property="permissions", label="Permissions")#
#checkBox(objectName="role", property="is_active", label="Is_active")#

</cfoutput>