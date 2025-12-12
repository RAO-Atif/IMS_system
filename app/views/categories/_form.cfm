<!--- Category Form Contents --->
<cfoutput>
#textField(objectName="category", property="name", label="Name")#
#textField(objectName="category", property="description", label="Description")#
#checkBox(objectName="category", property="is_active", label="Is_active")#

</cfoutput>