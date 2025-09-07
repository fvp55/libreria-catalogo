<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="login.aspx.vb" Inherits="tp_biblio.login1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
	<title>LogIn</title>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<link rel="stylesheet" href="./css/main.css">
</head>
<body>
    
    <div class="full-box login-container cover">
			<p class="text-center text-muted"><i class="zmdi zmdi-account-circle zmdi-hc-5x"></i></p>
<form id="form1" method="" class="logInForm" runat="server">
			<p class="text-center text-muted text-uppercase">Inicia sesión con tu cuenta</p>
			<div class="form-group label-floating">
			  <asp:Label ID="lblUserName" runat="server" CssClass="control-label" AssociatedControlID="txtusuario" Text="Usuario"></asp:Label>
        <asp:TextBox ID="txtusuario" class="form-control" runat="server"></asp:TextBox>
			  <p class="help-block">Escribe tú nombre de usuario</p>
			</div>
			<div class="form-group label-floating">
			  <asp:Label ID="Label1" runat="server" CssClass="control-label" AssociatedControlID="txtcontraseña" Text="Contraseña"></asp:Label>
			 <asp:TextBox ID="txtcontraseña" class="form-control" runat="server"></asp:TextBox>
			  <p class="help-block">Escribe tú contraseña</p>
			</div>
			<div class="form-group text-center">
				<asp:Button ID="btnIniciarSesion" runat="server" Text="Iniciar sesión" CssClass="btn btn-info" ForeColor="White" />
                
			</div>
		<asp:Label ID="lblError" runat="server" CssClass="text-danger" Visible="False"></asp:Label>
	
	<!--====== Scripts -->
	<script src="./js/jquery-3.1.1.min.js"></script>
	<script src="./js/bootstrap.min.js"></script>
	<script src="./js/material.min.js"></script>
	<script src="./js/ripples.min.js"></script>
	<script src="./js/sweetalert2.min.js"></script>
	<script src="./js/jquery.mCustomScrollbar.concat.min.js"></script>
	<script src="./js/main.js"></script>
	<script>
	    $.material.init();
	</script>
</form>
    </form>
    </div>
</body>
</html>
