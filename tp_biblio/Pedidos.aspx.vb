Imports System.Data
Imports ad_biblio
Imports System.IO
Imports System.Web.Script.Serialization
Imports System.Data.SqlClient
Public Class Pedidos
    Inherits System.Web.UI.Page
    Dim oDs As New DataSet
    Dim o_Pedidos As New Libro
    Public totalgeneral As Decimal = 0
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            CopiarCardAPedido()
            ' Verificar si la página fue referida desde tarjetas.aspx
            If Request.UrlReferrer IsNot Nothing AndAlso Request.UrlReferrer.Segments.Last().ToLower() = "Catalogo.aspx" Then
                ' Solo procesar y mostrar la sesión "card" si viene de tarjetas.aspx
            Else
                ' Si la página no viene de tarjetas.aspx, limpiar la sesión "card" para evitar que se muestren datos
                Session("card") = Nothing

                Session("CardProcessed") = Nothing
            End If
        End If

        If Request.HttpMethod = "POST" AndAlso Request.UrlReferrer IsNot Nothing Then
            If Request.UrlReferrer.Segments.Last().ToLower() = "catalogo.aspx" Then
                ' Leer y procesar el JSON recibido desde catalogo.aspx
                Dim json As String = New StreamReader(Request.InputStream).ReadToEnd()
                Dim js As New JavaScriptSerializer()
                Dim data = js.Deserialize(Of Dictionary(Of String, Object))(json)
                If data.ContainsKey("cart") Then
                    Dim cart As List(Of CartItem) = js.ConvertToType(Of List(Of CartItem))(data("cart"))
                    Session("card") = cart
                End If
                If Not IsPostBack Then
                    If Session("card") IsNot Nothing Then
                        CopiarCardAPedido()
                    End If
                End If
            End If
        End If
    End Sub

    Public Class CartItem
        Public Property productId As Integer
        Public Property nombre As String
        Public Property Precio As Decimal
        Public Property Cantidad As Integer
        Public Property Total As Decimal
    End Class

    ' Método para copiar los datos del carrito a la grilla
    Protected Sub CopiarCardAPedido()
        If Session("card") IsNot Nothing Then
            ' Obtener la lista de CartItems desde la sesión
            Dim cart As List(Of CartItem) = CType(Session("card"), List(Of CartItem))

            ' Verificar que la lista no esté vacía
            If cart IsNot Nothing AndAlso cart.Count > 0 Then
                ' Obtener el DataTable de la sesión Pedido
                Dim dtPedido As DataTable = Pedido

                ' Limpiar los datos anteriores
                dtPedido.Rows.Clear()

                ' Agregar cada item del carrito al DataTable
                For Each item As CartItem In cart
                    Dim dr As DataRow = dtPedido.NewRow()
                    dr("id") = item.productId
                    dr("Titulo") = item.nombre
                    dr("PrecioUnitario") = item.Precio
                    dr("Cantidad") = item.Cantidad
                    dr("Total") = item.Total
                    dtPedido.Rows.Add(dr)
                Next

                ' Guardar el DataTable actualizado en la sesión
                Pedido = dtPedido

                ' Verificar si el DataTable tiene filas
                If dtPedido.Rows.Count > 0 Then
                    grdGrilla.DataSource = dtPedido
                    grdGrilla.DataBind()
                Else
                    Response.Write("El DataTable está vacío después de agregar los items.")
                End If

                ' Actualizar el total general
                ActualizarTotalGeneral()
            Else
                Response.Write("El carrito está vacío o no tiene elementos.")
            End If
        Else
            Response.Write("No se encontró la sesión 'card'.")
        End If
    End Sub

    ' Método para actualizar el total general
    Private Sub ActualizarTotalGeneral()
        Dim totalGeneral As Decimal = 0

        For Each row As DataRow In Pedido.Rows
            totalGeneral += Convert.ToDecimal(row("Total"))
        Next

        txtTotal.Text = totalGeneral.ToString("F2")
    End Sub

    ' Propiedad que maneja el DataTable en la sesión
    Private Property Pedido As DataTable
        Get
            If Session("Pedido") Is Nothing Then
                Dim dt As New DataTable()
                dt.Columns.Add("id", GetType(Integer))
                dt.Columns.Add("Titulo", GetType(String))
                dt.Columns.Add("PrecioUnitario", GetType(Decimal))
                dt.Columns.Add("Cantidad", GetType(Integer))
                dt.Columns.Add("Total", GetType(Decimal))
                Session("Pedido") = dt
            End If
            Return CType(Session("Pedido"), DataTable)
        End Get
        Set(ByVal value As DataTable)
            Session("Pedido") = value
        End Set
    End Property

    Protected Sub grdGrilla_RowDeleting(ByVal sender As Object, ByVal e As GridViewDeleteEventArgs)
        ' Obtén el ProductoId de la fila seleccionada
        Dim productoId As Integer = Convert.ToInt32(grdGrilla.DataKeys(e.RowIndex).Value)

        EliminarItemDelPedido(productoId)

        ' Actualiza la grilla si es necesario
        grdGrilla.DataBind()
    End Sub
    Private Sub EliminarItemDelPedido(ByVal productoId As Integer)
        ' Obtiene el DataTable almacenado en la sesión
        Dim dt As DataTable = CType(Session("Pedido"), DataTable)

        ' Busca la fila con el ProductoId especificado
        For Each row As DataRow In dt.Rows
            If Convert.ToInt32(row("id")) = productoId Then
                dt.Rows.Remove(row)
                Exit For
            End If
        Next

        ' Guarda el DataTable actualizado en la sesión
        Session("Pedido") = dt

        ' Vuelve a enlazar los datos al GridView
        grdGrilla.DataSource = dt
        grdGrilla.DataBind()
    End Sub

    Protected Sub cmbGuardar_Click(ByVal sender As Object, ByVal e As EventArgs) Handles cmbGuardar.Click

        Dim total As Decimal = Convert.ToDecimal(txtTotal.Text)

        ' Crear y llenar la tabla de detalles del pedido
        Dim detalles As New DataTable()
        detalles.Columns.Add("id", GetType(Integer))
        detalles.Columns.Add("Cantidad", GetType(Integer))
        detalles.Columns.Add("PrecioUnitario", GetType(Decimal))

        ' Asegúrate de que la tabla Pedido contiene las columnas necesarias
        If Pedido.Columns.Contains("id") AndAlso Pedido.Columns.Contains("Cantidad") AndAlso Pedido.Columns.Contains("PrecioUnitario") Then
            For Each row As DataRow In Pedido.Rows
                detalles.Rows.Add(row("id"), row("Cantidad"), row("PrecioUnitario"))
            Next
        Else
            Response.Write("<script>alert('La tabla Pedido no contiene las columnas necesarias.');</script>")
            Return
        End If

        ' Llamar al método para guardar el pedido
        Dim o_Pedidos As New pedido()
        Dim resultado As Boolean = o_Pedidos.Guardar_Pedido( total, detalles)

        If resultado Then
            ' Mostrar un mensaje de éxito y limpiar los controles
            Response.Write("<script>alert('Pedido guardado exitosamente');</script>")
            LimpiarControles()
        Else
            ' Mostrar un mensaje de error
            Response.Write("<script>alert('Error al guardar el pedido');</script>")
        End If
    End Sub
    Private Sub LimpiarControles()
        Pedido.Clear()
        grdGrilla.DataSource = Nothing
        grdGrilla.DataBind()
        txtTotal.Text = ""

    End Sub
End Class
