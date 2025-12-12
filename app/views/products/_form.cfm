<cfoutput>

#select(
    objectName="product",
    property="category_id",
    label="Category",
    options=categories,
    textField="name",
    valueField="id",
    includeBlank="Select Category"
)#

#textField(objectName="product", property="name", label="Name")#
#textField(objectName="product", property="sku", label="Sku")#
#textField(objectName="product", property="unit", label="Unit")#
#textField(objectName="product", property="qr_code", label="Qr_code")#
#textField(objectName="product", property="min_stock_level", label="Min_stock_level")#
#textField(objectName="product", property="cost_price", label="Cost_price")#
#textField(objectName="product", property="sale_price", label="Sale_price")#

</cfoutput>
