component extends="Controller" {
    function config() {
        verifies(except="index", params="key", paramsTypes="integer", handler="notFound");
    }
    function index() {
        productStocks = model("product_current_stock").findAll(
            include="product,warehouse",
            order="product_id ASC"        
        );
        
        renderView(productStocks=productStocks);
    function view(
        productStocks = productStocks
    );

    }
    function show() {
        stock = model("product_current_stock").findByKey(params.key);
        if (!isObject(stock)){
            redirectTo(action="index",error="Stock record not found")
            return;
        }      
        renderView (stock = stock);
    }
}