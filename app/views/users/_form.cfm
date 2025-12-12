<!--- User Form Contents --->
<cfoutput>

<!--- CLI-Appends-Here --->
#textField(objectName="user", property="name", label="Name")#
#textfield(objectName="user", property="email",label="Email")#
#textField(objectName="user", property="password", label="Password")#
#checkBox(objectName="user", property="role_id", label="Role")#
</cfoutput>