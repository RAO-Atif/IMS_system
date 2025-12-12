<cfoutput>#structKeyList(customerTypes)#</cfoutput>
<cfoutput>
#textField(objectName="customer", property="name", label="Name")#
#textField(objectName="customer", property="email", label="Email")#
#textField(objectName="customer", property="phone", label="Phone")#
#textField(objectName="customer", property="address", label="Address")#

#select(
    objectName="customer",
    property="customer_type",
    label="Customer Type",
    options=customerTypes,
    includeBlank="Select Customer Type"
)#

#checkBox(objectName="customer", property="is_active", label="Is_active")#
</cfoutput>
