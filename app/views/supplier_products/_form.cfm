<!--- Supplier_product Form Contents --->
<cfoutput>
#textField(objectName="supplier_product", property="supplier_id", label="Supplier_id")#
#textField(objectName="supplier_product", property="product_id", label="Product_id")#
#textField(objectName="supplier_product", property="cost_price", label="Cost_price")#
#textField(objectName="supplier_product", property="lead_time_days", label="Lead_time_days")#
#checkBox(objectName="supplier_product", property="is_preferred", label="Is_preferred")#

</cfoutput>