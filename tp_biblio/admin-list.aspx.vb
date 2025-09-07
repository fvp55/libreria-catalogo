Imports System.IO
Imports System.Data.SqlClient
Imports ad_biblio
Imports System.Data
Imports System.Drawing
Imports System.Drawing.Imaging
Public Class admin_list
    Inherits System.Web.UI.Page
    Dim oDs As New DataSet
    Dim o_libros As New Libro
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Page.IsPostBack = False Then
            cargar_grilla()
            Cargar_combo()
            Cargar_combo2()
            Cargar_combo3()
        End If
    End Sub
    Protected Sub btnac_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnac.Click
        Page.Validate()
        If Page.IsValid Then
            If txtconsultarid.Text <> "" Then
                oDs = New DataSet
                o_libros = New Libro
                oDs = o_libros.Consultar_ID(txtconsultarid.Text)
                With grlgrilla
                    .DataSource = oDs.Tables(0)
                    .DataBind()
                End With
            Else
                Response.Write("<script>alert('Ingrese un ID');</script>")
            End If
            limpiar_consultas()
        End If
    End Sub
    Protected Sub btnacl_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnacl.Click
        Page.Validate()
        If Page.IsValid Then
            If txtconsulcodlib.Text <> "" Then
                oDs = New DataSet
                o_libros = New Libro
                oDs = o_libros.Consultar_codigo(txtconsulcodlib.Text)
                With grlgrilla
                    .DataSource = oDs.Tables(0)
                    .DataBind()
                End With
            Else
                Response.Write("<script>alert('Ingrese el Codigo del Libro');</script>")
            End If
            limpiar_consultas()
        End If
    End Sub

    Protected Sub btnautorcons_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnautorcons.Click
        Page.Validate()
        If Page.IsValid Then
            If txtautorcons.Text <> "" Then
                oDs = New DataSet
                o_libros = New Libro
                oDs = o_libros.Consultar_autor(txtautorcons.Text)
                With grlgrilla
                    .DataSource = oDs.Tables(0)
                    .DataBind()
                End With
            Else
                Response.Write("<script>alert('Ingrese el autor para consultar');</script>")
            End If
            limpiar_consultas()
        End If
    End Sub
    Protected Sub btncatcons_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btncatcons.Click
        Page.Validate()
        If Page.IsValid Then
            If cboconsulcategoria.SelectedValue <> "" Then
                oDs = New DataSet
                o_libros = New Libro
                oDs = o_libros.consultar_categorias(cboconsulcategoria.SelectedValue)
                With grlgrilla
                    .DataSource = oDs.Tables(0)
                    .DataBind()
                End With
            Else
                Response.Write("<script>alert('Elige una Categoria para consultar');</script>")
            End If
        End If
    End Sub
    Protected Sub btnQuitarFiltro_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnQuitarFiltro.Click
        cargar_grilla()
    End Sub
    Private Sub cargar_grilla()

        Dim oDs As New DataSet
        Dim o_libros As New Libro
        oDs = o_libros.Cargar_Grilla()

        With grlgrilla
            .DataSource = oDs.Tables(0)
            .DataBind()
        End With
    End Sub

    ' Método para convertir la imagen Base64 a un formato visible
    Protected Function GetImage(ByVal imageData As Object) As String
        If imageData IsNot DBNull.Value Then
            Return "data:image/png;base64," & imageData.ToString()
        End If
        Return Nothing
    End Function

    Public Function RedimensionarImagen(ByVal base64String As String, ByVal maxWidth As Integer, ByVal maxHeight As Integer) As String
        Dim imageBytes As Byte() = Convert.FromBase64String(base64String)

        Using ms As New MemoryStream(imageBytes)
            Dim imagenOriginal As Image = Image.FromStream(ms)
            Dim imgWidth As Integer = imagenOriginal.Width
            Dim imgHeight As Integer = imagenOriginal.Height

            Dim ratioX As Double = maxWidth / imgWidth
            Dim ratioY As Double = maxHeight / imgHeight
            Dim ratio As Double = Math.Min(ratioX, ratioY)

            Dim nuevoAncho As Integer = Convert.ToInt32(imgWidth * ratio)
            Dim nuevoAlto As Integer = Convert.ToInt32(imgHeight * ratio)

            Dim imagenRedimensionada As New Bitmap(nuevoAncho, nuevoAlto)
            Using g As Graphics = Graphics.FromImage(imagenRedimensionada)
                g.InterpolationMode = Drawing2D.InterpolationMode.HighQualityBicubic
                g.DrawImage(imagenOriginal, 0, 0, nuevoAncho, nuevoAlto)
            End Using

            Using msRedimensionada As New MemoryStream()
                imagenRedimensionada.Save(msRedimensionada, ImageFormat.Jpeg)
                Dim imagenRedimensionadaBytes As Byte() = msRedimensionada.ToArray()
                Return Convert.ToBase64String(imagenRedimensionadaBytes)
            End Using
        End Using
    End Function
    Public Sub Cargar_combo()
        oDs = o_libros.Cargar_Combo
        With cbocategorias
            .DataSource = oDs.Tables(0)
            .DataTextField = oDs.Tables(0).Columns(1).ColumnName
            .DataValueField = oDs.Tables(0).Columns(0).ColumnName
            .DataBind()
        End With
    End Sub
    Public Sub Cargar_combo2()
        oDs = o_libros.Cargar_Combo
        With cbocategorias2
            .DataSource = oDs.Tables(0)
            .DataTextField = oDs.Tables(0).Columns(1).ColumnName
            .DataValueField = oDs.Tables(0).Columns(0).ColumnName
            .DataBind()
        End With
    End Sub
    Public Sub Cargar_combo3()
        oDs = o_libros.Cargar_Combo
        With cboconsulcategoria
            .DataSource = oDs.Tables(0)
            .DataTextField = oDs.Tables(0).Columns(1).ColumnName
            .DataValueField = oDs.Tables(0).Columns(0).ColumnName
            .DataBind()
        End With
    End Sub

    Protected Sub BtnGuardar_Click(ByVal sender As Object, ByVal e As EventArgs) Handles BtnGuardar.Click
        Try
            If FileUpload1.HasFile Then
                ' Convertir la imagen a un array de bytes
                Dim imageBytes As Byte() = Nothing
                Using br As New BinaryReader(FileUpload1.PostedFile.InputStream)
                    imageBytes = br.ReadBytes(FileUpload1.PostedFile.ContentLength)
                End Using

                ' Convertir el array de bytes a Base64
                Dim base64String As String = Convert.ToBase64String(imageBytes)
                Dim base64ImagenRedimensionada As String = RedimensionarImagen(base64String, 300, 300)

                Image1.ImageUrl = "data:image/jpeg;base64," & base64ImagenRedimensionada

                ' Guardar en la base de datos
                Dim oObjeto As New Libro
                oObjeto.cargar_libro(txtcodigolibro.Text, txttitulo.Text, txtautor.Text, txtaño.Text, cbocategorias.SelectedValue, txteditorial.Text, txtPrecio.Text, txtcantidad.Text, txtResumen.Text, base64String)

                Response.Write("<script>alert('Producto guardado exitosamente');</script>")

            Else
                Response.Write("<script>alert('No se pudo guardar la imagen');</script>")
            End If

            cargar_grilla()
            limpiar()

        Catch ex As Exception
            ' Mostrar error específico
            Response.Write("<script>alert('Error: " & ex.Message & "');</script>")
        End Try
    End Sub
    Public Sub limpiar()
        txtcodigolibro.Text = ""
        txtaño.Text = ""
        txtcantidad.Text = ""
        txtautor.Text = ""
        txteditorial.Text = ""
        txtPrecio.Text = ""
        txtResumen.Text = ""
        txttitulo.Text = ""
        Image1.ImageUrl = Nothing
    End Sub
    Public Sub limpiar_consultas()
        txtconsulcodlib.Text = ""
        txtconsultarid.Text = ""
        txtautorcons.Text = ""
    End Sub
    Protected Sub Button1_Click(ByVal sender As Object, ByVal e As EventArgs) Handles Btneliminar.Click
        If Txtid.Text <> "" Then

            oDs = New DataSet
            o_libros = New Libro
            o_libros.Eliminar(Txtid.Text)
            Response.Write("<script>alert('SU LIBRO SE HA ELIMINADO CON EXITO');</script>")

            Cargar_Grilla()
        Else
            Response.Write("<script>alert('ID INGRESADO NO VALIDO,POR FAVOR REINTENTAR');</script>")
        End If
    End Sub
    Protected Sub btnmodificar_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnmodificar.Click
        ' Verificar si se ha cargado un archivo
        If Not FileUpload2.HasFile Then
            Response.Write("<script>alert('Por favor, seleccione una imagen');</script>")
            Exit Sub
        End If

        ' Convertir la imagen a un array de bytes
        Dim imageBytes As Byte() = Nothing
        Using br As New BinaryReader(FileUpload2.PostedFile.InputStream)
            imageBytes = br.ReadBytes(FileUpload2.PostedFile.ContentLength)
        End Using

        ' Convertir el array de bytes a Base64 y redimensionar
        Dim base64String As String = Convert.ToBase64String(imageBytes)
        Dim base64ImagenRedimensionada As String = RedimensionarImagen(base64String, 300, 300)

        If String.IsNullOrEmpty(base64ImagenRedimensionada) Then
            Response.Write("<script>alert('Hubo un problema al redimensionar la imagen');</script>")
            Exit Sub
        End If

        ' Validar que se ha proporcionado un ID
        If String.IsNullOrEmpty(Txtid2.Text) OrElse String.IsNullOrEmpty(txtcodigolibro2.Text) Then
            Response.Write("<script>alert('Por favor, complete todos los campos requeridos');</script>")
            Exit Sub
        End If

        ' Intentar modificar los datos
        Try
            oDs = New DataSet
            Dim o_libro As New Libro
            o_libros.Modificar_datos(Txtid2.Text, txtcodigolibro2.Text, txttitulo2.Text, txtautor2.Text, txtaño2.Text, cbocategorias2.SelectedValue, txteditorial2.Text, txtPrecio2.Text, txtcantidad2.Text, txtResumen2.Text, base64String)
            Response.Write("<script>alert('Producto guardado exitosamente');</script>")
        Catch ex As Exception
            Response.Write("<script>alert('Error al guardar los datos: " & ex.Message & "');</script>")
            Exit Sub
        End Try

        ' Cargar la grilla
        cargar_grilla()

    End Sub
End Class