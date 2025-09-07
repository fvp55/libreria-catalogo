Imports Microsoft.VisualBasic
Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports Microsoft.Practices.EnterpriseLibrary.Data
Imports System.Configuration
Imports System.Data.Common
Public Class Libro
    Dim o_Database As Database

    Public Sub New()
        o_Database = DatabaseFactory.CreateDatabase("Conn")
    End Sub
    Public Function Cargar_Combo() As DataSet

        Return o_Database.ExecuteDataSet("cargar_combo_categorias")

    End Function
    Public Function cargar_libro(ByVal codigo_libro As String, ByVal titulo As String, ByVal autor As String, ByVal año As String, ByVal categoria As Integer, ByVal editorial As String, ByVal precio As Double, ByVal cantidad As Double, ByVal descripcion As String, ByVal imagen As String) As Double
        Return o_Database.ExecuteScalar("cargar_libro", codigo_libro, titulo, autor, año, categoria, editorial, precio, cantidad, descripcion, imagen)
    End Function
    Public Function Modificar_datos(ByVal id As Integer, ByVal codigo_libro As String, ByVal titulo As String, ByVal autor As String, ByVal año As String, ByVal categoria As Integer, ByVal editorial As String, ByVal precio As Double, ByVal cantidad As Double, ByVal descripcion As String, ByVal imagen As String) As Double
        Return o_Database.ExecuteScalar("modificar_datos", id, codigo_libro, titulo, autor, año, categoria, editorial, precio, cantidad, descripcion, imagen)
    End Function
    Public Function Eliminar(ByVal id_libro As Integer) As Double
        Return o_Database.ExecuteScalar("Eliminar_libro", id_libro)
    End Function
    Public Function Consultar_ID(ByVal id As Integer) As DataSet
        Return o_Database.ExecuteDataSet("Consultar_ID", id)
    End Function
    Public Function Consultar_codigo(ByVal codigo_libro As String) As DataSet
        Return o_Database.ExecuteDataSet("consultar_codlibro", codigo_libro)
    End Function
    Public Function Consultar_autor(ByVal autor As String) As DataSet
        Return o_Database.ExecuteDataSet("consultar_autor", autor)
    End Function
    Public Function consultar_categorias(ByVal categoria As Integer) As DataSet
        Return o_Database.ExecuteDataSet("consultar_categorias", categoria)
    End Function
    Public Function consultar_libros(ByVal Categorias As Integer) As DataSet

        Return o_Database.ExecuteDataSet("consul_libros", Categorias)
    End Function
    Public Function consultar_todoslibros() As DataSet

        Return o_Database.ExecuteDataSet("consul_todoslibros")
    End Function
    Public Function Cargar_Grilla() As DataSet

        Return o_Database.ExecuteDataSet("Cargar_Grilla_libros")

    End Function

    Public Function Consultartodoslibros(ByVal librosid As Integer) As DataSet
        Return o_Database.ExecuteDataSet("consultar_todo", librosid)

    End Function

    Public Sub ActualizarEstado(ByVal libroId As Integer, ByVal estado As Boolean)
        Dim query As String = "cambio_estado"

        ' Crear los parámetros y asegurar que el tipo de dato es correcto
        Dim parametros As New List(Of SqlParameter) From {
            New SqlParameter("@estado", SqlDbType.Bit) With {.Value = estado},
            New SqlParameter("@libroId", SqlDbType.Int) With {.Value = libroId}
        }

        ' Ejecutar la consulta
        o_Database.ExecuteNonQuery(query, parametros.ToArray())
    End Sub
    Public Function Guardar_Pedido(ByVal id As Integer, ByVal total As Decimal, ByVal detalles As DataTable) As Boolean


        Using connection As DbConnection = o_Database.CreateConnection()
            connection.Open()
            ' Iniciar una transacción
            Using transaction As SqlTransaction = connection.BeginTransaction()

                ' Crear el comando para el procedimiento almacenado
                Using command As New SqlCommand("InsertarPedidoCompleto", connection, transaction)
                    command.CommandType = CommandType.StoredProcedure

                    ' Agregar los parámetros al comando
                    command.Parameters.Add(New SqlParameter("@ClienteId", SqlDbType.Int)).Value = id

                    command.Parameters.Add(New SqlParameter("@Total", SqlDbType.Decimal)).Value = total

                    ' Crear el parámetro para el tipo estructurado
                    Dim detallesParam As New SqlParameter("@Detalles", SqlDbType.Structured)
                    detallesParam.TypeName = "dbo.DetallesPedidoType"
                    detallesParam.Value = detalles
                    command.Parameters.Add(detallesParam)

                    ' Ejecutar el comando
                    command.ExecuteNonQuery()

                    ' Confirmar la transacción
                    transaction.Commit()

                End Using
            End Using
        End Using
        Return True

    End Function
End Class
