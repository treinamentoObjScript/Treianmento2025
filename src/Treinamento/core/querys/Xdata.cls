Class Treinamento.core.querys.Xdata Extends Treinamento.core.xdata.Base
{

XData consultaTurma
{
<Query>
<![CDATA[
	SELECT * FROM  Treinamento_Data.Turma WHERE  Curso->Nome=
]]>
</Query>
}

XData consultaUsuario
{
<Query>
<![CDATA[
	SELECT 
    /* Dados do Usuário */
    U.ID,
    U.Nome,
    U.SobreNome,
    U.Sexo,
    U.Email,

    /* Dados do Perfil (one) */
    U.Perfil->ID AS PerfilID,
    U.Perfil->NomePerfil AS PerfilNome,
    U.Perfil->Codigo AS PerfilCodigo,

    /* Dados do Nivel (one, via Perfil) */
    U.Perfil->Nivel->ID AS NivelID,
    U.Perfil->Nivel->NomeNivel AS NivelNome,
    U.Perfil->Nivel->Codigo AS NivelCodigo

FROM Treinamento_Data.Usuario AS U;
]]>
</Query>
}

}
