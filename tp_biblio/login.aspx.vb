Public Class login1
    Inherits System.Web.UI.Page
    Protected Sub btnIniciarSesion_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnIniciarSesion.Click
        If txtusuario.Text = "admin" And txtcontraseña.Text = "123" Then
            Response.Redirect("admin-list.aspx")
        ElseIf txtusuario.Text = "usu" And txtcontraseña.Text = "1" Then
            Response.Redirect("Catalogo-usuario.aspx")
        Else
        ' Mostrar mensaje de error si las credenciales son incorrectas
        lblError.Text = "Usuario o contraseña incorrectos."
        lblError.Visible = True
        End If
    End Sub
End Class