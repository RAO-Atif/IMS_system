component extends="Controller" {
    function hello() {
        time = Now();    }
    function goodbye() {
        time = Now();
    }

    function helper (){ 
        writeOutput("This is a helper function");
    }
}