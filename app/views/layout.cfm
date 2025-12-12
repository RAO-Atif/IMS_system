<cfoutput>
<!DOCTYPE html>
<html lang="en">
  <head>
  	<meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- The above 3 meta tags *must* come first in the head; any other head content must come *after* these tags -->
    <cfoutput>#csrfMetaTags()#</cfoutput>
    <title>ims_sysytem</title>
    <meta name="description"            content="ims_sysytem">

  <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: ##f5f7fa;
            color: ##333;
        }
        .sidebar {
            width: 260px;
            height: 100vh;
            background: linear-gradient(180deg, ##1e3a8a 0%, ##1e293b 100%);
            color: ##ffffff;
            position: fixed;
            top: 0;
            left: 0;
            padding: 0;
            box-shadow: 4px 0 10px rgba(0, 0, 0, 0.1);
            overflow-y: auto;
            transition: all 0.3s ease;
            z-index: 1000;
        }
        .sidebar::-webkit-scrollbar {
            width: 6px;
        }
        .sidebar::-webkit-scrollbar-track {
            background: rgba(255, 255, 255, 0.1);
        }
        .sidebar::-webkit-scrollbar-thumb {
            background: rgba(255, 255, 255, 0.3);
            border-radius: 3px;
        }
        .sidebar-header {
            padding: 25px 20px;
            background: rgba(0, 0, 0, 0.2);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        .sidebar-header h2 {
            margin: 0;
            font-size: 24px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .sidebar-header h2 i {
            font-size: 28px;
            color: ##60a5fa;
        }
        .sidebar-header p {
            margin: 5px 0 0 0;
            font-size: 12px;
            color: ##94a3b8;
            font-weight: 300;
        }
        .sidebar-menu {
            list-style: none;
            padding: 20px 0;
        }
        .menu-section {
            margin-bottom: 25px;
        }
        .menu-section-title {
            padding: 10px 20px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            color: ##94a3b8;
            letter-spacing: 1px;
        }
        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 14px 20px;
            color: ##e2e8f0;
            text-decoration: none;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
            font-size: 15px;
        }
        .sidebar-menu a i {
            font-size: 18px;
            width: 20px;
            text-align: center;
            color: ##94a3b8;
            transition: all 0.3s ease;
        }
        .sidebar-menu a:hover {
            background: rgba(255, 255, 255, 0.1);
            color: ##ffffff;
            border-left-color: ##60a5fa;
            padding-left: 25px;
        }
        .sidebar-menu a:hover i {
            color: ##60a5fa;
            transform: scale(1.1);
        }
        .sidebar-menu a.active {
            background: rgba(96, 165, 250, 0.2);
            color: ##ffffff;
            border-left-color: ##60a5fa;
            font-weight: 500;
        }
        .sidebar-menu a.active i {
            color: ##60a5fa;
        }
        /* Toggle button for mobile */
       
        /* MAIN CONTENT */
        .main-content {
            margin-left: 260px;
            min-height: 100vh;
            transition: all 0.3s ease;
        }
        /* HEADER */
        header {
            background: ##ffffff;
            padding: 20px 30px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
            border-bottom: 1px solid ##e5e7eb;
        }
        .site-title {
            margin: 0;
            font-size: 28px;
            font-weight: 600;
            color: ##1e293b;
        }
        .site-title a {
            color: ##1e3a8a;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .site-title a:hover {
            color: ##2563eb;
        }
        /* CONTENT AREA */
        ##content {
            padding: 30px;
        }
       .sidebar-open-btn {
    font-size: 26px;
    background: ##1e3a8a;
    color: ##fff;
    border: none;
    padding: 10px 15px;
    cursor: pointer;
    position: fixed;
    top: 15px;
    left: 15px;
    z-index: 2000;
    border-radius: 5px;
      }
/* Close button inside sidebar */
       .sidebar-close-btn {
    font-size: 20px;
    background: transparent;
    border: none;
    color: ##fff;
    cursor: pointer;
    float: right;
    }
   
    .sidebar.collapsed {
        left: -260px;
    }
    /* Move content when sidebar hidden */
    .main-content.full {
        margin-left: 0;
    }
    /* Hide hamburger button on desktop */



        /* RESPONSIVE */
        @media (max-width: 768px) {
            .sidebar {
                left: -260px;
            }
            .sidebar.active {
                left: 0;
            }
            .sidebar-toggle {
                display: block;
            }
            .main-content {
                margin-left: 0;
            }
            .main-content.sidebar-active {
                margin-left: 0;
            }
        }
        
        .alert {
            border-radius: 8px;
            border: none;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
    </style>
    <!--[if lt IE 9]>
        <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
        <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
    <![endif]-->
    <link rel="shortcut icon" href="/favicon.ico">
</head>
<body>
    <!--[if lt IE 8]>
        <p class="browserupgrade">You are using an <strong>outdated</strong> browser. Please <a href="http://browsehappy.com/">upgrade your browser</a> to improve your experience.</p>
    <![endif]-->
    <!-- Mobile Toggle Button -->
<button class="sidebar-open-btn" id="openSidebarBtn">&##9776;</button> 
<div class="sidebar" id="sidebar"> 
    <div class="sidebar-header"> 
        <h2>IMS MENU</h2> 
        <button class="sidebar-close-btn" id="closeSidebarBtn">&times;</button> 
    </div>

        <ul class="sidebar-menu">
            <li class="menu-section">
                <div class="menu-section-title">Main Menu</div>
                <a href="#urlFor(route='products')#">
                    <i class="fas fa-box"></i>
                    <span>Products</span>
                </a>
                <a href="#urlFor(route='categories')#">
                    <i class="fas fa-tags"></i>
                    <span>Categories</span>
                </a>
            </li>
            <li class="menu-section">
                <div class="menu-section-title">Inventory</div>
                <a href="#urlFor(route='inventory_transactions')#">
                    <i class="fas fa-exchange-alt"></i>
                    <span>Transactions</span>
                </a>
                <a href="#urlFor(route='inventory_movements')#">
                    <i class="fas fa-truck-moving"></i>
                    <span>Movements</span>
                </a>
                <a href="#urlFor(route='product_current_stocks')#">
                    <i class="fas fa-layer-group"></i>
                    <span>Current Stock</span>
                </a>
                <a href="#urlFor(route='warehouses')#">
                    <i class="fas fa-warehouse"></i>
                    <span>Warehouses</span>
                </a>
            </li>
            <li class="menu-section">
                <div class="menu-section-title">Partners</div>
                <a href="#urlFor(route='suppliers')#">
                    <i class="fas fa-truck"></i>
                    <span>Suppliers</span>
                </a>
                <a href="#urlFor(route='customers')#">
                    <i class="fas fa-users"></i>
                    <span>Customers</span>
                </a>
            </li>
            <li class="menu-section">
                <div class="menu-section-title">System</div>
                <a href="#urlFor(route='users')#">
                    <i class="fas fa-user-cog"></i>
                    <span>Users</span>
                </a>
            </li>
        </ul>
    </div>
  
    <!--- Twitter Meta Data
    <meta name="twitter:creator"        content="" />
    <meta name="twitter:card"           content="" />
    <meta name="twitter:title"          content="" />
    <meta name="twitter:image:src"      content="" />
    <meta name="twitter:description"    content="" />
    --->
    <!--- Facebook Meta Data
    <meta property="og:site_name"       content="" />
    <meta property="og:url"             content="" />
    <meta property="og:title"           content="" />
    <meta property="og:image"           content="" />
    <meta property="og:description"     content="" />
    <meta property="og:type"            content="" />
    --->
	<!---=============== CSS ==============--->
    <!-- Bootstrap -->
    <!-- Latest compiled and minified CSS -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u" crossorigin="anonymous">

    <!-- Optional theme -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap-theme.min.css" integrity="sha384-rHyoN1iRsVXV4nD0JutlnGaslCJuC7uwjduW9SVrLvRYooPp2bWYgmgJQIXwl/Sp" crossorigin="anonymous">

    <!-- HTML5 shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
      <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
    <![endif]-->
	<link rel="shortcut icon" href="/favicon.ico">

  </head>
<body>
<!--[if lt IE 8]>
    <p class="browserupgrade">You are using an <strong>outdated</strong> browser. Please <a href="http://browsehappy.com/">upgrade your browser</a> to improve your experience.</p>
<![endif]-->
<!--=============== Header ==========-->
<header style="display: flex; justify-content: center; align-items: center; padding: 20px 0;">
    <div class="container" style="text-align: center;">
	   <h1 class="site-title">#linkTo(route="root", text="ims_sysytem")#</h1>
    </div>
</header>


<!--=============== Content ==============-->
<div class="main-content">
<div id="content" class="container">
   
  

    #flashMessages()#
	<section>
	    #includeContent()#
	</section>
</div>
<!--=============== Footer==============-->
<footer>

</footer>
<!---=============== JS ==============--->
<script>
    const sidebar = document.getElementById("sidebar");
    const openBtn = document.getElementById("openSidebarBtn");
    const closeBtn = document.getElementById("closeSidebarBtn");
    const mainContent = document.getElementById("mainContent");
    openBtn.addEventListener("click", () => {
        sidebar.classList.remove("collapsed");
        mainContent.classList.remove("full");
    });
    closeBtn.addEventListener("click", () => {
        sidebar.classList.add("collapsed");
        mainContent.classList.add("full");
    });

</script>

              


#javascriptIncludeTag("https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js,https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js")#
</body>
</html>
</cfoutput>
