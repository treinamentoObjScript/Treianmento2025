Class Treinamento.Data.Turma Extends (%Persistent, %XML.Adaptor)
{

Property Instrutor As Treinamento.Data.Instrutor [ SqlColumnNumber = 2 ];

Property DataInicio As %Date [ SqlColumnNumber = 3 ];

Property Status As %String [ SqlColumnNumber = 4 ];

Property Alunos As list Of Treinamento.Data.Aluno [ SqlColumnNumber = 5 ];

Property Curso As Treinamento.Data.Curso [ SqlColumnNumber = 6 ];

/// Verifica Status
Method VerificaStatus(curso As %String) As %String [ Language = objectscript ]
{
  Set status = $$$OK   
  Set Clase = $ZNAME
  Set core = ##class(Treinamento.Data.LogMensagem).%New()
    
  Try 
  {
	    //Inicio Gravação Log
        Set StatusTuma = "" 
        Set StatusProcesso = "Metodo VerificaStatus Foi executado com sucesso!"
        Set pStatus = 1
        Set init = core.CriarEntrada("VerificaStatus",Clase)
        Set IdLog = init.%Id()
        
        Set SQL = ##class(Treinamento.core.querys.Xdata).GetXDataWithoutMimeType("consultaTurma")
        Set SQL = SQL_"'"_curso_"'" 
        
        // Validação Base de dados e Cconsultas 
        Set resultSet = ##class(%ResultSet).%New() 
        //Prepara a query mas não executa   
         Set status = resultSet.Prepare(SQL) 
        if $SYSTEM.Status.IsError(Status) return Status
        
        //Executa query se estiver tudo certo
        Set status = resultSet.Execute()
        if $SYSTEM.Status.IsError(Status) return Status
        
        if resultSet.Next()
        {

            Set StatusTuma = resultSet.Get("Status")
        }         

    
    }
    Catch ex 
    {
        Set status= ex.AsStatus()
        Set statusErroEspc = status
        Set erroMsg  = $SYSTEM.Status.GetOneErrorText(status)
        Set pStatus = 0
        Set erro     = "IdLog :"_IdLog_" - ErroLog :"_erroMsg_" Detalhes : "_statusErroEspc
        Set fim = core.Finalizar(IdLog,erro,pStatus)       
        Throw ex
    }
     Set fim = core.Finalizar(IdLog,erro,pStatus)            
  Return StatusTuma
}

ClassMethod ImprimeTurma(curso As %String) As %String [ Language = objectscript ]
{
     Set tSC = $$$OK
      Set core = ##class(Treinamento.Data.LogMensagem).%New()
      Set StatusProcesso = "Metodo ImprimeTurma executado com sucesso"
    
      Try 
        {                

            Set Status = $$$OK  

            Set pStatus = 1
            Set init = core.CriarEntrada("VerificaStatus",Clase)
            Set IdLog = init.%Id()

            Set SQL = ##class(Treinamento.core.querys.Xdata).GetXDataWithoutMimeType("consultaTurma")
            Set SQL = SQL_"'"_curso_"'"  
            Set resultSet = ##class(%ResultSet).%New()

            Set status = resultSet.Prepare(SQL)
            if $SYSTEM.Status.IsError(Status) return Status
            
            Set status = resultSet.Execute()
            if $SYSTEM.Status.IsError(Status) return Status

            If resultSet.Next()
            {
                Set idTurma = resultSet.Get("ID")
                Set turma = ##class(Treinamento.Data.Turma).%OpenId(idTurma)
            }
            For x= 1:1: turma.Alunos.Count()
            {
                Set aluno = turma.Alunos.GetAt(x)
            // W "Nome : "_aluno.Nome, " Matricula : "_aluno.Matricula, " Idade :"_aluno.Idade, !
            }
        }
        Catch(exception)
        {
            Set status= ex.AsStatus()
            Set statusErroEspc = status
            Set erroMsg  = $SYSTEM.Status.GetOneErrorText(status)
            Set pStatus = 0
            Set erro     = "IdLog :"_IdLog_" - ErroLog :"_erroMsg_" Detalhes : "_statusErroEspc
            Set fim = core.Finalizar(IdLog,erro,pStatus)       
        
            Throw exception          

        }
        Set fim = core.Finalizar(IdLog,StatusProcesso,pStatus)   
   
    
    return
}

Storage Default
{
<Data name="TurmaDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Instrutor</Value>
</Value>
<Value name="3">
<Value>DataInicio</Value>
</Value>
<Value name="4">
<Value>Status</Value>
</Value>
<Value name="5">
<Value>Alunos</Value>
</Value>
<Value name="6">
<Value>Curso</Value>
</Value>
</Data>
<DataLocation>^Treinamento.Data.TurmaD</DataLocation>
<DefaultData>TurmaDefaultData</DefaultData>
<IdLocation>^Treinamento.Data.TurmaD</IdLocation>
<IndexLocation>^Treinamento.Data.TurmaI</IndexLocation>
<StreamLocation>^Treinamento.Data.TurmaS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
