<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Catalogo.aspx.vb" Inherits="tp_biblio.Catalogo" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Catalogo</title>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width,user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<link rel="stylesheet" href="./css/main.css">
    <link href="Styles/whatsapp.css" rel="stylesheet" type="text/css" />
    <link href="Styles/tarjetas.css" rel="stylesheet" type="text/css" />
    
</head>
<body>
    <form id="form1" runat="server">
	<!-- SideBar -->
	<section class="full-box cover dashboard-sideBar">
		<div class="full-box dashboard-sideBar-bg btn-menu-dashboard"></div>
		<div class="full-box dashboard-sideBar-ct">
			<!--SideBar Title -->
			<div class="full-box text-uppercase text-center text-titles dashboard-sideBar-title">
				company <i class="zmdi zmdi-close btn-menu-dashboard visible-xs"></i>
			</div>
			<!-- SideBar User info -->
			<div class="full-box dashboard-sideBar-UserInfo">
				<figure class="full-box">
					<img src="./assets/avatars/AdminMaleAvatar.png" alt="UserIcon">
					<figcaption class="text-center text-titles">Facundo Videla Prats</figcaption>
                    
				</figure>

				<ul class="full-box list-unstyled text-center">
					<li>
						<a href="#!" title="Salir del sistema" class="btn-exit-system">
							<i class="zmdi zmdi-power"></i>
						</a>
					</li>
				</ul>
			</div>
			<!-- SideBar Menu -->
			<ul class="list-unstyled full-box dashboard-sideBar-Menu">
				<li>
					<a href="#!" class="btn-sideBar-SubMenu">
						<i class="zmdi zmdi-case zmdi-hc-fw"></i> Administración <i class="zmdi zmdi-caret-down pull-right"></i>
					</a>
					<ul class="list-unstyled full-box">
						<li>
							<a href="Pedidos.aspx"><i class="zmdi zmdi-truck zmdi-hc-fw"></i> Pedidos</a>
						</li>
					</ul>
				</li>
				<li>
					<a href="#!" class="btn-sideBar-SubMenu">
						<i class="zmdi zmdi-account-add zmdi-hc-fw"></i> Usuarios <i class="zmdi zmdi-caret-down pull-right"></i>
					</a>
					<ul class="list-unstyled full-box">
						<li>
							<a href="admin-list.aspx"><i class="zmdi zmdi-account zmdi-hc-fw"></i> Administradores</a>
						</li>
					</ul>
				</li>
				<li>
					<a href="Catalogo.aspx">
						<i class="zmdi zmdi-book-image zmdi-hc-fw"></i> Catalogo
					</a>
				</li>
                <li>
    <button class="whatsapp-button" onclick="consultarWhatsApp()">
        <img src="https://upload.wikimedia.org/wikipedia/commons/6/6b/WhatsApp.svg" alt="WhatsApp" style="width: 24px; height: 24px; vertical-align: middle;" />
        Consultar por WhatsApp
    </button>
				</li>
			</ul>
    
		</div>
	</section>
	<!-- Content page-->
	<section class="full-box dashboard-contentPage">
		<!-- NavBar -->
		<nav class="full-box dashboard-Navbar">
			<ul class="full-box list-unstyled text-right">
				<li class="pull-left">
					<a href="#!" class="btn-menu-dashboard"><i class="zmdi zmdi-more-vert"></i></a>
				</li>
			</ul>
		</nav>
		<!-- Content page -->
		<div class="container-fluid">
			<div class="page-header">
			  <h1 class="text-titles"><i class="zmdi zmdi-book-image zmdi-hc-fw"></i> CATALOGO</h1>
			</div>
			<p class="lead">Bienvenido a nuestro catálogo de libros publicados! Aquí encontrarás una amplia variedad de títulos para todos los gustos, desde novelas y poesía hasta obras académicas y científicas. Explora nuestro catálogo y utiliza los filtros disponibles para encontrar el libro perfecto según tu interés. ¡Sumérgete en el mundo de la lectura y descubre nuevas historias hoy mismo!</p>
		</div>
		<div class="container-fluid text-center">
			<div class="btn-group">
      <h2 class="text-titles text-center">Selecciona una categoria</h2>
<asp:DropDownList ID="cbocategoria" CssClass="form-control" runat="server"></asp:DropDownList>
<asp:Button ID="btnconsulibros"  runat="server" class="btn btn-success" Text="Buscar"></asp:Button>
<asp:Button ID="btnQuitarFiltro" runat="server" class="btn btn-success" Text="Quitar Filtro" OnClick="btnQuitarFiltro_Click" />
            </div>
		</div>
		<div class="container-fluid">
			
			<div class="row">
				<div class="col-xs-12">
					<div class="list-group">
						<div class="list-group-item">
							<div class="row-picture">
							</div>
							<div class="row-content">

								<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                                    ConnectionString="<%$ ConnectionStrings:Conn %>" 
                                    SelectCommand="SELECT [titulo], [autor], [Categoria], [precio], [imagen] FROM [Libros]">
                                </asp:SqlDataSource>
<div>
<asp:Repeater ID="ProductRepeater" runat="server">
                <ItemTemplate>
                    <div class="product-card">
                    <h3><%# Eval("nombre")%></h3>
                        <img src='<%# GetImage(Eval("Imagen")) %>' alt="Producto" />
 <p><strong>Autor:</strong> <%# Eval("autor") %></p>
                         <p><strong>Precio:</strong> $<%# Eval("precio") %></p>
                         <p><strong>Categoría:</strong> <%# Eval("tipo")%></p>
                                <asp:Button ID="AddToCartButton" runat="server" Text="Agregar al carrito" CommandArgument='<%# Eval("id") %>'
                                  OnClientClick='<%# GetOnClientClick(Eval("id").ToString(), Eval("titulo").ToString(), Eval("Precio")) %>' 
                            CssClass="btn btn-primary" />
    </div>
                </ItemTemplate>
    </asp:Repeater>

</div>
        <div id="cartMenu" class="cart-menu">
        <h4>
            Carrito de Compras</h4>
        <div id="cartItems">
            <!-- Aquí se mostrarán los productos añadidos al carrito -->
        </div>
        <div id="cartTotal" class="cart-total">
            Total: $0.00</div>
        <div id="emptyCartMessage" class="empty-cart">
            El carrito está vacío.</div>
        <button id="checkoutButton" class="checkout-button" onclick="checkout()">
            Finalizar Compra</button>
    </div>	
						</div>
						<div class="list-group-separator"></div>
						<div class="list-group-item">
							<div class="row-picture">
								&nbsp;</div>
				
						</div>
						<div class="list-group-separator"></div>
					</div>
                    <nav class="text-center">
					</nav>
				</div>
			</div>
		</div>

	</section>
	<!--====== Scripts -->
    <script src="Scripts/carrito.js" type="text/javascript"></script>
    <script src="Scripts/whatsapp.js" type="text/javascript"></script>
	<script src="./js/jquery-3.1.1.min.js"></script>
	<script src="./js/sweetalert2.min.js"></script>
	<script src="./js/bootstrap.min.js"></script>
	<script src="./js/material.min.js"></script>
	<script src="./js/ripples.min.js"></script>
	<script src="./js/jquery.mCustomScrollbar.concat.min.js"></script>
	<script src="./js/main.js"></script>
	<script>
	    $.material.init();
	</script>
    </form>
</body>
</html>
