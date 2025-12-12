<cfoutput>
<h1>Current Stock Report</h1>

<table border="1" cellpadding="6">
    <tr>
        <th>Product</th>
        <th>Warehouse</th>
        <th>Current Stock</th>
        <th> Last Updated </th>
        <th>Status</th>
    </tr>

    <cfloop query="productStocks">
        <tr>
            <td>#product_id#</td> 
            <td>#warehouse_id#</td> 
            <td>#current_stock#</td> 
            <td>#last_updated#</td>
            <td>
                <cfif current_stock lt min_stock_level>
                    <span style="color:red;">Low Stock</span>
                <cfelse>
                    <span style="color:green;">OK</span>
                </cfif>
            </td>
        </tr>
    </cfloop>

</table>
</cfoutput>

