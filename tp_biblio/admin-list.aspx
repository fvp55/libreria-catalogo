<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="admin-list.aspx.vb" Inherits="tp_biblio.admin_list" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin</title>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0"/>
	<link rel="stylesheet" href="/css/main.css"/>
    <link href="Styles/grilla.css" rel="stylesheet" type="text/css" />
    <link href="Styles/whatsapp.css" rel="stylesheet" type="text/css" />
    

     <!-- Incluimos el polyfill de dialog -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/dialog-polyfill@0.5.6/dialog-polyfill.css">
    <link href="Styles/modals.css" rel="stylesheet" type="text/css" />   
    <link href="~/Styles/grilla.css" rel="stylesheet" type="text/css" /> 
    
<script type="text/javascript">
    function previewImage(input) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();
            reader.onload = function (e) {
                var img = document.getElementById('<%= Image1.ClientID %>');
                img.src = e.target.result;

                // Crear una imagen temporal para obtener sus dimensiones
                var tempImg = new Image();
                tempImg.onload = function () {
                    // Calcular las proporciones
                    var imgWidth = tempImg.width;
                    var imgHeight = tempImg.height;
                    var maxWidth = 200; // Ajusta el máximo ancho deseado
                    var maxHeight = 200; // Ajusta el máximo alto deseado
                    var ratio = Math.min(maxWidth / imgWidth, maxHeight / imgHeight);

                    // Establecer el tamaño del control de imagen para mantener la proporción
                    img.style.width = imgWidth * ratio + 'px';
                    img.style.height = imgHeight * ratio + 'px';
                };
                tempImg.src = e.target.result;

                img.style.display = 'block'; // Mostrar la imagen
            }
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>
<script type="text/javascript">
    function previewImage2(input) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();
            reader.onload = function (e) {
                var img = document.getElementById('<%= Image2.ClientID %>');
                img.src = e.target.result;

                // Crear una imagen temporal para obtener sus dimensiones
                var tempImg = new Image();
                tempImg.onload = function () {
                    // Calcular las proporciones
                    var imgWidth = tempImg.width;
                    var imgHeight = tempImg.height;
                    var maxWidth = 200; // Ajusta el máximo ancho deseado
                    var maxHeight = 200; // Ajusta el máximo alto deseado
                    var ratio = Math.min(maxWidth / imgWidth, maxHeight / imgHeight);

                    // Establecer el tamaño del control de imagen para mantener la proporción
                    img.style.width = imgWidth * ratio + 'px';
                    img.style.height = imgHeight * ratio + 'px';
                };
                tempImg.src = e.target.result;

                img.style.display = 'block'; // Mostrar la imagen
            }
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>
<style type="text/css">
    .Image1 {
        max-width: 100%; /* Ajusta al ancho del contenedor */
        height: auto;    /* Mantiene la proporción de la imagen */
        display: block;  /* Asegura que la imagen se muestre */
    }
</style>

</head>

<body>
    <form id="form1" runat="server">
	<!-- SideBar -->
	<section class="full-box cover dashboard-sideBar">
		<div class="full-box dashboard-sideBar-bg btn-menu-dashboard">
</div>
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
						<a href="#!" title="Salir del sistema" class="btn-exit-system" onclick="logout()">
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
			</ul>
		</div>

	</section>
	
	<!-- Content page-->
	<section class="full-box dashboard-contentPage">
		<!-- NavBar -->
		<nav class="full-box dashboard-Navbar">
			<ul class="full-box list-unstyled text-right">
				<li class="pull-left">
					<a href="#!" class="btn-menu-dashboard">
                    <i class="zmdi zmdi-more-vert"></i></a>
				</li>

			</ul>
		</nav>
		<!-- Content page -->
		<div class="container-fluid">
			<div class="page-header">
			  <h1 class="text-titles"><i class="zmdi zmdi-account zmdi-hc-fw"></i> Bienvenidos <small>ADMINISTRADORES</small></h1>
			</div>
		</div>

		<div class="container-fluid">
			<ul class="breadcrumb breadcrumb-tabs">
            <li>
    <asp:Button ID="nuevolibro" class="btn btn-success" runat="server" Text="Consultar Libro" OnClientClick="abrirModal('modal-consultar-libro'); return false;" />
</li>
<li>
    <asp:Button ID="modificarlibro" class="btn btn-success" runat="server" Text="Modificar" OnClientClick="abrirModal('modal-modificar-libro'); return false;" />
</li>
<li>
    <asp:Button ID="eliminarlibro" class="btn btn-info" runat="server" Text="Eliminar" OnClientClick="abrirModal('modal-eliminar-libro'); return false;" />
</li>
            
        
<div class="container-fluid">
<div class="panel-heading" id="toggleButton">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <h3 class="panel-title"><i class="zmdi zmdi-plus"></i>&nbsp; NUEVO LIBRO</h3>
                    </div>
                    <div class="panel-body" id="panelContent" style="display: none;">
                        <asp:Panel ID="Panel1" runat="server">
                            <fieldset>
							<legend><i class="zmdi zmdi-library"></i> &nbsp; Información básica</legend>
							<div class="container-fluid">
								<div class="row">
									<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Código de libro *</label>
										  	<asp:TextBox ID="txtcodigolibro" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
									<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Título *</label>
										  	<asp:TextBox ID="txttitulo" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
				    				<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Autor *</label>
										  	<asp:TextBox ID="txtautor" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
				    				
				    				<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Año</label>
										  	<asp:TextBox ID="txtaño" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
                                     <div class="col-xs-12 col-sm-6">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Categoría</label>
                                                <asp:DropDownList ID="cbocategorias" runat="server" CssClass="form-control">
                                                   
                                                </asp:DropDownList>
                                            </div>
                                        </div>
				    				<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Editorial</label>
                                        <asp:TextBox ID="txteditorial" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										
										</div>
				    				</div>
				    				<div class="col-xs-12 col-sm-6">
								   
				    				</div>
								</div>
							</div>
						</fieldset>
                            <br />
                            
                            <br />
                            <fieldset>
                                <legend><i class="zmdi zmdi-money-box"></i> &nbsp; Precio</legend>
                                <div class="container-fluid">
                                    <div class="row">
                                        <div class="col-xs-12 col-sm-6">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Precio</label>
                                                <asp:TextBox ID="txtPrecio" runat="server" CssClass="form-control" MaxLength="7" />
                                            </div>
                                        </div>
                                         <div class="col-xs-12 col-sm-6">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Cantidad</label>
                                                <asp:TextBox ID="txtcantidad" runat="server" CssClass="form-control" MaxLength="7" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </fieldset>
                            <br />
                            <fieldset>
                                <legend><i class="zmdi zmdi-assignment-o"></i> &nbsp; Resumen del libro</legend>
                                <div class="container-fluid">
                                    <div class="row">
                                        <div class="col-xs-12">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Resumen</label>
                                                <asp:TextBox ID="txtResumen" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </fieldset>
                            <br />
                            <fieldset>
                               <legend><i class="zmdi zmdi-attachment-alt"></i> &nbsp; Imágen de Portada</legend>
							<div class="col-xs-12">
		    					<div class="form-group">
		    				

                <asp:Image ID="Image1" runat="server" class="Image1"/>
                         &nbsp;<div class="input-group">
                                   <asp:FileUpload ID="FileUpload1" runat="server" onchange="previewImage(this);"  />
                                        <input class="form-control" placeholder="Elija la imágen..." readonly type="text">
                                         <span class="input-group-btn input-group-sm">
                                        <button class="btn btn-fab btn-fab-mini" type="button">
                                            <i class="zmdi zmdi-attachment-alt"></i>
                                        </button>
                                        </span></input>

                                        </div>
               
                            </fieldset>

                            <p class="text-center" style="margin-top: 20px;">
                                <asp:Button ID="BtnGuardar" runat="server" CssClass="btn btn-info btn-raised btn-sm" Text="Guardar" />
                                <asp:Button ID="btnCerrarModal" runat="server" Text="Cancelar" CssClass="btn btn-info btn-raised btn-sm" OnClientClick="cerrarModal(); return false;" />
                            </p>
                        </asp:Panel>
                    </div>
                </div>
            </div>
    </div>

    <!-- Modal de Consulta Libro -->
        <div id="modal-consultar-libro" class="modal">
            <div class="modal-content">
                <h2>Consultar Libro </h2>
                <h3 class="control-label">¿Qué tipo de consulta desea realizar?</h3>
                <asp:Button ID="btnQuitarFiltro" runat="server" class="btn btn-success" Text="Quitar Filtro de Consulta" OnClick="btnQuitarFiltro_Click" />
                <div class="container-fluid">
                    <div class="form-group label-floating">
                        <label class="control-label">Ingrese un ID</label>
                        <asp:TextBox ID="txtconsultarid" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
                        <asp:Button ID="btnac" class="btn btn-success" runat="server" Text="Consultar ID" OnClick="btnac_Click"  CausesValidation="False" />
                    </div>
                    <div class="form-group label-floating">
                        <label class="control-label">Ingrese el Código del libro</label>
                        <asp:TextBox ID="txtconsulcodlib" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
                            <asp:Button ID="btnacl" class="btn btn-success" runat="server" Text="Consultar Codigo del Libro" OnClick="btnacl_Click"  CausesValidation="False" />

                    </div>
                    <div class="form-group label-floating">
                        <label class="control-label">Elije la categoria que desea consultar </label>
                        <asp:DropDownList ID="cboconsulcategoria" runat="server" class="form-control"></asp:DropDownList>
                            <asp:Button ID="btncatcons" class="btn btn-success" runat="server" Text="Consultar Categoria" OnClick="btncatcons_Click"  CausesValidation="False" />

                    </div>
                    <div class="form-group label-floating">
                        <label class="control-label">Ingrese el autor que desea consultar</label>
                        <asp:TextBox ID="txtautorcons" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
                            <asp:Button ID="btnautorcons" class="btn btn-success" runat="server" Text="Consultar Autor" OnClick="btnautorcons_Click"  CausesValidation="False" />

                    </div>
                </div>
<asp:Button ID="Button2" runat="server" Text="Cerrar" CssClass="btn btn-info btn-raised btn-sm" OnClientClick="cerrarModal(); return false;" />
            </div>
            
        </div>


<script>
    document.addEventListener("DOMContentLoaded", function () {
        var modal = document.getElementById("modal-consultar-libro");
        var buttons = document.querySelectorAll("button");

        // Reabrir el modal si se cierra
        buttons.forEach(function (button) {
            button.addEventListener("click", function (event) {
                event.preventDefault();
                modal.style.display = "block";
            });
        });

        // Código para abrir el modal de nuevo si es necesario
        var lastButtonClicked = '<%= ViewState("LastButtonClicked") %>';
        if (lastButtonClicked) {
            modal.style.display = "block";
        }
    });
</script>


<!-- Modal de Modificar Libro -->
<div id="modal-modificar-libro" class="modal">
    <div class="modal-content">
        <h2>Modificar Libro</h2>
							<div class="container-fluid">
								<div class="row">
                                <div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">ID *</label>
										  	<asp:TextBox ID="Txtid2" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
									<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Código de libro *</label>
										  	<asp:TextBox ID="txtcodigolibro2" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
									<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Título *</label>
										  	<asp:TextBox ID="txttitulo2" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
				    				<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Autor *</label>
										  	<asp:TextBox ID="txtautor2" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
				    				
				    				<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Año</label>
										  	<asp:TextBox ID="txtaño2" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										</div>
				    				</div>
                                     <div class="col-xs-12 col-sm-6">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Categoría</label>
                                                <asp:DropDownList ID="cbocategorias2" runat="server" CssClass="form-control">
                                                   
                                                </asp:DropDownList>
                                            </div>
                                        </div>
				    				<div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Editorial</label>
                                        <asp:TextBox ID="txteditorial2" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>
										
										</div>
				    				</div>
				    				<div class="col-xs-12 col-sm-6">
								   
				    				</div>
								</div>
							</div>
						</fieldset>
                            <br />
                            
                            <br />
                            <fieldset>
                                <legend><i class="zmdi zmdi-money-box"></i> &nbsp; Precio</legend>
                                <div class="container-fluid">
                                    <div class="row">
                                        <div class="col-xs-12 col-sm-6">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Precio</label>
                                                <asp:TextBox ID="txtPrecio2" runat="server" CssClass="form-control" MaxLength="7" />
                                            </div>
                                        </div>
                                         <div class="col-xs-12 col-sm-6">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Cantidad</label>
                                                <asp:TextBox ID="txtcantidad2" runat="server" CssClass="form-control" MaxLength="7" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </fieldset>
                            <br />
                            <fieldset>
                                <legend><i class="zmdi zmdi-assignment-o"></i> &nbsp; Resumen del libro</legend>
                                <div class="container-fluid">
                                    <div class="row">
                                        <div class="col-xs-12">
                                            <div class="form-group label-floating">
                                                <label class="control-label">Resumen</label>
                                                <asp:TextBox ID="txtResumen2" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </fieldset>
                            <br />
                            <fieldset>
                               <legend><i class="zmdi zmdi-attachment-alt"></i> &nbsp; Imágen de Portada</legend>
							<div class="col-xs-12">
		    					<div class="form-group">
		    						
									 <asp:Image ID="Image2" runat="server" class="Image1" />
                                    &nbsp;<div class="input-group">
                                   <asp:FileUpload ID="FileUpload2" runat="server" onchange="previewImage2(this);"  />
                                        <input class="form-control" placeholder="Elija la imágen..." readonly 
                                            type="text"> <span class="input-group-btn input-group-sm">
                                        <button class="btn btn-fab btn-fab-mini" type="button">
                                            <i class="zmdi zmdi-attachment-alt"></i>
                                        </button>
                                        
                                        </span>
                                     </input>

                                        </div>
               </div></div>

                            </fieldset>

                            <p class="text-center" style="margin-top: 20px;">
                                <asp:Button ID="btnmodificar" runat="server" CssClass="btn btn-info btn-raised btn-sm" Text="Guardar" />
                                <asp:Button ID="Button1" runat="server" Text="Cerrar" OnClientClick="cerrarModal('modal-modificar-libro'); return false;" CssClass="btn btn-info btn-raised btn-sm" />
                            </p>
                        </asp:Panel>

        
    </div>
    </div>

<!-- Modal de Eliminar Libro -->
<div id="modal-eliminar-libro" class="modal">
    <div class="modal-content">
        <h2>Eliminar Libro</h2>
        <!-- Aquí va el contenido específico para eliminar un libro -->
    <div class="col-xs-12 col-sm-6">
		<div class="form-group label-floating">
        <div class="container-fluid">
								<div class="row">
                                <div class="col-xs-12 col-sm-6">
								    	<div class="form-group label-floating">
										  	<label class="control-label">Selecione un ID</label>
										  	<asp:TextBox ID="Txtid" runat="server" class="form-control" type="text" name="editorial-reg" maxlength="30"></asp:TextBox>

										</div>

				    				</div>
					

                    
	</div>
<asp:Button ID="Btneliminar" runat="server" CssClass="btn btn-info btn-raised btn-sm" Text="Eliminar" />
                    <asp:Button ID="btnCerrarModalEliminar" runat="server" Text="Cerrar" OnClientClick="cerrarModal('modal-eliminar-libro'); return false;" CssClass="btn btn-info btn-raised btn-sm" />

	</div>
    </div>
    </div>
</div>
</div>
    <script>
        // Función para abrir un modal específico
    function abrirModal(modalId) {
        const modal = document.getElementById(modalId);
        modal.style.display = 'flex';
    }

    // Función para cerrar un modal específico
    function cerrarModal(modalId) {
        const modal = document.getElementById(modalId);
        modal.style.display = 'none';
    }

    // Cerrar el modal con la tecla Escape
    window.addEventListener('keydown', function(event) {
        if (event.key === 'Escape') {
            const modals = document.querySelectorAll('.modal');
            modals.forEach((modal) => {
                if (modal.style.display === 'flex') {
                    modal.style.display = 'none';
                }
            });
        }
    });
    </script>

			</ul>
		</div>
		
		<!-- Panel listado de administradores -->
		<div class="container-fluid">
			<div class="panel panel-success">
				<div class="panel-heading">
					<h3 class="panel-title"><i class="zmdi zmdi-format-list-bulleted"></i>&nbsp; LISTA DE ADMINISTRADORES</h3>
				</div>
				<div class="panel-body">
					<div class="table-responsive">
						<table class="table table-hover text-center">
							<thead>
								<tr>


    <asp:GridView ID="grlgrilla" runat="server" class="mi-grilla" AutoGenerateColumns="False" DataKeyNames="id">
                        <Columns>
        <asp:BoundField DataField="id" HeaderText="ID" />
        <asp:BoundField DataField="codigo_libro" HeaderText="Codigo libro"/>
        <asp:BoundField DataField="titulo" HeaderText="Titulo" />
        <asp:BoundField DataField="autor" HeaderText="Autor" />
   <asp:BoundField DataField="año" HeaderText="Año Lanzamiento" />
        <asp:BoundField DataField="Categorias" HeaderText="Categoria" />
        <asp:BoundField DataField="editorial" HeaderText="Editorial" />
      <asp:BoundField DataField="Precio" HeaderText="Precio" DataFormatString="{0:$ #,##0.00}" />
    <asp:BoundField DataField="cantidad" HeaderText="Cantidad" />
        <asp:TemplateField HeaderText="Imagen">
            <ItemTemplate>
                <asp:Image ID="Image1" runat="server" ImageUrl='<%# GetImage(Eval("Imagen")) %>' Width="100px" Height="100px" />
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>
     </asp:GridView>
</tr>
   </thead>
      </table>
		</div>
	
                    
				</div>
			</div>
		
		</div>	
		
	</section>
    

	<!--====== Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/dialog-polyfill@0.5.6/dialog-polyfill.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="js/modal.js" type="text/javascript"></script>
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
    <script src="js/des.js" type="text/javascript"></script>
    <script src="Scripts/whatsapp.js" type="text/javascript"></script>
    </form>
</body>
</html>
