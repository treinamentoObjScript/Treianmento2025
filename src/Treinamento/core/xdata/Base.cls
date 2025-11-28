Class Treinamento.core.xdata.Base [ Abstract ]
{

/// 
/// CriaÃ§Ã£o								 <br>		
/// DescriÃ§Ã£o    : MÃ©todo para recuperaÃ§Ã£o de templates com MIME Types definidos dentro dos blocos xDatas. <br>
/// Desenvolvedor: Anderson Soares 		 <br>
/// Dt InclusÃ£o  : 20/03/2024			 <br>
/// AtualizaÃ§Ãµes :						 <br>
ClassMethod GetXData(pXDataName As %String) As %GlobalCharacterStream
{
	; - Get a stream from the XData block contained on child class:
	Set xdataID = ..%ClassName(1)_"||"_pXDataName
	Set compiledXdata = ##Class(%Dictionary.CompiledXData).%OpenId(xdataID)
	
	If ('$IsObject(compiledXdata))
	{
		Return ""
	}
	
	Return compiledXdata.Data
}

/// 
/// CriaÃ§Ã£o								 <br>		
/// DescriÃ§Ã£o    : MÃ©todo para recuperaÃ§Ã£o de templates de comandos DML. <br>
/// Desenvolvedor: Anderson Soares		 <br>
/// Dt InclusÃ£o  : 20/03/2024		 <br>
/// AtualizaÃ§Ãµes :						 <br>	
/// 
ClassMethod GetXDataWithoutMimeType(pXDataName As %String) As %String
{
	Set tReturnQuery = ""
	
	If (pXDataName = "")
	{
		Return tReturnQuery
	}
	
	; - Get a stream from the XData block contained on child class:
	Set tXDataID = ..%ClassName(1)_"||"_pXDataName
	Set tCompiledXData = ##Class(%Dictionary.CompiledXData).%OpenId(tXDataID)
	
	If ('$IsObject(tCompiledXData))
	{
		Return tReturnQuery
	}
	
	Set tReturnQuery = $Piece($Piece(tCompiledXData.Data.Read($$$MaxLocalLength), "<Query>", 2), "</Query>", 1)
	Set tReturnQuery = $Piece($Piece(tReturnQuery, "<![CDATA[", 2), "]]>", 1)
	
	; - remove tab, carriage return e line feed.
	Set tReturnQuery = $Translate(tReturnQuery, $Char(9,13,10), "  ")
	
	Return tReturnQuery
}

}
