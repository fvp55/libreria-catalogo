Imports System.IO
Imports System.Data.SqlClient
Imports ad_biblio
Imports System.Data
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.Web.Script.Serialization
Imports System.Net
Imports System.Text
Public Class Catalogo_usuario
    Inherits System.Web.UI.Page
    Dim oDs As New DataSet
    Dim o_pedidos As New Libro
    Protected Function GetImage(ByVal imageData As Object) As String
        If imageData IsNot DBNull.Value Then
            Return "data:image/png;base64," & imageData.ToString()
        End If
        Return "~/images/default.png" ' Imagen por defecto si no hay imagen en la base de datos
    End Function
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Page.IsPostBack = False Then
            Cargar_combo()
            Dim oDs As New DataSet
            Dim o_pedidos As New Libro
            oDs = o_pedidos.Cargar_Grilla()
            ProductRepeater.DataSource = oDs.Tables(0)
            ProductRepeater.DataBind()
        End If

    End Sub
    Protected Function GetOnClientClick(ByVal id As String, ByVal nombre As String, ByVal precio As Decimal) As String
        Return String.Format("addToCart('{0}', '{1}', {2}); return false;", id, nombre, precio)
    End Function
    Public Sub Cargar_combo()
        oDs = o_pedidos.Cargar_Combo
        With cbocategoria
            .DataSource = oDs.Tables(0)
            .DataTextField = oDs.Tables(0).Columns(1).ColumnName
            .DataValueField = oDs.Tables(0).Columns(0).ColumnName
            .DataBind()
        End With
    End Sub

    Protected Sub btnconsulibros_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnconsulibros.Click
        Dim oDs As DataSet = o_pedidos.consultar_libros(cbocategoria.SelectedValue)
        ' Verifica los nombres de columnas disponibles
        If oDs.Tables.Count > 0 AndAlso oDs.Tables(0).Rows.Count > 0 Then
            For Each col As DataColumn In oDs.Tables(0).Columns
                Response.Write("Columna: " & col.ColumnName & "<br/>")  ' Para depurar los nombres de las columnas
            Next
        End If

        ' Enlaza los datos al Repeater
        ProductRepeater.DataSource = oDs.Tables(0)
        ProductRepeater.DataBind()
    End Sub
    Protected Sub EnviarConsultaWhatsApp(ByVal mensaje As String)
        Dim url As String = "https://tu-api-de-whatsapp.com/sendMessage"
        Dim numero As String = "+549357499613" ' El número de WhatsApp destino
        Dim data As String = "{ ""phone"": """ & numero & """, ""message"": """ & mensaje & """ }"

        Using client As New WebClient()
            client.Headers(HttpRequestHeader.ContentType) = "application/json"
            Dim response As String = client.UploadString(url, "POST", data)
            ' Aquí puedes manejar la respuesta de la API
        End Using
    End Sub

    Protected Sub btnQuitarFiltro_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnQuitarFiltro.Click
        ' Llama a la consulta que trae todos los productos sin filtros
        Dim oDs As DataSet = o_pedidos.consultar_todoslibros()

        ' Verifica los nombres de columnas disponibles (para depuración)
        If oDs.Tables.Count > 0 AndAlso oDs.Tables(0).Rows.Count > 0 Then
            For Each col As DataColumn In oDs.Tables(0).Columns
                Response.Write("Columna: " & col.ColumnName & "<br/>")  ' Para depurar los nombres de las columnas
            Next
        End If

        ' Enlaza los datos al Repeater
        ProductRepeater.DataSource = oDs.Tables(0)
        ProductRepeater.DataBind()
        cbocategoria.ClearSelection() ' Limpia cualquier selección del dropdown
    End Sub

End Class