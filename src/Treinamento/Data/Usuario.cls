Class Treinamento.Data.Usuario Extends (%Persistent, %XML.Adaptor)
{

Property Nome As %String(MAXLEN = "") [ SqlColumnNumber = 2 ];

Property SobreNome As %String [ SqlColumnNumber = 3 ];

Property Sexo As %String [ SqlColumnNumber = 4 ];

Property Email As %String [ SqlColumnNumber = 5 ];

Property ListaUsuarios As list Of Treinamento.Data.VO.Usuario;

// Perfil atribuido ao user 

Relationship Perfil As Treinamento.Data.Perfil [ Cardinality = one, Inverse = Usuarios ];

ClassMethod ConsultaUsuario(pStatus As %Boolean) As Treinamento.Data.Usuario
{
   
    try 
    {   
        #Dim StatusCode   As %Status            = $SYSTEM.Status.OK()
        #Dim exception    As %Exception.General = ""
        #Dim SQL          As %String
        #Dim resultSet    As %ResultSet 
        #Dim entry        AS Usuario        = ..%New()

        Set SQL = ##class(Treinamento.core.querys.Xdata).GetXDataWithoutMimeType("ConsultaUsuario")
        Set resultSet = ##class(%ResultSet).%New()
        Set statusCode = resultSet.Prepare(SQL)
        set statusCode = resultSet.Execute()
        if $System.Status.Error(statusCode) return statusCode
           Set pItem = ##class(Treinamento.Data.VO.Usuario).%New()
           
            Set pItem.ID        = resultSet.%Get("ID")
            Set pItem.Nome      = resultSet.%Get("Nome")
            Set pItem.SobreNome = resultSet.%Get("SobreNome")
            Set pItem.Sexo      = resultSet.%Get("Sexo")
            Set pItem.Email     = resultSet.%Get("Email")
            Set pItem.PerfilID     = resultSet.%Get("PerfilID")
            Set pItem.PerfilNome   = resultSet.%Get("PerfilNome")
            Set pItem.PerfilCodigo = resultSet.%Get("PerfilCodigo")          
            Set pItem.NivelID     = resultSet.%Get("NivelID")
            Set pItem.NivelNome   = resultSet.%Get("NivelNome")
            Set pItem.NivelCodigo = resultSet.%Get("NivelCodigo")           
          

    }
    Catch(exception)
    {
        Set tSC           = exception.AsStatus()
        Set erroMensagem  = $SYSTEM.Status.GetOneErrorText(tSC)
        Throw exception
        
    }
    return entry
}

Storage Default
{
<Data name="UsuarioDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Nome</Value>
</Value>
<Value name="3">
<Value>SobreNome</Value>
</Value>
<Value name="4">
<Value>Sexo</Value>
</Value>
<Value name="5">
<Value>Email</Value>
</Value>
<Value name="6">
<Value>ListaUsuarios</Value>
</Value>
<Value name="7">
<Value>Perfil</Value>
</Value>
</Data>
<DataLocation>^Treinamento.Data.UsuarioD</DataLocation>
<DefaultData>UsuarioDefaultData</DefaultData>
<IdLocation>^Treinamento.Data.UsuarioD</IdLocation>
<IndexLocation>^Treinamento.Data.UsuarioI</IndexLocation>
<StreamLocation>^Treinamento.Data.UsuarioS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
