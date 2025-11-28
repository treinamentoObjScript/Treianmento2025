Class Treinamento.Data.VO.Usuario Extends (%SerialObject, %XML.Adaptor)
{

Property IdUsuario As %Integer;

Property Nome As %String;

Property SobreNome As %String;

Property Sexo As %String;

Property Email As %String;

Property Perfil As %String;

Property Nivel As %String;

Storage Default
{
<Data name="UsuarioState">
<Value name="1">
<Value>IdUsuario</Value>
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
<Value>Perfil</Value>
</Value>
<Value name="7">
<Value>Nivel</Value>
</Value>
</Data>
<State>UsuarioState</State>
<StreamLocation>^Treinamento.Data.VO.UsuarioS</StreamLocation>
<Type>%Storage.Serial</Type>
}

}
