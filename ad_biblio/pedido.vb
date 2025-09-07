Imports Microsoft.VisualBasic
Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports Microsoft.Practices.EnterpriseLibrary.Data
Imports System.Configuration
Imports System.Data.Common
Public Class pedido
    Dim o_Database As Database

    Public Sub New()
        o_Database = DatabaseFactory.CreateDatabase("Conn")
    End Sub
    Public Function Cargar_Grilla() As DataSet

        Return o_Database.ExecuteDataSet("Cargar_Grilla_libros")

    End Function
    Public Function Cargar_Combo() As DataSet

        Return o_Database.ExecuteDataSet("cargar_combo_categorias")

    End Function
    Public Function Guardar_Pedido(ByVal total As Decimal, ByVal detalles As DataTable) As Boolean
        Using connection As SqlConnection = CType(o_Database.CreateConnection(), SqlConnection)
            connection.Open()
            Using transaction As SqlTransaction = connection.BeginTransaction()

                ' Crear el comando para el procedimiento almacenado
                Using command As New SqlCommand("InsertarPedidoCompleto", connection, transaction)
                    command.CommandType = CommandType.StoredProcedure

                    ' Agregar los parámetros al comando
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
