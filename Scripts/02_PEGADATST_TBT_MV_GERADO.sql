/*
  SCRIPT GERADO A PARTIR DO PegadaMV (IDB_PEGADA) EM 09/12/2026 10:51:47
  EXECUTAR COMO SCRIPT (F5) CONECTADO NO PegadaTST.
  Views replicadas: 75
*/
SET DEFINE OFF
SET SCAN OFF
SET SQLBLANKLINES ON
SET SERVEROUTPUT ON

-- ATENCAO: AFV_CARACTERISTICA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_CONFIGURACAO_NIVEL esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_EVENTO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_FOTO_PRODUTO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_FOTO_PRODUTO_EXTRA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_ITEM_TABELA_PRECO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_LINHA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_LINHA_CARACTERISTICA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_MARCA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_MARKETING esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_MODELO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_MODELO_CARACTERISTICA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_NIVEL1 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_NIVEL2 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_NIVEL3 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_NIVEL4 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_NIVEL5 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_PESSOA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_PESSOA_MARCA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_PESSOA_TABELA_PRECO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_PRODUTO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_PRODUTO_CARACTERISTICA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_REPRESENTANTE_PREPOSTO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_TABELA_PRECO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_TIPO_MARKETING esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: AFV_TIPO_PESSOA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_CARRINHO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_CATALOGO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_CATEGORIA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_CLIENTE_CATALOGO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_CLIENTE_CNPJ esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_CLIENTE_MIDIA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_COLECAO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_DERIVACAO_PRONTA_ENTREGA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_DESCONTO_FAIXA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_FERIADO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_FORMA_PAGAMENTO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_FOTO_MARCA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_FOTO_PRODUTO_MINI esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_GENERO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_GRADE_ITEM_CARRINHO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_ITEM_CARRINHO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_ITEM_CARRINHO_DESC esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_LINHA_CARACTERISTICA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_META esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_MIDIA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_MODELO_CATALOGO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_MODELO_NIVEL3 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_MODELO_TAMANHO_CAIXA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_NIVEL3 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_NIVEL4 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_NIVEL5 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_NIVEL6 esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_OCASIAO_USO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_PESSOA_FORMA_PGTO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_PESSOA_LINHA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_PESSOA_MARCA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_PESSOA_MODELO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_PRAZO_FAIXA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_PRODUTO_TAMANHO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_PUBLICO esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_REDE_CLIENTE esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_REFERENCIA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_SITUACAO_VENDA_CLIENTE esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_TIPO_CARACTERISTICA esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: TBT_UF esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.
-- ATENCAO: view AFV_FOTO_PRODUTO_MINI nao faz parte da carga: NAO replicada.
-- ATENCAO: view VIEW_SITUACAO_CLIENTE nao faz parte da carga: NAO replicada.

------------------------------------------------------------------------------------------------
-- 1) VIEWS *_MV_*
------------------------------------------------------------------------------------------------

-- AFV_FOTO_MARCA -> AFV_MV_FOTO_MARCA
CREATE OR REPLACE FORCE VIEW "AFV_MV_FOTO_MARCA" ("CODMARCA", "CODFOTO", "IMAGEM", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID", "IDEXTERNO", "CODFOTOMARCA", "PLATAFORMA") AS
  SELECT
	TAB.CodMarca AS CodMarca
	, TAB.CodFoto AS CodFoto
	, TAB.Imagem AS Imagem
	, TAB.CtrlOperacao AS CtrlOperacao
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID
	, TAB.IDExterno AS IDExterno
	, TAB.CodFotoMarca AS CodFotoMarca
	, NULL AS Plataforma

FROM AFV_FOTO_MARCA TAB
/

-- AFV_USUARIO -> AFV_MV_USUARIO
CREATE OR REPLACE FORCE VIEW "AFV_MV_USUARIO" ("CODUSUARIO", "LOGIN", "SENHA", "CODPESSOA", "CODEXTERNO", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID", "IDEXTERNO", "PRIMEIROACESSO", "INDATIVO", "SENHACRIPTO") AS
  SELECT
		TAB.CodUsuario AS CodUsuario
		, TAB.Login AS Login
		, TAB.Senha AS Senha
		, TAB.CodPessoa AS CodPessoa
		, TAB.CodExterno AS CodExterno
		, TAB.CtrlOperacao AS CtrlOperacao
		, TAB.CtrlDataOperacao AS CtrlDataOperacao
		, TAB.ID AS ID
		, TAB.IDExterno AS IDExterno
		, TAB.PrimeiroAcesso AS PrimeiroAcesso
		, TAB.IndAtivo AS IndAtivo
		, null AS SenhaCripto
FROM AFV_USUARIO TAB
/

-- TBT_CARACTERISTICA -> TBT_MV_CARACTERISTICA
CREATE OR REPLACE FORCE VIEW "TBT_MV_CARACTERISTICA" ("CODCARACTERISTICA", "CODTIPOCARACTERISTICA", "DESCRICAO", "TITULO", "IMAGEM", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID", "INDATIVO", "ORDEM", "CODCOLECAO", "ARQUIVO", "CODIDIOMA") AS
  SELECT codcaracteristica, codtipocaracteristica, descricao, titulo, imagem,
          ctrloperacao, ctrldataoperacao, ID, indativo, 1 AS ordem,
          NULL AS codcolecao, NULL AS arquivo, CodIdioma
     FROM afv_caracteristica
/

-- TBT_CARGO -> TBT_MV_CARGO
CREATE OR REPLACE FORCE VIEW "TBT_MV_CARGO" ("DESCRICAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT Descricao, ID, CtrlDataOperacao
     FROM AFV_CARGO
/

-- TBT_CLASSE_RISCO -> TBT_MV_CLASSE_RISCO
CREATE OR REPLACE FORCE VIEW "TBT_MV_CLASSE_RISCO" ("CODCLASSERISCO", "DESCRICAO", "PERMITEDIGITACAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT codclasserisco, descricao, permitedigitacao, ctrldataoperacao, ID
     FROM afv_classe_risco
/

-- TBT_CLIENTE -> TBT_MV_CLIENTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_CLIENTE" ("CODPESSOACLIENTE", "CODCLIENTEAFV", "RAZAOSOCIAL", "NOMEFANTASIA", "CNPJ", "CODGRUPOCLIENTE", "CODSITUACAOCLIENTE", "CODCATEGORIACLIENTE", "EMAIL", "EMAILNFE", "TELEFONE1", "TELEFONE2", "CONTATO", "INSCRICAOESTADUAL", "DATACADASTRO", "DATAALTERACAO", "CTRLDATAOPERACAO", "ULTIMOPEDIDO", "CODREDECLIENTE", "VALORHISTORICOVENDA", "VALORHISTORICOVENDA90", "INDFATPARCIAL", "INTFATANTECIPADO", "INDPRECOLIQUIDO", "CODCONDICAOPAGAMENTO", "ID", "CODCLIENTEENTREGA", "DIASFATANTECIPADO", "USACLASSERISCO", "CREDITOLIBERADO", "INDATIVO", "CODCLASSERISCO", "IDEXTERNO", "PERCENTUALAJUSTEPRECOITEM", "PERMITEAJUSTEPRECO", "COMPRAPRECOLIQUIDO", "CODPAIS", "LIMITECREDITOGRUPO", "LIMITETOTAL", "LIMITEFATURAMENTO", "MARKUP", "PERMITEALTERARCONDICAO", "SUFRAMA", "DATAVALIDADESUFRAMA", "LIMITECREDITO", "CODIGOBANCO", "CODIGOAGENCIA", "DIGITOAGENCIA", "CONTACORRENTE", "DIGITOCONTA", "NOMETITULARCONTA", "NOMEBANCO", "TIPOCHAVEPIX", "CHAVEPIX") AS
  SELECT pc.codpessoacliente, pc.codclienteafv, pc.razaosocial,
          pc.nomefantasia, pc.cnpj, pc.codgrupocliente, pc.codsituacaocliente,
          NULL AS codcategoriacliente, pc.email, NULL AS mailnfe,
          pc.telefone AS telefone1, pc.fax AS telefone2, NULL AS contato,
          pc.incricaoestadual, dataemissao AS datacadastro,
          NULL AS dataalteracao, pc.ctrldataoperacao, NULL AS ultimopedido,
          NULL AS codredecliente, NULL AS valorhistoricovenda,
          NULL AS valorhistoricovenda90, pc.indfatparcial,
          pc.custom3 AS intfatantecipado,
          pc.compraprecoliquido AS indprecoliquido,
          pc.custom2 AS codcondicaopagamento, pc.ID, pc.codclienteentrega,
          pc.diasfatantecipado, pc.usaclasserisco, pc.creditoliberado,
          pc.indativo, cr.codclasserisco, pc.idexterno,
          TO_CHAR
             (CAST (percentualajusteprecoitem AS INTEGER)
             ) AS percentualajusteprecoitem,
          TO_CHAR (CAST (permiteajustepreco AS INTEGER))
                                                        AS permiteajustepreco,
          TO_CHAR (CAST (compraprecoliquido AS INTEGER))
                                                        AS compraprecoliquido,
          codpais, limitecreditogrupo, limitetotal, limitefaturamento, markup,
          permitealterarcondicao, pc.suframa, pc.datavalidadesuframa, pc.LimiteCredito,
          CodigoBanco, CodigoAgencia, DigitoAgencia, ContaCorrente, DigitoConta, NomeTitularConta, NomeBanco, TipoChavePix, ChavePix
     FROM afv_pessoa_cliente pc INNER JOIN afv_classe_risco cr
          ON cr.codclasserisco = pc.codclasserisco
/

-- TBT_CONDICAO_PAGAMENTO -> TBT_MV_CONDICAO_PAGAMENTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_CONDICAO_PAGAMENTO" ("CODCONDICAOPAGAMENTO", "DESCRICAO", "PRAZOMEDIO", "QTDPARCELA", "VALORMINIMOPARCELA", "DESCONTOMAXIMO", "INDATIVO", "ID", "CTRLDATAOPERACAO", "ACRESCIMO", "CODEXTERNO") AS
  SELECT
	TAB.CodCondicaoPagamento AS CodCondicaoPagamento
	, TAB.Descricao AS Descricao
	, TAB.PrazoMedio AS PrazoMedio
	, TAB.QtdParcela AS QtdParcela
	, TAB.ValorMinimoParcela AS ValorMinimoParcela
	, TAB.PercentualDesconto AS DescontoMaximo
	, TAB.IndAtivo AS IndAtivo
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, NULL AS Acrescimo
	, TAB.CodExterno AS CodExterno

FROM AFV_CONDICAO_PAGAMENTO TAB
/

-- TBT_CONFIGURACAO_NIVEL_IDIOMA -> TBT_MV_CONFIGURACAO_NIVEL_IDIOMA
CREATE OR REPLACE FORCE VIEW "TBT_MV_CONFIGURACAO_NIVEL_IDIOMA" ("CODNIVEL", "CODIDIOMA", "CODMARCA", "TITULO", "OBSERVACAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT
  CASE
    WHEN nivel = '1' THEN '9'
    WHEN nivel = '2' THEN '8'
  ELSE nivel END AS nivel
  , codidioma, codmarca, titulo, observacao, ctrldataoperacao,
          ID
     FROM afv_configuracao_nivel_idioma
/

-- TBT_CONTATO -> TBT_MV_CONTATO
CREATE OR REPLACE FORCE VIEW "TBT_MV_CONTATO" ("CODPESSOACLIENTE", "SEQCONTATO", "NOME", "DATANASCIMENTO", "EMAIL", "TELEFONE", "CARGO", "CTRLDATAOPERACAO", "ID", "COPIAPEDIDO", "COPIABOLETO", "INDEXCLUIDO", "ALERTAPAGAMENTO", "ALERTAVENCIMENTO", "RECEBEMARKETING") AS
  SELECT codpessoacliente, seqcontato, nome, datanascimento, email, telefone,
          cargo, ctrldataoperacao, ID, copiapedido,
          NVL (copiaboleto, 0) AS copiaboleto,
          NVL (indexcluido, 0) indexcluido, alertapagamento, alertavencimento,
          recebemarketing
     FROM afv_contato
/

-- TBT_CRITICA_CARRINHO -> TBT_MV_CRITICA_CARRINHO
CREATE OR REPLACE FORCE VIEW "TBT_MV_CRITICA_CARRINHO" ("CODCARRINHO", "SEQCRITICA", "CRITICA", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT codcarrinho,TO_CHAR (CAST (seqcritica AS INTEGER)) AS  seqcritica, critica, ctrloperacao, ctrldataoperacao,
          ID
     FROM afv_critica_carrinho
/

-- TBT_DERIVACAO -> TBT_MV_DERIVACAO
CREATE OR REPLACE FORCE VIEW "TBT_MV_DERIVACAO" ("CODDERIVACAO", "CODGRADE", "DESCRICAO", "CODSUBGRADE", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodDerivacao AS CodDerivacao
	, TAB.CodGrade AS CodGrade
	, TAB.Descricao AS Descricao
	, NULL AS CodSubGrade
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_DERIVACAO TAB
/

-- TBT_DERIVACAO_GRADE -> TBT_MV_DERIVACAO_GRADE
CREATE OR REPLACE FORCE VIEW "TBT_MV_DERIVACAO_GRADE" ("CODDERIVACAO", "CODGRADE", "ORDEM", "QTD", "INDATIVO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodDerivacao AS CodDerivacao
	, TAB.CodGrade AS CodGrade
--	, TAB.Ordem AS Ordem
	,  NVL (ordem, 1)	AS Ordem
	, TAB.Qtd AS Qtd
	, CASE
             WHEN custom1 = 'S'
                THEN 1
             ELSE 0
          END AS indativo
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_DERIVACAO_GRADE TAB
/

-- TBT_DERIVACAO_PAIS -> TBT_MV_DERIVACAO_PAIS
CREATE OR REPLACE FORCE VIEW "TBT_MV_DERIVACAO_PAIS" ("CODDERIVACAO", "CODPAIS", "DESCRICAODERIVACAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT RTRIM (codderivacao), RTRIM (codpais), descricaoderivacao,
          ctrldataoperacao, ID
     FROM afv_derivacao_pais
/

-- TBT_DESCONTO -> TBT_MV_DESCONTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_DESCONTO" ("CODDESCONTO", "CODTIPOPEDIDO", "CODPESSOACLIENTE", "CODGRUPOCLIENTE", "CODATRIBUTO", "TIPOATRIBUTO", "PERCENTUALDESCONTO", "IDEXTERNO", "INDATIVO", "ACUMULADOR", "INCIDENCIA", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodDesconto AS CodDesconto
	, TAB.CodTipoPedido AS CodTipoPedido
	, TAB.CodPessoaCliente AS CodPessoaCliente
	, TAB.CodGrupoCliente AS CodGrupoCliente
	, TAB.CodAtributo AS CodAtributo
	, TAB.TipoAtributo AS TipoAtributo
	, TAB.PercentualDesconto AS PercentualDesconto
	, TAB.IDExterno AS IDExterno
	, TAB.IndAtivo AS IndAtivo
	, TAB.Acumulador AS Acumulador
	, TAB.Incidencia AS Incidencia
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_DESCONTO TAB
/

-- TBT_ENDERECO_CLIENTE -> TBT_MV_ENDERECO_CLIENTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_ENDERECO_CLIENTE" ("CODPESSOACLIENTE", "SEQENDERECO", "UF", "CIDADE", "ENDERECO", "NUMERO", "COMPLEMENTO", "BAIRRO", "TELEFONE", "FAX", "CEP", "INDCOMERCIAL", "INDRESIDENCIAL", "INDCOBRANCA", "INDENTREGA", "INDCONTATO", "INDPRINCIPAL", "LATITUDE", "LONGITUDE", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodPessoaCliente AS CodPessoaCliente
	, TAB.SeqEndereco AS SeqEndereco
	, TAB.UF AS UF
	, TAB.Cidade AS Cidade
	, TAB.Endereco AS Endereco
	, TAB.Numero AS Numero
	, TAB.Complemento AS Complemento
	, TAB.Bairro AS Bairro
	, TAB.Telefone AS Telefone
	, TAB.Fax AS Fax
	, TAB.CEP AS CEP
	, TAB.IndComercial AS IndComercial
	, TAB.IndResidencial AS IndResidencial
	, TAB.IndCobranca AS IndCobranca
	, TAB.IndEntrega AS IndEntrega
	, TAB.IndContato AS IndContato
	, TAB.IndPrincipal AS IndPrincipal
	, NULL AS Latitude
	, NULL AS Longitude
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_ENDERECO_CLIENTE TAB
/

-- TBT_FABRICA -> TBT_MV_FABRICA
CREATE OR REPLACE FORCE VIEW "TBT_MV_FABRICA" ("CODFABRICA", "DESCRICAO", "CUSTOM1", "CUSTOM2", "CUSTOM3", "CUSTOM4", "CUSTOM5", "SIGLA", "CTRLDATAOPERACAO", "ID", "IDEXTERNO", "CODCONDICAOESPECIAL") AS
  SELECT codfabrica, descricao, custom1, custom2, custom3, custom4, custom5, custom4 as sigla,
          ctrldataoperacao, ID, idexterno, custom1 AS codcondicaoespecial
     FROM AFV_FABRICA
/

-- TBT_FABRICA_SEMANAS -> TBT_MV_FABRICA_SEMANAS
CREATE OR REPLACE FORCE VIEW "TBT_MV_FABRICA_SEMANAS" ("CODFABRICA", "CODSEMANA", "DATAINICIAL", "DATAFINAL", "DATAEXIBICAO", "QUANTIDADETOTAL", "QUANTIDADEDISPONIVEL", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID", "IDEXTERNO") AS
  SELECT codfabrica, codsemana, datainicial, datafinal, dataexibicao,
          quantidadetotal, quantidadedisponivel, ctrloperacao,
          ctrldataoperacao, ID, idexterno
     FROM afv_fabrica_semanas
/

-- TBT_FOTO_PRODUTO -> TBT_MV_FOTO_PRODUTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_FOTO_PRODUTO" ("CODMARCA", "CODPRODUTO", "CODPRODUTOFOTO", "CTRLOPERACAO", "CTRLDATAOPERACAO", "IDEXTERNO", "ID", "IMAGEM") AS
  SELECT codmarca, codprodutofoto, codprodutofoto, ctrloperacao,
          ctrldataoperacao, idexterno, ID, imagem
     FROM afv_foto_produto fp
    WHERE EXISTS (SELECT 1
                    FROM ids_fotos_ativas
                   WHERE fp.ID = ids_fotos_ativas.ID)
/

-- TBT_FOTO_PRODUTO_EXTRA -> TBT_MV_FOTO_PRODUTO_EXTRA
CREATE OR REPLACE FORCE VIEW "TBT_MV_FOTO_PRODUTO_EXTRA" ("CODPRODUTOFOTO", "CODPRODUTO", "CTRLDATAOPERACAO", "ID", "IMAGEM") AS
  SELECT
    CodProdutoFoto,
    SUBSTR(CodProduto, 1,  INSTR(CodProduto, '_')-1 ) AS CodProduto,
    CtrlDataOperacao,
    90000000 + ID as ID,
    imagem
FROM (
    SELECT
        codprodutofoto,
        REPLACE (codprodutofoto, 'EX_') AS codproduto,
        ctrldataoperacao,
        ID,
        imagem
    FROM afv_foto_produto
    ) T
WHERE codprodutofoto LIKE 'EX%'
AND EXISTS (
    SELECT *
    FROM TBT_PRODUTO p
    WHERE p.codproduto = SUBSTR(T.CodProduto, 1,  INSTR(T.CodProduto, '_')-1 )
    and p.VendaBloqueada = 0
    )
/

-- TBT_GERENTE_VENDEDOR -> TBT_MV_GERENTE_VENDEDOR
CREATE OR REPLACE FORCE VIEW "TBT_MV_GERENTE_VENDEDOR" ("CODPESSOAGERENTE", "CODPESSOAREPRESENTANTE", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID", "IDEXTERNO") AS
  SELECT
	TAB.CodPessoaGerente AS CodPessoaGerente
	, TAB.CodPessoaRepresentante AS CodPessoaRepresentante
	, TAB.CtrlOperacao AS CtrlOperacao
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID
	, TAB.IDExterno AS IDExterno

FROM AFV_GERENTE_VENDEDOR TAB
/

-- TBT_GRADE -> TBT_MV_GRADE
CREATE OR REPLACE FORCE VIEW "TBT_MV_GRADE" ("CODGRADE", "DESCRICAO", "TAMANHOCAIXA", "INDATIVO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodGrade AS CodGrade
	, TAB.Descricao AS Descricao
	, TAB.TamanhoCaixa AS TamanhoCaixa
	, 1 AS IndAtivo
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_GRADE TAB
/

-- TBT_GRADE_ITEM_PEDIDO -> TBT_MV_GRADE_ITEM_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_GRADE_ITEM_PEDIDO" ("CODPEDIDO", "CODITEMPEDIDO", "CODGRADEITEMPEDIDO", "CODDERIVACAO", "QTD", "QTDFATURADA", "ID", "CTRLDATAOPERACAO", "EXCLUIDO", "QTDENTREGUE", "QTDCANCELADO", "QTDAENTREGAR", "QTDEMBALADA", "QTDDEVOLVIDO") AS
  SELECT
	TAB.CodPedido AS CodPedido
	, TAB.SeqItemPedido AS CodItemPedido
	, TAB.SeqGradeItemPedido AS CodGradeItemPedido
	, TAB.CodDerivacao AS CodDerivacao
	, TAB.Qtd AS Qtd
	, NULL AS QtdFaturada
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, NULL AS Excluido
	, NULL AS QtdEntregue
	, NULL AS QtdCancelado
	, NULL AS QtdAEntregar
	, NULL AS QtdEmbalada
	, NULL AS QtdDevolvido
	--, NULL AS DataAtualizacaoMV

FROM AFV_GRADE_ITEM_PEDIDO TAB
/

-- TBT_GRADE_MODELO -> TBT_MV_GRADE_MODELO
CREATE OR REPLACE FORCE VIEW "TBT_MV_GRADE_MODELO" ("CODGRADE", "CODMODELO", "CODPROPORCIONALIDADE", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodGrade AS CodGrade
	, TAB.CodModelo AS CodModelo
	, NULL AS CodProporcionalidade
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_GRADE_MODELO TAB
/

-- TBT_GRUPO_CLIENTE -> TBT_MV_GRUPO_CLIENTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_GRUPO_CLIENTE" ("CODGRUPOCLIENTE", "DESCRICAO", "DESCONTO", "IDEXTERNO", "DESCRICAOGRUPO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodGrupoCliente AS CodGrupoCliente
	, TAB.Descricao AS Descricao
	, TAB.Desconto AS Desconto
	, TAB.IDExterno AS IDExterno
	, NULL AS DescricaoGrupo
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_GRUPO_CLIENTE TAB
/

-- TBT_GRUPO_LINHA_TIPO_PEDIDO -> TBT_MV_GRUPO_LINHA_TIPO_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_GRUPO_LINHA_TIPO_PEDIDO" ("CODTIPOPEDIDO", "CODAGRUPAMENTOLINHA", "QUANTIDADEMIN", "QUANTIDADEMAX", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID", "VALORMINIMO") AS
  SELECT codtipopedido, codagrupamentolinha, quantidademin, quantidademax,
          ctrloperacao, ctrldataoperacao, ID, valorminimo
     FROM afv_grupo_linha_tipo_pedido
/

-- TBT_HISTORICO_VENDA -> TBT_MV_HISTORICO_VENDA
CREATE OR REPLACE FORCE VIEW "TBT_MV_HISTORICO_VENDA" ("FILIAL", "NUMEROVENDA", "DATAVENDA", "CODCLIENTE", "CODREPRESENTANTE", "TOTALVENDA", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.Filial AS Filial
	, TAB.NumeroVenda AS NumeroVenda
	, TAB.DataVenda AS DataVenda
	, TAB.CodCliente AS CodCliente
	, TAB.CodRepresentante AS CodRepresentante
	, TAB.TotalVenda AS TotalVenda
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM TBT_HISTORICO_VENDA TAB
/

-- TBT_HISTORICO_VENDA_COLECAO -> TBT_MV_HISTORICO_VENDA_COLECAO
CREATE OR REPLACE FORCE VIEW "TBT_MV_HISTORICO_VENDA_COLECAO" ("FILIAL", "NUMEROVENDA", "CODCOLECAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.Filial AS Filial
	, TAB.NumeroVenda AS NumeroVenda
	, TAB.CodColecao AS CodColecao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM TBT_HISTORICO_VENDA_COLECAO TAB
/

-- TBT_ITEM_PEDIDO -> TBT_MV_ITEM_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_ITEM_PEDIDO" ("CODPEDIDO", "CODITEMPEDIDO", "CODPRODUTO", "CODGRADE", "CODCOLECAO", "CODLANCAMENTO", "QTDCAIXA", "QTDTOTAL", "VALORUNITARIO", "VALORUNITARIOLIQUIDO", "CODFILIAL", "PERCENTUALDESCONTO", "ID", "CTRLDATAOPERACAO", "PERDS1", "PERDS2", "PERDS3", "PERDS4", "PERDS5", "CODFABRICA", "CODSITUACAOPEDIDO", "PERCCOMISSAOITEM", "NUMERONF", "CODEMPRESA", "SERIENF", "DISTRIBUICAOGRADE", "MARKUP", "MARKUPAPLICADO", "NOMELOJA") AS
  SELECT ip.codpedido,
          TO_CHAR (CAST (ip.seqitempedido AS INTEGER)) AS seqitempedido,
          ip.codproduto, ip.codgrade, ip.codcolecao, ip.codlancamento,
          ip.qtdcaixa, ip.qtdtotal, valorunitario, valorunitarioliquido,
          codfilial, ip.percentualdesconto AS percentualdesconto, ip.ID,
          ip.ctrldataoperacao, ip.percentualdesconto1 AS perds1,
          ip.percentualdesconto2 AS perds2, ip.percentualdesconto3 AS perds3,
          ip.percentualdesconto4 AS perds4, ip.percentualdesconto5 AS perds5,
          ip.custom2 AS codfabrica, ip.codsituacaopedido,
          ip.custom5 AS perccomissaoitem, ip.numero AS numeronf,
          ip.empresa AS codempresa, ip.serie AS serienf, ip.distribuicaograde,
          markup, markupaplicado, ip.Custom6 AS NomeLoja
     FROM afv_item_pedido ip JOIN afv_pedido p ON p.codpedido = ip.codpedido
    WHERE codproduto IS NOT NULL
      AND p.dataemissao > ADD_MONTHS (TRUNC (SYSDATE), -36)
/

-- TBT_ITEM_PRONTA_ENTREGA -> TBT_MV_ITEM_PRONTA_ENTREGA
CREATE OR REPLACE FORCE VIEW "TBT_MV_ITEM_PRONTA_ENTREGA" ("CODITEMPRONTAENTREGA", "CODPRODUTO", "CODGRADE", "CODFABRICA", "IDEXTERNO", "DATADISPONIBILIDADE", "QUANTIDADE", "QTDCAIXA", "CUSTOM1", "ESTABELECIMENTO", "LOCALIZACAO", "ID", "AGRUPADOR", "INDESTOQUEAVULSO", "CTRLDATAOPERACAO", "INDESTOQUEFUTURO") AS
  SELECT
  coditemprontaentrega,
  codproduto,
  codgrade,
  codfabrica,
  idexterno,
  datadisponibilidade,
  quantidade,
  qtdcaixa,
  custom1,
  estabelecimento,
  localizacao,
  ID,
  agrupador,
  IndEstoqueAvulso,
  CtrlDataOperacao,
  IndEstoqueFuturo
  FROM TBT_ITEM_PRONTA_ENTREGA
/

-- TBT_ITEM_TABELA_PRECO -> TBT_MV_ITEM_TABELA_PRECO
CREATE OR REPLACE FORCE VIEW "TBT_MV_ITEM_TABELA_PRECO" ("CODTABELAPRECO", "CODPRODUTO", "PRECO", "PERCENTUALCOMISSAO", "MARKUP", "PRECOSUGESTAO", "CTRLDATAOPERACAO", "ID", "PRECOORIGINAL", "PRECOPVL", "DATAPRECOFIM", "HABILITAVENDA", "HABILITAVENDAPE", "DATAENTREGAINICIAL", "DATAENTREGAFINAL", "DESCONTO", "INDPROMOCIONAL") AS
  SELECT
	TAB.CodTabelaPreco AS CodTabelaPreco
	, TAB.CodProduto AS CodProduto
    , TAB.Preco AS Preco
	, NULL AS PercentualComissao
	, NULL AS Markup
	, NULL AS PrecoSugestao
    ,CASE WHEN CodTabelaPreco = '18273' AND CodProduto LIKE '131221%' THEN SYSDATE  ELSE  TAB.CtrlDataOperacao  END AS CtrlDataOperacao
	--, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID
    , TAB.PrecoOriginal
    , TAB.PrecoPVL
    , CASE WHEN CodTabelaPreco = '18273' AND CodProduto LIKE '131221%' THEN SYSDATE - 2  ELSE  TAB.DataPrecoFim  END AS DataPrecoFim
    --,TAB.DataPrecoFim
   -- , TAB.HabilitaVenda
     , CASE WHEN CodTabelaPreco = '18273' AND CodProduto LIKE '131221%' THEN '1'  ELSE  TAB.HabilitaVenda  END AS HabilitaVenda
    --, TAB.HabilitaVendaPE
     , CASE WHEN CodTabelaPreco = '18273' AND CodProduto LIKE '131221%' THEN '1'  ELSE  TAB.HabilitaVendaPE  END AS HabilitaVendaPE
    , TAB.DataEntregaInicial
    , TAB.DataEntregaFinal
    , TAB.Desconto
    , TAB.IndPromocional
FROM TBT_ITEM_TABELA_PRECO TAB
/

-- TBT_LINHA -> TBT_MV_LINHA
CREATE OR REPLACE FORCE VIEW "TBT_MV_LINHA" ("CODMARCA", "CODLINHA", "DESCRICAO", "DATALIMITE", "ID", "CTRLDATAOPERACAO", "CODFABRICA", "CODAGRUPAMENTOLINHA") AS
  SELECT   codmarca, codlinha, Descricao,
            datalimite, ID,
            ctrldataoperacao, codfabrica,
            codagrupamentolinha
       FROM TBT_LINHA
/

-- TBT_LINHA_TIPO_PEDIDO -> TBT_MV_LINHA_TIPO_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_LINHA_TIPO_PEDIDO" ("CODTIPOPEDIDO", "CODMARCA", "CODLINHA", "DATAMINIMA", "DATAMAXIMA", "ID", "CTRLDATAOPERACAO") AS
  SELECT codtipopedido, codmarca, codlinha, dataminima, datamaxima, ID,
          ctrldataoperacao
     FROM afv_linha_tipo_pedido
/

-- TBT_MARCA -> TBT_MV_MARCA
CREATE OR REPLACE FORCE VIEW "TBT_MV_MARCA" ("CODMARCA", "DESCRICAO", "CORPRIMARIA", "CORDESTAQUE", "CORBUTTONNIVEIS", "CORFONTBUTTONNIVEIS", "CODTABELAPRECO", "CTRLDATAOPERACAO", "ID") AS
  SELECT
	TAB.CodMarca AS CodMarca
	, TAB.Descricao AS Descricao
	, NULL AS CorPrimaria
	, NULL AS CorDestaque
	, NULL AS CorButtonNiveis
	, NULL AS CorFontButtonNiveis
	, NULL AS CodTabelaPreco
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID

FROM AFV_MARCA TAB
/

-- TBT_MARCA_CLIENTE -> TBT_MV_MARCA_CLIENTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_MARCA_CLIENTE" ("CODMARCA", "CODPESSOACLIENTE", "CODPESSOAREPRESENTANTE", "CODPESSOAVENDEDOR", "CODPESSOAVENDEDORSEG", "CODTABELAPRECO", "CODCONDICAOPAGAMENTO", "CODFORMAPAGAMENTO", "CODLISTAPRECO", "CODTRANSPORTADORA", "CODREDESPACHO", "INDBLOQUEIOPEDIDO", "TNSPEDIDO", "ACEPAR", "CUSTOM1", "CUSTOM2", "CUSTOM3", "CTRLDATAOPERACAO", "ID") AS
  SELECT
  '1' AS codmarca,
  rc.codpessoacliente,
  rp.codpessoarepresentante,
  rp.codpessoapreposto AS codpessoavendedor,
  rp.codpessoapreposto AS codpessoavendedorseg,
  NULL AS codtabelapreco,
  NULL AS codcondicaopagamento,
  NULL AS codformapagamento,
  NULL AS codlistapreco,
  NULL AS codtransportadora,
  NULL AS codredespacho,
  0 AS indbloqueiopedido,
  NULL AS tnspedido,
  NULL AS acepar,
  NULL AS custom1,
  NULL AS custom2,
  NULL AS custom3,
  rc.ctrldataoperacao,
  rc.ID
  FROM AFV_REPRESENTANTE_CLIENTE rc INNER JOIN AFV_REPRESENTANTE_PREPOSTO rp
  ON rc.codpessoarepresentante = rp.codpessoapreposto
  WHERE EXISTS (
        SELECT *
        FROM AFV_PESSOA_CLIENTE C
       WHERE C.CodPessoaCliente = rc.codpessoacliente
       and C.INDATIVO = RC.INDATIVO
       )
/

-- TBT_MARKETING -> TBT_MV_MARKETING
CREATE OR REPLACE FORCE VIEW "TBT_MV_MARKETING" ("CODMARKETING", "CODTIPOMARKETING", "CODMARCA", "TITULO", "DESCRICAO", "TIPOARQUIVO", "NOMEARQUIVO", "CODCOLECAO", "INDATIVO", "INDDESTAQUE", "PUBLICACAO", "IMAGEMARQUIVO", "CTRLDATAOPERACAO", "ID") AS
  SELECT
	TAB.CodMarketing AS CodMarketing
	, TAB.CodTipoMarketing AS CodTipoMarketing
	, TAB.CodMarca AS CodMarca
	, TAB.Titulo AS Titulo
	, TAB.Descricao AS Descricao
	, TAB.TipoArquivo AS TipoArquivo
	, NULL AS NomeArquivo
	, NULL AS CodColecao
	, 1 AS IndAtivo
	, 0 AS IndDestaque
	, TAB.Publicacao AS Publicacao
	, TAB.ImagemArquivo AS ImagemArquivo
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID

FROM AFV_MARKETING TAB
/

-- TBT_MARKETING_MODELO -> TBT_MV_MARKETING_MODELO
CREATE OR REPLACE FORCE VIEW "TBT_MV_MARKETING_MODELO" ("CODMARKETING", "CODMODELO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodMarketing AS CodMarketing
	, TAB.CodModelo AS CodModelo
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM TBT_MARKETING_MODELO TAB

/

-- TBT_MARKUP_ATRIBUTO -> TBT_MV_MARKUP_ATRIBUTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_MARKUP_ATRIBUTO" ("CODPESSOACLIENTE", "CODGRUPOCLIENTE", "CODATRIBUTO", "TIPOATRIBUTO", "MARKUP", "INDATIVO", "ID", "CTRLDATAOPERACAO") AS
  SELECT CODPESSOACLIENTE,
           CODGRUPOCLIENTE,
           CODATRIBUTO,
           TIPOATRIBUTO,
           MARKUP,
           INDATIVO,
           ID,
           CTRLDATAOPERACAO
     FROM AFV_MARKUP_ATRIBUTO
/

-- TBT_MODELO -> TBT_MV_MODELO
CREATE OR REPLACE FORCE VIEW "TBT_MV_MODELO" ("CODMODELO", "CODMARCA", "DESCRICAO", "CODPRODUTOFOTO", "RANKING", "INDMIDIA", "CODFILIAL", "DATAVIGENCIAINICIAL", "DATAVIGENCIAFINAL", "DATAENTREGAINICIAL", "DATAENTREGAFINAL", "EMPRESA", "CODIGOBARRA", "CODGRADE", "ID", "CTRLDATAOPERACAO", "TAMANHOSPOSSIVEIS", "CODLINHA") AS
  SELECT
	TAB.CodModelo AS CodModelo
	, TAB.CodMarca AS CodMarca
	, TAB.Descricao AS Descricao
	, TAB.CodProdutoFoto AS CodProdutoFoto
	, TAB.Ranking AS Ranking
	, NULL AS IndMidia
	, NULL AS CodFilial
	, NULL AS DataVigenciaInicial
	, NULL AS DataVigenciaFinal
	, NULL AS DataEntregaInicial
	, NULL AS DataEntregaFinal
	, NULL AS Empresa
	, TAB.CodigoBarra AS CodigoBarra
	, TAB.CodGrade AS CodGrade
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
    , TAB.TamanhosPossiveis
    , TAB.CodLinha

FROM TBT_MODELO TAB
/

-- TBT_MODELO_CARACTERISTICA -> TBT_MV_MODELO_CARACTERISTICA
CREATE OR REPLACE FORCE VIEW "TBT_MV_MODELO_CARACTERISTICA" ("CODMARCA", "CODLINHA", "CODMODELO", "CODCARACTERISTICA", "ID", "CTRLDATAOPERACAO") AS
  SELECT codmarca, codlinha, codmodelo, codcaracteristica, ID,
          ctrldataoperacao
     FROM afv_modelo_caracteristica
/

-- TBT_MUNICIPIO -> TBT_MV_MUNICIPIO
CREATE OR REPLACE FORCE VIEW "TBT_MV_MUNICIPIO" ("CODMUNICIPIO", "NOMEMUNICIPIO", "UF", "INDCAPITAL", "POPULACAO", "CLASSIFICACAO", "IPC", "IDEXTERNO", "CTRLDATAOPERACAO", "ID", "MINIMOFOBCLIENTENOVO", "MINIMOFOB", "MINIMOCIF", "PARCELAMINIMA") AS
  SELECT
	TAB.CodMunicipio AS CodMunicipio
	, TAB.NomeMunicipio AS NomeMunicipio
	, TAB.Uf AS Uf
	, TAB.IndCapital AS IndCapital
	, TAB.Populacao AS Populacao
	, TAB.Classificacao AS Classificacao
	, TAB.IPC AS IPC
	, TAB.IDExterno AS IDExterno
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID
	, NULL AS MinimoFobClienteNovo
	, NULL AS MinimoFob
	, NULL AS MinimoCIF
	, NULL AS ParcelaMinima

FROM AFV_MUNICIPIO TAB
/

-- TBT_NIVEL -> TBT_MV_NIVEL
CREATE OR REPLACE FORCE VIEW "TBT_MV_NIVEL" ("CODNIVEL", "ORDEM", "TITULO", "DESCRICAO", "FILTROCATALOGO", "QUEBRAPEDIDO", "VALIDAMULTIPLOS", "EXIBIRNODETALHE", "PERMITESELECAOMULTIPLA", "SEGMENTACLIENTE", "DEFINEPRECO", "DEFINEDESCONTO", "INDTECNOLOGIA", "INDKIT", "CTRLDATAOPERACAO", "ID", "FILTROCATALOGOSORTIDO", "ORDEMPE") AS
  select
	1 AS CodNivel
	,1 AS Ordem
	,'Gênero' AS Titulo
	,'Gênero' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,1 AS ID
    ,1 AS FiltroCatalogoSortido
    ,6 AS OrdemPE
    FROM dual
UNION

select
    2 AS CodNivel
	,2 AS Ordem
	,'Público' AS Titulo
	,'Público' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,2 AS ID
    ,1 AS FiltroCatalogoSortido
    ,5 AS OrdemPE
	FROM dual
UNION

select
    3 AS CodNivel
	,3 AS Ordem
	,'Grupo Segmento' AS Titulo
	,'Grupo Segmento' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,3 AS ID
    ,0 AS FiltroCatalogoSortido
    ,0 AS OrdemPE
    FROM dual
UNION

select
    4 AS CodNivel
	,4 AS Ordem
	,'Segmento' AS Titulo
	,'Segmento' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,4 AS ID
    ,1 AS FiltroCatalogoSortido
    ,1 AS OrdemPE
    FROM dual
UNION

select
    5 AS CodNivel
	,5 AS Ordem
	,'Estilo' AS Titulo
	,'Estilo' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,5 AS ID
    ,1 AS FiltroCatalogoSortido
    ,4 AS OrdemPE
    FROM dual
UNION
select
     6 AS CodNivel
	,6 AS Ordem
	, 'Linha' AS Titulo
	, 'Linha' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,6 AS ID
    ,1 AS FiltroCatalogoSortido
    ,3 AS OrdemPE
    FROM dual

    UNION
select
     7 AS CodNivel
	,7 AS Ordem
	, 'Fábrica' AS Titulo
	, 'Fábrica' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,7 AS ID
    ,1 AS FiltroCatalogoSortido
    ,2 AS OrdemPE
    FROM dual

       UNION
select
     8 AS CodNivel
	,8 AS Ordem
	, 'Coleção' AS Titulo
	, 'Coleção' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,8 AS ID
    ,0 AS FiltroCatalogoSortido
    ,0 AS OrdemPE
    FROM dual

    UNION
select
     9 AS CodNivel
	,9 AS Ordem
	, 'Tipo Catálogo' AS Titulo
	, 'Tipo Catálogo' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,9 AS ID
    ,0 AS FiltroCatalogoSortido
    ,0 AS OrdemPE
    FROM dual


        UNION
select
     10 AS CodNivel
	,10 AS Ordem
	, 'Cabedal' AS Titulo
	, 'Cabedal' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,10 AS ID
    ,1 AS FiltroCatalogoSortido
    ,10 AS OrdemPE
    FROM dual

    UNION
select
     11 AS CodNivel
	,11 AS Ordem
	, 'Forro' AS Titulo
	, 'Forro' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,11 AS ID
    ,1 AS FiltroCatalogoSortido
    ,11 AS OrdemPE
    FROM dual

    UNION
select
     12 AS CodNivel
	,12 AS Ordem
	, 'Solado' AS Titulo
	, 'Solado' AS Descricao
	,1 AS FiltroCatalogo
	,0 AS QuebraPedido
	,0 AS ValidaMultiplos
	,1 AS ExibirNoDetalhe
	,1 AS PermiteSelecaoMultipla
	,0 AS SegmentaCliente
	,0 AS DefinePreco
	,0 AS DefineDesconto
	,0 AS IndTecnologia
	,0 AS IndKit
    ,SYSDATE AS CTRLDATAOPERACAO
    ,12 AS ID
    ,1 AS FiltroCatalogoSortido
    ,12 AS OrdemPE
    FROM dual
/

-- TBT_NIVEL_ATRIBUTO -> TBT_MV_NIVEL_ATRIBUTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_NIVEL_ATRIBUTO" ("CODNIVEL", "CODATRIBUTO", "DESCRICAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT DISTINCT
'1' AS CodNivel,
p.CodGenero AS CodAtributo,
P.Descricao,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM AFV_GENERO P

UNION

SELECT DISTINCT
'2' AS CodNivel,
P.CodPublico AS CodAtributo,
P.Descricao,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM AFV_PUBLICO P

UNION

SELECT DISTINCT
'3' AS CodNivel,
p.CodNivel3 AS CodAtributo,
N.Descricao,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P
INNER JOIN TBT_NIVEL3 N ON N.CodNivel3 = P.CodNivel3

UNION

SELECT DISTINCT
'4' AS CodNivel,
p.CodNivel4 AS CodAtributo,
N.Descricao,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P
INNER JOIN TBT_NIVEL4 N ON N.CodNivel4 = P.CodNivel4

UNION

SELECT DISTINCT
'5' AS CodNivel,
p.CodNivel5 AS CodAtributo,
N.Descricao,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P
INNER JOIN TBT_NIVEL5 N ON N.CodNivel5 = P.CodNivel5

UNION

SELECT DISTINCT
'6' AS CodNivel,
p.CodNivel6 AS CodAtributo,
N.Descricao,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P
INNER JOIN TBT_NIVEL6 N ON N.CodNivel6 = P.CodNivel6

UNION

SELECT DISTINCT
'7' AS CodNivel,
F.CodFabrica AS CodAtributo,
F.Descricao,
F.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
F.ID AS ID
FROM TBT_MV_FABRICA F
where exists (
 select 1 from TBT_MV_LINHA l where F.CodFabrica = l.CodFabrica
)

UNION

    SELECT DISTINCT
    '8' AS CodNivel,
     F.CodNivel2 AS CodAtributo,
    F.Descricao,
    F.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
    F.ID AS ID
    FROM TBT_NIVEL2  F

UNION


SELECT DISTINCT
'9' AS CodNivel,
 F.CodNivel1 AS CodAtributo,
F.Descricao,
F.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
F.ID AS ID
FROM TBT_NIVEL1  F
 WHERE EXISTS(
       SELECT *
       FROM TBT_MV_PRODUTO_NIVEL1 P
       WHERE P.CodNivel1 = F.CodNivel1
  )

UNION


SELECT DISTINCT
'10' AS CodNivel,
 F.CodCabedal AS CodAtributo,
F.Descricao,
F.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
F.ID AS ID
FROM AFV_CABEDAL  F

UNION


SELECT DISTINCT
'11' AS CodNivel,
 F.CodForro AS CodAtributo,
F.Descricao,
F.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
F.ID AS ID
FROM AFV_FORRO F

UNION


SELECT DISTINCT
'12' AS CodNivel,
 F.CodSolado AS CodAtributo,
F.Descricao,
F.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
F.ID AS ID
FROM AFV_SOLADO F
/

-- TBT_NIVEL_IDIOMA -> TBT_MV_NIVEL_IDIOMA
CREATE OR REPLACE FORCE VIEW "TBT_MV_NIVEL_IDIOMA" ("CODIDIOMA", "CODNIVEL", "NIVEL", "DESCRICAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT
   CodIdioma,
    CodNivel,
    CASE
        WHEN Nivel = 'X' THEN '1'
        WHEN Nivel = '1' THEN '9'
        WHEN Nivel = '2' THEN '8'
        ELSE Nivel END AS Nivel,
    Descricao,
    CtrlDataOperacao,
    ID
    FROM AFV_NIVEL_IDIOMA
/

-- TBT_NIVEL_PRODUTO -> TBT_MV_NIVEL_PRODUTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_NIVEL_PRODUTO" ("CODNIVEL", "CODATRIBUTO", "CODPRODUTO", "INDATIVO", "CTRLDATAOPERACAO", "ID") AS
  SELECT
'1' AS CodNivel,
G.CodGenero AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P
INNER JOIN AFV_GENERO G ON G.CodGenero = P.CodGenero

UNION

SELECT
'2' AS CodNivel,
G.CodPublico AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P
INNER JOIN AFV_PUBLICO G ON G.CodPublico = P.CodPublico

UNION

SELECT
'3' AS CodNivel,
P.CodNivel3 AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P

UNION

SELECT
'4' AS CodNivel,
P.CodNivel4 AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P

UNION

SELECT
'5' AS CodNivel,
P.CodNivel5 AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P

UNION

SELECT
'6' AS CodNivel,
P.CodNivel6 AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
P.CTRLDATAOPERACAO AS CTRLDATAOPERACAO,
P.ID AS ID
FROM TBT_PRODUTO P

UNION

SELECT DISTINCT
'7' AS CodNivel,
F.CodFabrica AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
MAX(P.CTRLDATAOPERACAO) AS CTRLDATAOPERACAO,
MAX(P.ID) AS ID
FROM TBT_MV_FABRICA  F
INNER JOIN TBT_MV_LINHA L ON L.CodFabrica = F.CodFabrica
INNER JOIN TBT_PRODUTO P ON P.CodLinha = L.CodLinha
GROUP BY F.CodFabrica, P.CodProduto

UNION

SELECT DISTINCT
'8' AS CodNivel,
N.CodNivel2 AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
MAX(P.CTRLDATAOPERACAO) AS CTRLDATAOPERACAO,
MAX(P.ID) AS ID
FROM TBT_NIVEL2  N
INNER JOIN TBT_PRODUTO P ON P.CodNivel2 = N.CodNivel2
GROUP BY N.CodNivel2, P.CodProduto

UNION

SELECT DISTINCT
'9' AS CodNivel,
N.CodNivel1 AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
MAX(P.CTRLDATAOPERACAO) AS CTRLDATAOPERACAO,
MAX(P.ID) AS ID
FROM TBT_NIVEL1  N
INNER JOIN TBT_PRODUTO P ON P.CodNivel1 = N.CodNivel1
WHERE EXISTS(
   SELECT *
   FROM TBT_MV_PRODUTO_NIVEL1 PN1
   WHERE PN1.CodNivel1 = P.CodNivel1
)
GROUP BY N.CodNivel1, P.CodProduto

UNION

SELECT DISTINCT
'10' AS CodNivel,
N.CodCabedal AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
MAX(P.CTRLDATAOPERACAO) AS CTRLDATAOPERACAO,
MAX(P.ID) AS ID
FROM AFV_CABEDAL  N
INNER JOIN TBT_PRODUTO P ON P.codnivel7 = N.CodCabedal
GROUP BY N.CodCabedal, P.CodProduto

UNION

SELECT DISTINCT
'11' AS CodNivel,
N.CodForro AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
MAX(P.CTRLDATAOPERACAO) AS CTRLDATAOPERACAO,
MAX(P.ID) AS ID
FROM AFV_FORRO  N
INNER JOIN TBT_PRODUTO P ON P.codnivel8 = N.CodForro
GROUP BY N.CodForro, P.CodProduto

UNION

SELECT DISTINCT
'12' AS CodNivel,
N.CodSolado AS CodAtributo,
P.CodProduto,
1 AS IndAtivo,
MAX(P.CTRLDATAOPERACAO) AS CTRLDATAOPERACAO,
MAX(P.ID) AS ID
FROM AFV_SOLADO  N
INNER JOIN TBT_PRODUTO P ON P.codnivel9 = N.CodSolado
GROUP BY N.CodSolado, P.CodProduto
/

-- TBT_NOTA_FISCAL -> TBT_MV_NOTA_FISCAL
CREATE OR REPLACE FORCE VIEW "TBT_MV_NOTA_FISCAL" ("CODEMPRESA", "NUMERONF", "SERIENF", "CODNOTAFISCAL", "CODPESSOACLIENTE", "DATAEMISSAO", "DATAENTREGA", "CODSITUACAONOTAFISCAL", "QTDTOTAL", "VALORTOTAL", "CODFILIAL", "CUSTOM1", "CUSTOM2", "CUSTOM3", "CUSTOM4", "CUSTOM5", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.Empresa AS CodEmpresa
	, TAB.Numero AS NumeroNF
	, TAB.Serie AS SerieNF
	, TAB.CodNotaFiscal AS CodNotaFiscal
	, TAB.CodPessoaCliente AS CodPessoaCliente
	, TAB.DataEmissao AS DataEmissao
	, TAB.DataEntrega AS DataEntrega
	, TAB.CodSituacaoNotaFiscal AS CodSituacaoNotaFiscal
	, TAB.QtdTotal AS QtdTotal
	, TAB.ValorTotal AS ValorTotal
	--, TAB.Filial AS CodFilial
	, CASE
    WHEN TAB.Filial IS NOT NULL
		THEN TAB.Filial
		ELSE '1'
	END	AS CodFilial
	, TAB.Custom1 AS Custom1
	, TAB.Custom2 AS Custom2
	, TAB.Custom3 AS Custom3
	, TAB.Custom4 AS Custom4
	, TAB.Custom5 AS Custom5
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_NOTA_FISCAL TAB
/

-- TBT_NOVIDADE -> TBT_MV_NOVIDADE
CREATE OR REPLACE FORCE VIEW "TBT_MV_NOVIDADE" ("CODNOVIDADE", "DESCRICAO", "DATAINICIOVIGENCIA", "DATAFINALVIGENCIA", "INDMOSTRARCLIENTE", "CODMARCA", "IMAGEM", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodNovidade AS CodNovidade
	, TAB.Descricao AS Descricao
	, TAB.DataInicioVigencia AS DataInicioVigencia
	, TAB.DataFinalVigencia AS DataFinalVigencia
	, TAB.IndMostrarCliente AS IndMostrarCliente
	, TAB.CodMarca AS CodMarca
	, TAB.Imagem AS Imagem
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_NOVIDADE TAB
/

-- TBT_PAIS -> TBT_MV_PAIS
CREATE OR REPLACE FORCE VIEW "TBT_MV_PAIS" ("CODPAIS", "DESCRICAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT CodPais, Descricao, ctrldataoperacao, ID
     FROM AFV_PAIS
/

-- TBT_PARAMETRO -> TBT_MV_PARAMETRO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PARAMETRO" ("CODPARAMETRO", "VALOR", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodParametro AS CodParametro
	, TAB.Valor AS Valor
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PARAMETRO TAB
/

-- TBT_PARAMETRO_TIPO_PEDIDO -> TBT_MV_PARAMETRO_TIPO_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PARAMETRO_TIPO_PEDIDO" ("CODTIPOPEDIDO", "CODPARAMETRO", "DESCRICAO", "VALOR", "MENSAGEM", "ERRO", "IDEXTERNO", "CUSTOM1", "CUSTOM2", "CUSTOM3", "CUSTOM4", "CUSTOM5", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTipoPedido AS CodTipoPedido
	, TAB.CodParametro AS CodParametro
	, TAB.Descricao AS Descricao
	, TAB.Valor AS Valor
	, TAB.Mensagem AS Mensagem
	, TAB.Erro AS Erro
	, TAB.IDExterno AS IDExterno
	, TAB.Custom1 AS Custom1
	, TAB.Custom2 AS Custom2
	, TAB.Custom3 AS Custom3
	, TAB.Custom4 AS Custom4
	, TAB.Custom5 AS Custom5
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PARAMETRO_TIPO_PEDIDO TAB
/

-- TBT_PEDIDO -> TBT_MV_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PEDIDO" ("CODPEDIDO", "CODMARCA", "CODPESSOACLIENTE", "CODPESSOAREPRESENTANTE", "CODPESSOAPREPOSTO", "CODSITUACAOPEDIDO", "CODTIPOPEDIDO", "CODUSUARIO", "CODTABELAPRECO", "CODTABELAPRECOPVL", "CODCONDICAOPAGAMENTO", "DATAEMISSAO", "DATAENTREGA", "QTDTOTAL", "VALORTOTAL", "PERCENTUALCOMISSAOREP", "ID", "CTRLDATAOPERACAO", "INDFATURAMENTOANTECIPADO", "CODINSTALACAO", "NUMERONF", "DIASBONIFICACAO", "ACEITAFATANTECIPADO", "CODSEMANA", "DATACADASTRO", "CODFABRICA", "ORDEMCOMPRA") AS
  SELECT P.codpedido, P.codmarca, P.codpessoacliente, P.codpessoarepresentante,
          P.codpessoapreposto, P.codsituacaopedido, P.codtipopedido, P.codusuario,
          P.codtabelapreco, P.codtabelaprecopvl, P.codcondicaopagamento,
          P.dataemissao, P.dataentrega, P.qtdtotal, P.valortotal,
          P.percentualcomissaorep, P.ID, P.ctrldataoperacao,
          2 AS indfaturamentoantecipado, 1 AS codinstalacao,
          P.numeropedidocliente AS numeronf, P.custom3 AS diasbonificacao,
          P.custom10 AS aceitafatantecipado, P.custom1 AS codsemana, P.datacadastro,
          CASE WHEN P.Custom2 IS NULL THEN C.Custom2 ELSE P.Custom2 END AS codfabrica, P.NumeroPedidoCliente as OrdemCompra
     FROM afv_pedido P
     LEFT JOIN AFV_CARRINHO C ON C.CodCarrinho = P.CodPedido
    WHERE P.dataemissao > ADD_MONTHS (TRUNC (SYSDATE), -36)
/

-- TBT_PESSOA -> TBT_MV_PESSOA
CREATE OR REPLACE FORCE VIEW "TBT_MV_PESSOA" ("CODPESSOA", "NOME", "CODTIPOPESSOA", "CNPJ", "PERCENTUALDESCONTO", "PERCENTUALCOMISSAOBASE", "INDATIVO", "COMISSAO", "EMAIL", "CODPESSOAERP", "CODPESSOAAFV", "CUSTOM1", "CUSTOM2", "CODTABELAPRECO", "CODPESSOATRANSPORTADORA", "CODPESSOAREDESPACHO", "TELEFONE1", "CTRLDATAOPERACAO", "ID") AS
  SELECT
	TAB.CodPessoa AS CodPessoa
	, TAB.Nome AS Nome
	, TAB.CodTipoPessoa AS CodTipoPessoa
	, NULL AS CNPJ
	, NULL AS PercentualDesconto
	, NULL AS PercentualComissaoBase
	--, TAB.IndAtivo AS IndAtivo
    , CASE WHEN TAB.IndAtivo IS NOT NULL
		THEN TAB.IndAtivo
		ELSE 1
	END	AS IndAtivo
	, NULL AS Comissao
	, TAB.Email AS Email
	, NULL AS CodPessoaERP
	, TAB.CodPessoaAFV AS CodPessoaAFV
	, TAB.Custom1 AS Custom1
	, TAB.Custom2 AS Custom2
	, NULL AS CodTabelaPreco
	, NULL AS CodPessoaTransportadora
	, NULL AS CodPessoaRedespacho
	, NULL AS Telefone1
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID

FROM AFV_PESSOA TAB
/

-- TBT_PESSOA_CD -> TBT_MV_PESSOA_CD
CREATE OR REPLACE FORCE VIEW "TBT_MV_PESSOA_CD" ("CODPESSOA", "CODFABRICA", "INDATIVO", "CTRLDATAOPERACAO", "ID") AS
  SELECT codpessoa AS codpessoa, codfabrica AS codfabrica,
          NVL (indativo, 0) AS indativo, ctrldataoperacao, ID
     FROM AFV_PESSOA_CD
/

-- TBT_PESSOA_COND_PGTO -> TBT_MV_PESSOA_COND_PGTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PESSOA_COND_PGTO" ("CODPESSOA", "CODCONDICAOPAGAMENTO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodPessoa AS CodPessoa
	, TAB.CodCondicaoPagamento AS CodCondicaoPagamento
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PESSOA_CONDICAO_PAGAMENTO TAB
/

-- TBT_PESSOA_TABELA_PRECO -> TBT_MV_PESSOA_TABELA_PRECO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PESSOA_TABELA_PRECO" ("CODPESSOA", "CODTABELAPRECO", "INDATIVO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodPessoa AS CodPessoa
	, TAB.CodTabelaPreco AS CodTabelaPreco
	, NULL AS IndAtivo
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM TBT_PESSOA_TABELA_PRECO TAB
/

-- TBT_PESSOA_TIPO_PEDIDO -> TBT_MV_PESSOA_TIPO_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PESSOA_TIPO_PEDIDO" ("CODTIPOPEDIDO", "CODPESSOA", "CTRLOPERACAO", "CTRLDATAOPERACAO", "ID") AS
  SELECT codtipopedido, codpessoa, ctrloperacao, ctrldataoperacao, ID
     FROM afv_pessoa_tipo_pedido
/

-- TBT_PORTADOR -> TBT_MV_PORTADOR
CREATE OR REPLACE FORCE VIEW "TBT_MV_PORTADOR" ("CODPORTADOR", "DESCRICAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodPortador AS CodPortador
	, TAB.Nome AS Descricao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PORTADOR TAB
/

-- TBT_PRAZO_ADICIONAL -> TBT_MV_PRAZO_ADICIONAL
CREATE OR REPLACE FORCE VIEW "TBT_MV_PRAZO_ADICIONAL" ("CODTIPOPEDIDO", "DIASPRAZOADICIONAL", "DIASINI", "DIASFIM", "PERCENTUAL", "INDATIVO", "ABATIMENTOCOMISSAO", "INCIDENCIAREPRESENTANTE", "INCIDENCIACLIENTE", "INCIDENCIAGRUPO", "IDEXTERNO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTipoPedido AS CodTipoPedido
	, TAB.DiasPrazoAdicional AS DiasPrazoAdicional
	, TAB.DiasIni AS DiasIni
	, TAB.DiasFim AS DiasFim
	, TAB.Percentual AS Percentual
	, TAB.IndAtivo AS IndAtivo
	, TAB.AbatimentoComissao AS AbatimentoComissao
	, TAB.IncidenciaRepresentante AS IncidenciaRepresentante
	, TAB.IncidenciaCliente AS IncidenciaCliente
	, TAB.IncidenciaGrupo AS IncidenciaGrupo
	, TAB.IDExterno AS IDExterno
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PRAZO_ADICIONAL TAB
/

-- TBT_PRAZO_CLIENTE -> TBT_MV_PRAZO_CLIENTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_PRAZO_CLIENTE" ("CODTIPOPEDIDO", "CODPESSOACLIENTE", "DIASPRAZOADICIONAL", "IDEXTERNO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTipoPedido AS CodTipoPedido
	, TAB.CodPessoaCliente AS CodPessoaCliente
	, TAB.DiasPrazoAdicional AS DiasPrazoAdicional
	, TAB.IDExterno AS IDExterno
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PRAZO_CLIENTE TAB
/

-- TBT_PRAZO_REPRESENTANTE -> TBT_MV_PRAZO_REPRESENTANTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_PRAZO_REPRESENTANTE" ("CODTIPOPEDIDO", "CODPESSOA", "DIASPRAZOADICIONAL", "IDEXTERNO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTipoPedido AS CodTipoPedido
	, TAB.CodPessoa AS CodPessoa
	, TAB.DiasPrazoAdicional AS DiasPrazoAdicional
	, TAB.IDExterno AS IDExterno
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PRAZO_REPRESENTANTE TAB
/

-- TBT_PRODUTO -> TBT_MV_PRODUTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PRODUTO" ("CODPRODUTO", "CODMODELO", "CODMARCA", "DESCRICAO", "DESCRICAOCOMPLETA", "DESCRICAOMATERIAL", "DESCRICAOCOR", "SITUACAO", "VENDABLOQUEADA", "DISPONIVELREPRESENTANTE", "CODBARRA", "RANKING", "PRECOVENDA", "CODPRODUTOFOTO", "INDPRONTAENTREGA", "INDPROMOCIONAL", "INDNOVIDADE", "DATAFINALNOVIDADE", "POSSUIFOTO", "INDMIDIA", "DIMENSOES", "PESO", "CUSTOM1", "CUSTOM2", "CUSTOM3", "TAMANHOINICIAL", "TAMANHOFINAL", "UNIDADEMEDIDA", "ACABAMENTO", "TIPOACABAMENTO", "DATAINICIOVENDAS", "DATAFIMVENDAS", "COMPOSICAO", "EAN", "NOVO", "INDKIT", "QTDMULTIPLA", "FAMILIA", "RESTRICAOLOCAL", "COMISSAO", "DATAMINIMA", "PERCENTUALIPI", "CTRLDATAOPERACAO", "ID", "INDCAMPEAOVENDA", "IDPRODUTO", "IDMODELO", "IDLINHA", "IDSUBCATEGORIA", "IDCATEGORIA", "INDESTOQUEAVULSO", "INDMIDIAAUX", "INDRECOMENDACAO") AS
  SELECT CODPRODUTO AS CodProduto
        ,CODMODELO AS CodModelo
        ,CODMARCA AS CodMarca
        ,DESCRICAO AS Descricao
        ,DESCRICAOCOMPLETA AS DescricaoCompleta
        ,DESCRICAOMATERIAL AS DescricaoMaterial
        ,DESCRICAOCOR AS DescricaoCor
        ,Situacao
        ,VendaBloqueada AS VendaBloqueada
        ,DisponivelRepresentante AS DisponivelRepresentante
        ,CODBARRA AS CodBarra
        ,RANKING AS Ranking
        ,NULL AS PrecoVenda
        ,CodProdutoFoto
        ,IndProntaEntrega AS IndProntaEntrega
        ,IndPromocional AS IndPromocional
        ,IndNovidade AS IndNovidade
        ,NULL AS DataFinalNovidade
        ,PossuiFoto AS PossuiFoto
        ,IndMidia AS IndMidia
        ,NULL AS Dimensoes
        ,NULL AS Peso
        ,Custom1
        ,Custom2
        ,Custom3
        ,NULL AS TamanhoInicial
        ,NULL AS TamanhoFinal
        ,NULL AS UnidadeMedida
        ,NULL AS Acabamento
        ,NULL AS TipoAcabamento
        ,NULL AS DataInicioVendas
        ,NULL AS DataFimVendas
        ,NULL AS Composicao
        ,NULL AS EAN
        ,NULL AS Novo
        ,NULL AS IndKit
        ,NULL AS QtdMultipla
        ,NULL AS Familia
        ,NULL AS RestricaoLocal
        ,NULL AS Comissao
        ,NULL AS DataMinima
        ,NULL AS PercentualIPI
        ,CtrlDataOperacao AS CtrlDataOperacao
        ,Id AS Id
        ,IndCampeaoVenda
        ,IdProduto
        ,IdModelo
        ,IdLinha
        ,IdSubCategoria
        ,IdCategoria
        ,indestoqueavulso
        ,IndMidiaAux
        ,IndRecomendacao
         FROM TBT_PRODUTO
/

-- TBT_PRODUTO_NIVEL1 -> TBT_MV_PRODUTO_NIVEL1
CREATE OR REPLACE FORCE VIEW "TBT_MV_PRODUTO_NIVEL1" ("CODPRODUTO", "CODNIVEL1", "CTRLDATAOPERACAO", "ID") AS
  SELECT codproduto, codnivel1, SYSDATE AS ctrldataoperacao,
          RANK () OVER (PARTITION BY ID ORDER BY codproduto, codnivel1) AS ID
     FROM (
           /*Disp. Venda*/
           SELECT 1 AS ID, p.codproduto, '1' AS codnivel1
             FROM afv_produto p
            WHERE p.vendabloqueada = 0 AND p.disponivelrepresentante = 1
           UNION
           /*Disp. Pronta entrega*/
           SELECT 1 AS ID, p.codproduto, '2' AS codnivel1
             FROM afv_produto p INNER JOIN afv_item_pronta_entrega ipe
                  ON p.codproduto = ipe.codproduto
           UNION
           /*Indisponível*/
           SELECT 1 AS ID, p.codproduto, '3' AS codnivel1
             FROM afv_produto p
            WHERE p.vendabloqueada = 0
              AND p.disponivelrepresentante = 0
              AND NOT EXISTS (SELECT 1
                                FROM afv_item_pronta_entrega ipe
                               WHERE p.codproduto = ipe.codproduto)) item
/

-- TBT_PRODUTO_RELACIONADO -> TBT_MV_PRODUTO_RELACIONADO
CREATE OR REPLACE FORCE VIEW "TBT_MV_PRODUTO_RELACIONADO" ("CODPRODUTO", "CODPRODUTORELACIONADO", "CTRLOPERACAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodProduto AS CodProduto
	, TAB.CodProdutoRelacionado AS CodProdutoRelacionado
	, TAB.CtrlOperacao AS CtrlOperacao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_PRODUTO_RELACIONADO TAB
/

-- TBT_SITUACAO_CLIENTE -> TBT_MV_SITUACAO_CLIENTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_SITUACAO_CLIENTE" ("CODSITUACAOCLIENTE", "DESCRICAO", "IDEXTERNO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodSituacaoCliente AS CodSituacaoCliente
	, TAB.Descricao AS Descricao
	, TAB.IDExterno AS IDExterno
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_SITUACAO_CLIENTE TAB
/

-- TBT_SITUACAO_NOTA_FISCAL -> TBT_MV_SITUACAO_NOTA_FISCAL
CREATE OR REPLACE FORCE VIEW "TBT_MV_SITUACAO_NOTA_FISCAL" ("CODSITUACAONOTAFISCAL", "DESCRICAO", "ORDEMEXIBICAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodSituacaoNotaFiscal AS CodSituacaoNotaFiscal
	, TAB.Descricao AS Descricao
	, NULL AS OrdemExibicao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_SITUACAO_NOTA_FISCAL TAB
/

-- TBT_SITUACAO_PEDIDO -> TBT_MV_SITUACAO_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_SITUACAO_PEDIDO" ("CODSITUACAOPEDIDO", "DESCRICAO", "ORDEMEXIBICAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodSituacaoPedido AS CodSituacaoPedido
	, TAB.Descricao AS Descricao
	, NULL AS OrdemExibicao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_SITUACAO_PEDIDO TAB
/

-- TBT_SITUACAO_TITULO -> TBT_MV_SITUACAO_TITULO
CREATE OR REPLACE FORCE VIEW "TBT_MV_SITUACAO_TITULO" ("CODSITUACAOTITULO", "DESCRICAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodSituacaoTitulo AS CodSituacaoTitulo
	, TAB.Descricao AS Descricao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_SITUACAO_TITULO TAB
/

-- TBT_TABELA_PRECO -> TBT_MV_TABELA_PRECO
CREATE OR REPLACE FORCE VIEW "TBT_MV_TABELA_PRECO" ("CODTABELAPRECO", "MOEDA", "DESCRICAO", "TIPO", "INDATIVO", "FINALVIGENCIA", "INICIOVIGENCIA", "ID", "CTRLDATAOPERACAO", "INDPROMOCIONAL", "PRAZOBASE") AS
  SELECT
	TAB.CodTabelaPreco AS CodTabelaPreco
	, TAB.Moeda AS Moeda
	, TAB.Descricao AS Descricao
	, TAB.Tipo AS Tipo
	, TAB.IndAtivo AS IndAtivo
	, TAB.DataFinalVigencia AS FinalVigencia
	, TAB.DataInicioVigencia AS InicioVigencia
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.IndPromocional AS IndPromocional
	, NULL AS PrazoBase

FROM AFV_TABELA_PRECO TAB
/

-- TBT_TABELA_PRECO_COND_PGTO -> TBT_MV_TABELA_PRECO_COND_PGTO
CREATE OR REPLACE FORCE VIEW "TBT_MV_TABELA_PRECO_COND_PGTO" ("CODTABELAPRECO", "CODCONDICAOPAGAMENTO", "CUSTOM1", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTabelaPreco AS CodTabelaPreco
	, TAB.CodCondicaoPagamento AS CodCondicaoPagamento
	--, NULL AS Desconto
	--, NULL AS ComissaoFaturamento
	--, NULL AS ComissaoDuplicata
	, TAB.Custom1 AS Custom1
	--, TAB.Custom2 AS Custom2
	--, TAB.Custom3 AS Custom3
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_TABELA_PRECO_COND_PGTO TAB
/

-- TBT_TIPO_MARKETING -> TBT_MV_TIPO_MARKETING
CREATE OR REPLACE FORCE VIEW "TBT_MV_TIPO_MARKETING" ("CODTIPOMARKETING", "DESCRICAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTipoMarketing AS CodTipoMarketing
	, TAB.Descricao AS Descricao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_TIPO_MARKETING TAB
/

-- TBT_TIPO_PEDIDO -> TBT_MV_TIPO_PEDIDO
CREATE OR REPLACE FORCE VIEW "TBT_MV_TIPO_PEDIDO" ("CODTIPOPEDIDO", "DESCRICAO", "VALORMINIMO", "VALORMINIMOTRANSMISSAO", "VALIDAMINIMOPORREGIAO", "ID", "CTRLDATAOPERACAO", "TIPOPEDIDO", "INDVALIDAPRAZO") AS
  SELECT
	TAB.CodTipoPedido AS CodTipoPedido
	, TAB.Descricao AS Descricao
	, NULL AS ValorMinimo
	, NULL AS ValorMinimoTransmissao
	, NULL AS ValidaMinimoPorRegiao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
    , TipoPedido
    , IndValidaPrazo

FROM AFV_TIPO_PEDIDO TAB
/

-- TBT_TIPO_PESSOA -> TBT_MV_TIPO_PESSOA
CREATE OR REPLACE FORCE VIEW "TBT_MV_TIPO_PESSOA" ("CODTIPOPESSOA", "DESCRICAO", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTipoPessoa AS CodTipoPessoa
	, TAB.Descricao AS Descricao
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_TIPO_PESSOA TAB
/

-- TBT_TITULO -> TBT_MV_TITULO
CREATE OR REPLACE FORCE VIEW "TBT_MV_TITULO" ("CODEMPRESA", "CODFILIAL", "NUMEROTITULO", "CODPESSOACLIENTE", "CODSITUACAOTITULO", "CODPESSOAREPRESENTANTE", "NUMEROTITULOBANCO", "TIPO", "CODPORTADOR", "DATAVENCIMENTO", "DATAPAGAMENTO", "VALORABERTO", "VALORTOTAL", "VALORPAGO", "DATAEMISSAO", "CODFILIALNF", "NUMERONF", "SERIENF", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.Empresa AS CodEmpresa
	, 1 AS CodFilial
	, TAB.CodTitulo AS NumeroTitulo
	, TAB.CodPessoaCliente AS CodPessoaCliente
	, TAB.CodSituacaoTitulo AS CodSituacaoTitulo
	, TAB.CUSTOM4 AS CodPessoaRepresentante
	, NULL AS NumeroTituloBanco
	, NVL(TAB.Tipo, '') AS Tipo
	--, TAB.CodPortador AS CodPortador
	, TABP.NOME AS CodPortador
	, TAB.DataVencimento AS DataVencimento
	, TAB.DataPagamento AS DataPagamento
	, TAB.ValorAberto AS ValorAberto
	, TAB.ValorTotal AS ValorTotal
	, TAB.ValorPa AS ValorPago
	, TAB.DataEmissao AS DataEmissao
	, '1' AS CodFilialNF
	, NVL(TAB.Numero, '1') AS NumeroNF
	, TAB.Serie AS SerieNF
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
FROM AFV_TITULO TAB
LEFT JOIN AFV_PORTADOR TABP ON TAB.CodPortador = TABP.CODPORTADOR
/

-- TBT_TRANSPORTADORA_REP -> TBT_MV_TRANSPORTADORA_REP
CREATE OR REPLACE FORCE VIEW "TBT_MV_TRANSPORTADORA_REP" ("CODTRANSPORTADORAREP", "CODFABRICA", "CODPESSOAREPRESENTANTE", "CODPESSOATRANSPORTADORA", "CODMUNICIPIO", "CODPORTADOR", "UF", "ID", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodTransportadoraRep AS CodTransportadoraRep
	, TAB.CodFabrica AS CodFabrica
	, TAB.CodPessoaRepresentante AS CodPessoaRepresentante
	, TAB.CodPessoaTransportadora AS CodPessoaTransportadora
	, TAB.CodMunicipio AS CodMunicipio
	, TAB.CodPortador AS CodPortador
	, TAB.UF AS UF
	, TAB.ID AS ID
	, TAB.CtrlDataOperacao AS CtrlDataOperacao

FROM AFV_TRANSPORTADORA_REP TAB
/

-- TBT_USUARIO -> TBT_MV_USUARIO
CREATE OR REPLACE FORCE VIEW "TBT_MV_USUARIO" ("CODUSUARIO", "CODPESSOA", "LOGIN", "SENHA", "INDATIVO", "CODTABELAPRECO", "CODMARCA", "TIPOMERCADO", "FAZPEDIDOIPAD", "CTRLDATAOPERACAO", "ID", "SENHACRIPTO", "PERMITEFORCARIMPLANTACAO", "IDUSUARIOSINC") AS
  SELECT
	TAB.CodUsuario AS CodUsuario
	, TAB.CodPessoa AS CodPessoa
	, TAB.Login AS Login
	, TAB.Senha AS Senha
	, TAB.IndAtivo AS IndAtivo
	, NULL AS CodTabelaPreco
	, TAB.CodMarca AS CodMarca
	, NULL AS TipoMercado
	, TAB.FazPedidoIpad AS FazPedidoIpad
	, TAB.CtrlDataOperacao AS CtrlDataOperacao
	, TAB.ID AS ID
	, NULL AS SenhaCripto
	, NULL AS PermiteForcarImplantacao
	, NULL AS IDUsuarioSinc

FROM AFV_USUARIO TAB
/

-- TBT_USUARIO_CLIENTE -> TBT_MV_USUARIO_CLIENTE
CREATE OR REPLACE FORCE VIEW "TBT_MV_USUARIO_CLIENTE" ("CODUSUARIO", "CODPESSOACLIENTE", "CTRLDATAOPERACAO") AS
  SELECT
	TAB.CodUsuario AS CodUsuario
	, TAB.CodPessoaCliente AS CodPessoaCliente
	, NULL AS CtrlDataOperacao

FROM TBT_USUARIO_CLIENTE TAB
/

------------------------------------------------------------------------------------------------
-- 2) CARGA DE SINCRONIZACAO (somente as linhas *_MV_*; as linhas que ja existem no PegadaTST ficam como estao)
------------------------------------------------------------------------------------------------
DELETE FROM AFV_CAMPOS_SINCRONIZACAO_TBT WHERE UPPER(NOMETABELA) IN (
  'AFV_MV_FOTO_MARCA',
  'AFV_MV_USUARIO',
  'TBT_MV_CARACTERISTICA',
  'TBT_MV_CARGO',
  'TBT_MV_CLASSE_RISCO',
  'TBT_MV_CLIENTE',
  'TBT_MV_CONDICAO_PAGAMENTO',
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'TBT_MV_CONTATO',
  'TBT_MV_CRITICA_CARRINHO',
  'TBT_MV_DERIVACAO',
  'TBT_MV_DERIVACAO_GRADE',
  'TBT_MV_DERIVACAO_PAIS',
  'TBT_MV_DESCONTO',
  'TBT_MV_ENDERECO_CLIENTE',
  'TBT_MV_FABRICA',
  'TBT_MV_FABRICA_SEMANAS',
  'TBT_MV_FOTO_PRODUTO',
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'TBT_MV_GERENTE_VENDEDOR',
  'TBT_MV_GRADE',
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'TBT_MV_GRADE_MODELO',
  'TBT_MV_GRUPO_CLIENTE',
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'TBT_MV_HISTORICO_VENDA',
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'TBT_MV_ITEM_PEDIDO',
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'TBT_MV_ITEM_TABELA_PRECO',
  'TBT_MV_LINHA',
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'TBT_MV_MARCA',
  'TBT_MV_MARCA_CLIENTE',
  'TBT_MV_MARKETING',
  'TBT_MV_MARKETING_MODELO',
  'TBT_MV_MARKUP_ATRIBUTO',
  'TBT_MV_MODELO',
  'TBT_MV_MODELO_CARACTERISTICA',
  'TBT_MV_MUNICIPIO',
  'TBT_MV_NIVEL',
  'TBT_MV_NIVEL_ATRIBUTO',
  'TBT_MV_NIVEL_IDIOMA',
  'TBT_MV_NIVEL_PRODUTO',
  'TBT_MV_NOTA_FISCAL',
  'TBT_MV_NOVIDADE',
  'TBT_MV_PAIS',
  'TBT_MV_PARAMETRO',
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'TBT_MV_PEDIDO',
  'TBT_MV_PESSOA',
  'TBT_MV_PESSOA_CD',
  'TBT_MV_PESSOA_COND_PGTO',
  'TBT_MV_PESSOA_TABELA_PRECO',
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'TBT_MV_PORTADOR',
  'TBT_MV_PRAZO_ADICIONAL',
  'TBT_MV_PRAZO_CLIENTE',
  'TBT_MV_PRAZO_REPRESENTANTE',
  'TBT_MV_PRODUTO',
  'TBT_MV_PRODUTO_NIVEL1',
  'TBT_MV_PRODUTO_RELACIONADO',
  'TBT_MV_SITUACAO_CLIENTE',
  'TBT_MV_SITUACAO_NOTA_FISCAL',
  'TBT_MV_SITUACAO_PEDIDO',
  'TBT_MV_SITUACAO_TITULO',
  'TBT_MV_TABELA_PRECO',
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'TBT_MV_TIPO_MARKETING',
  'TBT_MV_TIPO_PEDIDO',
  'TBT_MV_TIPO_PESSOA',
  'TBT_MV_TITULO',
  'TBT_MV_TRANSPORTADORA_REP',
  'TBT_MV_USUARIO',
  'TBT_MV_USUARIO_CLIENTE');
DELETE FROM AFV_TABELA_SINCRONIZACAO_TBT WHERE UPPER(NOMETABELA) IN (
  'AFV_MV_FOTO_MARCA',
  'AFV_MV_USUARIO',
  'TBT_MV_CARACTERISTICA',
  'TBT_MV_CARGO',
  'TBT_MV_CLASSE_RISCO',
  'TBT_MV_CLIENTE',
  'TBT_MV_CONDICAO_PAGAMENTO',
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'TBT_MV_CONTATO',
  'TBT_MV_CRITICA_CARRINHO',
  'TBT_MV_DERIVACAO',
  'TBT_MV_DERIVACAO_GRADE',
  'TBT_MV_DERIVACAO_PAIS',
  'TBT_MV_DESCONTO',
  'TBT_MV_ENDERECO_CLIENTE',
  'TBT_MV_FABRICA',
  'TBT_MV_FABRICA_SEMANAS',
  'TBT_MV_FOTO_PRODUTO',
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'TBT_MV_GERENTE_VENDEDOR',
  'TBT_MV_GRADE',
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'TBT_MV_GRADE_MODELO',
  'TBT_MV_GRUPO_CLIENTE',
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'TBT_MV_HISTORICO_VENDA',
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'TBT_MV_ITEM_PEDIDO',
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'TBT_MV_ITEM_TABELA_PRECO',
  'TBT_MV_LINHA',
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'TBT_MV_MARCA',
  'TBT_MV_MARCA_CLIENTE',
  'TBT_MV_MARKETING',
  'TBT_MV_MARKETING_MODELO',
  'TBT_MV_MARKUP_ATRIBUTO',
  'TBT_MV_MODELO',
  'TBT_MV_MODELO_CARACTERISTICA',
  'TBT_MV_MUNICIPIO',
  'TBT_MV_NIVEL',
  'TBT_MV_NIVEL_ATRIBUTO',
  'TBT_MV_NIVEL_IDIOMA',
  'TBT_MV_NIVEL_PRODUTO',
  'TBT_MV_NOTA_FISCAL',
  'TBT_MV_NOVIDADE',
  'TBT_MV_PAIS',
  'TBT_MV_PARAMETRO',
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'TBT_MV_PEDIDO',
  'TBT_MV_PESSOA',
  'TBT_MV_PESSOA_CD',
  'TBT_MV_PESSOA_COND_PGTO',
  'TBT_MV_PESSOA_TABELA_PRECO',
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'TBT_MV_PORTADOR',
  'TBT_MV_PRAZO_ADICIONAL',
  'TBT_MV_PRAZO_CLIENTE',
  'TBT_MV_PRAZO_REPRESENTANTE',
  'TBT_MV_PRODUTO',
  'TBT_MV_PRODUTO_NIVEL1',
  'TBT_MV_PRODUTO_RELACIONADO',
  'TBT_MV_SITUACAO_CLIENTE',
  'TBT_MV_SITUACAO_NOTA_FISCAL',
  'TBT_MV_SITUACAO_PEDIDO',
  'TBT_MV_SITUACAO_TITULO',
  'TBT_MV_TABELA_PRECO',
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'TBT_MV_TIPO_MARKETING',
  'TBT_MV_TIPO_PEDIDO',
  'TBT_MV_TIPO_PESSOA',
  'TBT_MV_TITULO',
  'TBT_MV_TRANSPORTADORA_REP',
  'TBT_MV_USUARIO',
  'TBT_MV_USUARIO_CLIENTE');

INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'AFV_MV_FOTO_MARCA',
  'X',
  'TABLE',
  1,
  92,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1,
  NULL,
  'tablet',
  'FOTO_MARCA',
  'select' || CHR(10)
  || ' CodMarca,' || CHR(10)
  || ' CodFoto,' || CHR(10)
  || ' CodFotoMarca,' || CHR(10)
  || ' Imagem,' || CHR(10)
  || ' ID' || CHR(10)
  || 'from AFV_MV_FOTO_MARCA t' || CHR(10)
  || 'WHERE t.ID > :LASTID' || CHR(10)
  || 'and rownum <= :MAXROWS ORDER BY ID',
  'select' || CHR(10)
  || ' COUNT(1)' || CHR(10)
  || 'from AFV_MV_FOTO_MARCA t' || CHR(10)
  || '',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'AFV_MV_USUARIO',
  'X',
  'TABLE',
  1,
  94,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'USUARIO',
  '' || CHR(10)
  || 'SELECT' || CHR(10)
  || ' U.CodUsuario,' || CHR(10)
  || ' U.CodPessoa,' || CHR(10)
  || ' U.Login,' || CHR(10)
  || ' U.Senha,' || CHR(10)
  || ' 1 AS IndAtivo,' || CHR(10)
  || ' ''0'' as CodTabelaPreco,' || CHR(10)
  || ' U.ID' || CHR(10)
  || 'from AFV_MV_USUARIO U' || CHR(10)
  || 'where (U.IndAtivo = 1 OR U.IndAtivo IS NULL) AND U.ID > :LASTID order by ID',
  '' || CHR(10)
  || 'SELECT' || CHR(10)
  || ' count(1)' || CHR(10)
  || 'from AFV_MV_USUARIO U' || CHR(10)
  || 'where U.IndAtivo = 1 OR U.IndAtivo IS NULL',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'E',
  'table',
  1,
  3,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  10,
  NULL,
  'tablet',
  'CARACTERISTICA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CARGO',
  'E',
  'TABLE',
  1,
  95,
  0,
  0,
  NULL,
  TO_DATE('2019-11-18 11:13:51', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'CARGO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CLASSE_RISCO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'CLASSE_RISCO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CLIENTE',
  'E',
  'table',
  0,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'CLIENTE',
  '' || CHR(10)
  || 'SELECT *' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT T.*' || CHR(10)
  || '    FROM TBT_MV_CLIENTE T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID     ' || CHR(10)
  || '    ) T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  '' || CHR(10)
  || '    SELECT Count(1) AS Qtd ' || CHR(10)
  || '    FROM TBT_MV_CLIENTE T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'CONDICAO_PAGAMENTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2018-09-25 16:27:48', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'CONFIGURACAO_NIVEL_IDIOMA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CONTATO',
  'E',
  'table',
  0,
  5,
  0,
  0,
  NULL,
  NULL,
  1000,
  NULL,
  'tablet',
  'CONTATO',
  'SELECT *' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT DISTINCT T.*' || CHR(10)
  || '    FROM TBT_MV_CONTATO T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID     ' || CHR(10)
  || '    ) T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  'SELECT COUNT(1)' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT DISTINCT T.*' || CHR(10)
  || '    FROM TBT_MV_CONTATO T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID     ' || CHR(10)
  || '    ) T',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'X',
  'table',
  0,
  6,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'CRITICA_CARRINHO',
  '' || CHR(10)
  || 'SELECT * ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT I.* FROM TBT_CARRINHO T, TBT_MV_CRITICA_CARRINHO I, TBT_MV_USUARIO, TBT_MV_PESSOA' || CHR(10)
  || '    WHERE TBT_MV_USUARIO.CodUsuario = :USERID' || CHR(10)
  || '    AND TBT_MV_USUARIO.CodPessoa = TBT_MV_PESSOA.CodPessoa  ' || CHR(10)
  || '    AND I.CodCarrinho = T.CodCarrinho' || CHR(10)
  || '    AND (' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT 1 ' || CHR(10)
  || '            FROM TBT_MV_MARCA_CLIENTE ' || CHR(10)
  || '            WHERE TBT_MV_MARCA_CLIENTE.CodPessoaCliente = T.CodPessoaCliente' || CHR(10)
  || '            AND TBT_MV_PESSOA.CodPessoa = TBT_MV_MARCA_CLIENTE.CODPESSOAREPRESENTANTE' || CHR(10)
  || '        ) OR EXISTS (' || CHR(10)
  || '            SELECT 1 ' || CHR(10)
  || '            FROM TBT_MV_MARCA_CLIENTE ' || CHR(10)
  || '            WHERE TBT_MV_MARCA_CLIENTE.CodPessoaCliente = T.CodPessoaCliente' || CHR(10)
  || '            AND TBT_MV_PESSOA.Cod'
  || 'Pessoa = TBT_MV_MARCA_CLIENTE.CODPESSOAVENDEDOR' || CHR(10)
  || '        ) OR TBT_MV_PESSOA.CodTipoPEssoa = 1' || CHR(10)
  || '    )' || CHR(10)
  || '    AND T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND I.ID > :LASTID' || CHR(10)
  || '    ORDER BY CAST(I.ID AS INT) ' || CHR(10)
  || ') T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS' || CHR(10)
  || '',
  'SELECT COUNT(ID) ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT I.* FROM TBT_CARRINHO T, TBT_MV_CRITICA_CARRINHO I, TBT_MV_USUARIO, TBT_MV_PESSOA' || CHR(10)
  || '    WHERE TBT_MV_USUARIO.CodUsuario = :USERID' || CHR(10)
  || '    AND TBT_MV_USUARIO.CodPessoa = TBT_MV_PESSOA.CodPessoa  ' || CHR(10)
  || '    AND I.CodCarrinho = T.CodCarrinho' || CHR(10)
  || '    AND (' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT 1 ' || CHR(10)
  || '            FROM TBT_MV_MARCA_CLIENTE ' || CHR(10)
  || '            WHERE TBT_MV_MARCA_CLIENTE.CodPessoaCliente = T.CodPessoaCliente' || CHR(10)
  || '            AND TBT_MV_PESSOA.CodPessoa = TBT_MV_MARCA_CLIENTE.CODPESSOAREPRESENTANTE' || CHR(10)
  || '        ) OR EXISTS (' || CHR(10)
  || '            SELECT 1 ' || CHR(10)
  || '            FROM TBT_MV_MARCA_CLIENTE ' || CHR(10)
  || '            WHERE TBT_MV_MARCA_CLIENTE.CodPessoaCliente = T.CodPessoaCliente' || CHR(10)
  || '            AND TBT_MV_PES'
  || 'SOA.CodPessoa = TBT_MV_MARCA_CLIENTE.CODPESSOAVENDEDOR' || CHR(10)
  || '        ) OR TBT_MV_PESSOA.CodTipoPEssoa = 1' || CHR(10)
  || '    )' || CHR(10)
  || '    AND T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND I.ID > :LASTID' || CHR(10)
  || '    ORDER BY I.ID ' || CHR(10)
  || ') T',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_DERIVACAO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'DERIVACAO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'E',
  'table',
  1,
  3,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'DERIVACAO_GRADE',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_DERIVACAO_PAIS',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2018-10-16 08:46:53', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'DERIVACAO_PAIS',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_DESCONTO',
  'E',
  'table',
  1,
  11,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1500,
  NULL,
  'tablet',
  'DESCONTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'E',
  'table',
  0,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  500,
  NULL,
  'tablet',
  'ENDERECO_CLIENTE',
  'SELECT *' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT DISTINCT T.*' || CHR(10)
  || '    FROM TBT_MV_ENDERECO_CLIENTE T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID     ' || CHR(10)
  || '    ) T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  'SELECT COUNT(1)' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT DISTINCT T.*' || CHR(10)
  || '    FROM TBT_MV_ENDERECO_CLIENTE T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID     ' || CHR(10)
  || '    ) T',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_FABRICA',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'FABRICA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'FABRICA_SEMANAS',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_FOTO_PRODUTO',
  'M',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  50,
  NULL,
  'tablet',
  'FOTO_PRODUTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'M',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  5,
  NULL,
  'tablet',
  'FOTO_PRODUTO_EXTRA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_GRADE',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'GRADE',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'X',
  'table',
  0,
  7,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'GRADE_ITEM_PEDIDO',
  '' || CHR(10)
  || '    SELECT * ' || CHR(10)
  || '      FROM   (SELECT T.* ' || CHR(10)
  || '        FROM   TBT_MV_GRADE_ITEM_PEDIDO T ' || CHR(10)
  || '        INNER JOIN TBT_MV_PEDIDO P ON P.CODPEDIDO = T.codpedido' || CHR(10)
  || '        INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario = :USERID' || CHR(10)
  || '        INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa ' || CHR(10)
  || '        WHERE (' || CHR(10)
  || '            PU.CodTipoPessoa = 1' || CHR(10)
  || '            OR' || CHR(10)
  || '            EXISTS (' || CHR(10)
  || '                SELECT *' || CHR(10)
  || '                FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '                WHERE UC.CodPessoaCliente = P.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        ) ' || CHR(10)
  || '        AND T.ctrldataoperacao >= :LASTSYNCDATE' || CHR(10)
  || '        AND T.id > :LASTID' || CHR(10)
  || '        ORDER  BY T.id) T ' || CHR(10)
  || 'WHERE  rownum <= :MAXROWS',
  '' || CHR(10)
  || 'SELECT Count(1) AS Qtd ' || CHR(10)
  || 'FROM   TBT_MV_GRADE_ITEM_PEDIDO T ' || CHR(10)
  || '       INNER JOIN TBT_MV_PEDIDO P ' || CHR(10)
  || '               ON T.codpedido = P.codpedido ' || CHR(10)
  || 'WHERE  EXISTS (SELECT * ' || CHR(10)
  || '               FROM   TBT_MV_USUARIO U ' || CHR(10)
  || '                      INNER JOIN TBT_MV_PESSOA PU ' || CHR(10)
  || '                              ON PU.codpessoa = U.codpessoa ' || CHR(10)
  || '               WHERE  U.codusuario = :USERID ' || CHR(10)
  || '                      AND ( PU.codtipopessoa = 1 ' || CHR(10)
  || '                             OR U.codpessoa = P.codpessoarepresentante ' || CHR(10)
  || '                             OR U.codpessoa = P.codpessoapreposto)) ' || CHR(10)
  || '       AND T.id > :LASTID ' || CHR(10)
  || '       AND T.ctrldataoperacao >= :LASTSYNCDATE' || CHR(10)
  || '',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_GRADE_MODELO',
  'E',
  'table',
  1,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'GRADE_MODELO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_GRUPO_CLIENTE',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'GRUPO_CLIENTE',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'GRUPO_LINHA_TIPO_PEDIDO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'HISTORICO_VENDA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'X',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'HISTORICO_VENDA_COLECAO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'E',
  'table',
  0,
  6,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'ITEM_PEDIDO',
  '' || CHR(10)
  || '    SELECT * ' || CHR(10)
  || '        FROM   (' || CHR(10)
  || '        SELECT T.* ' || CHR(10)
  || '        FROM   TBT_MV_ITEM_PEDIDO T ' || CHR(10)
  || '        INNER JOIN TBT_MV_PEDIDO P ON P.CODPEDIDO = T.codpedido' || CHR(10)
  || '        INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario = :USERID' || CHR(10)
  || '        INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa ' || CHR(10)
  || '        WHERE (' || CHR(10)
  || '            PU.CodTipoPessoa = 1' || CHR(10)
  || '            OR' || CHR(10)
  || '            EXISTS (' || CHR(10)
  || '                SELECT *' || CHR(10)
  || '                FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '                WHERE UC.CodPessoaCliente = P.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        ) ' || CHR(10)
  || '        AND T.ctrldataoperacao >= :LASTSYNCDATE' || CHR(10)
  || '        AND T.id > :LASTID ' || CHR(10)
  || '        ORDER  BY T.id) T ' || CHR(10)
  || 'WHERE  rownum <= :MAXROWS',
  '' || CHR(10)
  || 'SELECT Count(1) AS Qtd ' || CHR(10)
  || '        FROM   (' || CHR(10)
  || '        SELECT T.* ' || CHR(10)
  || '        FROM   TBT_MV_ITEM_PEDIDO T ' || CHR(10)
  || '        INNER JOIN TBT_MV_PEDIDO P ON P.CODPEDIDO = T.codpedido' || CHR(10)
  || '        INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario = :USERID' || CHR(10)
  || '        INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa ' || CHR(10)
  || '        WHERE (' || CHR(10)
  || '            PU.CodTipoPessoa = 1' || CHR(10)
  || '            OR' || CHR(10)
  || '            EXISTS (' || CHR(10)
  || '                SELECT *' || CHR(10)
  || '                FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '                WHERE UC.CodPessoaCliente = P.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        ) ' || CHR(10)
  || '        AND T.ctrldataoperacao >= :LASTSYNCDATE' || CHR(10)
  || '        AND T.id > :LASTID ' || CHR(10)
  || '        ORDER  BY T.id) T ',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'A',
  'table',
  1,
  1,
  0,
  0,
  'CC',
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'ITEM_PRONTA_ENTREGA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'E',
  'table',
  1,
  3,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  10000,
  NULL,
  'tablet',
  'ITEM_TABELA_PRECO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_LINHA',
  'E',
  'table',
  1,
  3,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'LINHA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  500,
  NULL,
  'tablet',
  'LINHA_TIPO_PEDIDO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MARCA',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'MARCA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'E',
  'table',
  0,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'MARCA_CLIENTE',
  '' || CHR(10)
  || 'SELECT * ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT T.* FROM TBT_MV_MARCA_CLIENTE T, TBT_MV_USUARIO, TBT_MV_PESSOA' || CHR(10)
  || '    WHERE TBT_MV_USUARIO.CodUsuario = :USERID' || CHR(10)
  || '    AND TBT_MV_USUARIO.CodPessoa = TBT_MV_PESSOA.CodPessoa  ' || CHR(10)
  || '    AND (' || CHR(10)
  || '            TBT_MV_PESSOA.CodPessoa = T.CODPESSOAREPRESENTANTE' || CHR(10)
  || '            OR TBT_MV_PESSOA.CodPessoa = T.CODPESSOAVENDEDOR' || CHR(10)
  || '            OR TBT_MV_PESSOA.CodTipoPEssoa = 1' || CHR(10)
  || '    )' || CHR(10)
  || '    AND T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID' || CHR(10)
  || '    ORDER BY T.ID ' || CHR(10)
  || ') T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  '' || CHR(10)
  || 'SELECT COUNT(ID) ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT T.* FROM TBT_MV_MARCA_CLIENTE T, TBT_MV_USUARIO, TBT_MV_PESSOA' || CHR(10)
  || '    WHERE TBT_MV_USUARIO.CodUsuario = :USERID' || CHR(10)
  || '    AND TBT_MV_USUARIO.CodPessoa = TBT_MV_PESSOA.CodPessoa  ' || CHR(10)
  || '    AND (' || CHR(10)
  || '            TBT_MV_PESSOA.CodPessoa = T.CODPESSOAREPRESENTANTE' || CHR(10)
  || '            OR TBT_MV_PESSOA.CodPessoa = T.CODPESSOAVENDEDOR' || CHR(10)
  || '            OR TBT_MV_PESSOA.CodTipoPEssoa = 1' || CHR(10)
  || '    )' || CHR(10)
  || '    AND T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID' || CHR(10)
  || '    ORDER BY T.ID ' || CHR(10)
  || ') T',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MARKETING',
  'E',
  'table',
  1,
  3,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1,
  NULL,
  'tablet',
  'MARKETING',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MARKETING_MODELO',
  'E',
  'table',
  1,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'MARKETING_MODELO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'E',
  'table',
  1,
  11,
  0,
  0,
  NULL,
  TO_DATE('2021-06-16 11:41:13', 'YYYY-MM-DD HH24:MI:SS'),
  1500,
  NULL,
  'tablet',
  'MARKUP_ATRIBUTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MODELO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'MODELO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MODELO_CARACTERISTICA',
  'E',
  'table',
  1,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'MODELO_CARACTERISTICA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_MUNICIPIO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'MUNICIPIO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_NIVEL',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'NIVEL',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_NIVEL_ATRIBUTO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  'CC',
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  10000,
  NULL,
  'tablet',
  'NIVEL_ATRIBUTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_NIVEL_IDIOMA',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2018-09-25 16:25:47', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'NIVEL_IDIOMA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_NIVEL_PRODUTO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  10000,
  NULL,
  'tablet',
  'NIVEL_PRODUTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'E',
  'table',
  1,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'NOTA_FISCAL',
  'SELECT *' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT DISTINCT T.*' || CHR(10)
  || '    FROM TBT_MV_NOTA_FISCAL T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID     ' || CHR(10)
  || '    ) T' || CHR(10)
  || '    ' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  '' || CHR(10)
  || '    SELECT COUNT(*)' || CHR(10)
  || '    FROM TBT_MV_NOTA_FISCAL T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario = :USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        ) ' || CHR(10)
  || '       AND T.id > :LASTID ' || CHR(10)
  || '       AND T.ctrldataoperacao >= :LASTSYNCDATE',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_NOVIDADE',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'NOVIDADE',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PAIS',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2024-05-07 15:54:46', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PAIS',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PARAMETRO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PARAMETRO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PARAMETRO_TIPO_PEDIDO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PEDIDO',
  'E',
  'table',
  0,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PEDIDO',
  '' || CHR(10)
  || 'SELECT *' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT DISTINCT T.*' || CHR(10)
  || '    FROM TBT_MV_PEDIDO T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario =:USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND T.CtrlDataOperacao >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID    ' || CHR(10)
  || '    ORDER BY T.ID     ' || CHR(10)
  || '    ) T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  '' || CHR(10)
  || 'SELECT Count(1) AS Qtd ' || CHR(10)
  || 'FROM   TBT_MV_PEDIDO T ' || CHR(10)
  || 'WHERE  EXISTS (' || CHR(10)
  || '    SELECT DISTINCT T.*' || CHR(10)
  || '    FROM TBT_MV_PEDIDO T' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario = :USERID' || CHR(10)
  || '    INNER JOIN TBT_MV_PESSOA PU ON U.CodPessoa = PU.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        PU.CodTipoPessoa = 1' || CHR(10)
  || '        OR' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE UC.CodPessoaCliente = T.CodPessoaCliente AND UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '      ) ' || CHR(10)
  || '       AND T.id > :LASTID ' || CHR(10)
  || '       AND T.ctrldataoperacao >= :LASTSYNCDATE',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PESSOA',
  'E',
  'table',
  0,
  3,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PESSOA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PESSOA_CD',
  'E',
  'table',
  0,
  4,
  0,
  0,
  NULL,
  TO_DATE('2019-01-14 08:53:08', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PESSOA_CD',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PESSOA_COND_PGTO',
  'X',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PESSOA_COND_PGTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PESSOA_TABELA_PRECO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PESSOA_TABELA_PRECO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'E',
  'table',
  0,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  500,
  NULL,
  'tablet',
  'PESSOA_TIPO_PEDIDO',
  '' || CHR(10)
  || 'SELECT * ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT PTP.CodTipoPedido, PTP.CodPessoa, PTP.ID, PTP.CtrlDataOperacao FROM TBT_MV_PESSOA_TIPO_PEDIDO PTP' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario = :USERID' || CHR(10)
  || '    AND PTP.CodPessoa = U.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE  UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND PTP.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND PTP.ID > :LASTID' || CHR(10)
  || '    ORDER BY PTP.ID ' || CHR(10)
  || ') T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  'SELECT Count(*) ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT * FROM TBT_MV_PESSOA_TIPO_PEDIDO PTP' || CHR(10)
  || '    INNER JOIN TBT_MV_USUARIO U ON U.CodUsuario = :USERID' || CHR(10)
  || '    AND PTP.CodPessoa = U.CodPessoa' || CHR(10)
  || '    WHERE (' || CHR(10)
  || '        EXISTS (' || CHR(10)
  || '            SELECT *' || CHR(10)
  || '            FROM TBT_MV_USUARIO_CLIENTE UC ' || CHR(10)
  || '            WHERE  UC.CodUsuario = U.CodUsuario' || CHR(10)
  || '            )' || CHR(10)
  || '        )' || CHR(10)
  || '    AND PTP.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND PTP.ID > :LASTID' || CHR(10)
  || ') T',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PORTADOR',
  'X',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PORTADOR',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PRAZO_ADICIONAL',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PRAZO_CLIENTE',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PRAZO_CLIENTE',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PRAZO_REPRESENTANTE',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PRAZO_REPRESENTANTE',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PRODUTO',
  'E',
  'table',
  1,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PRODUTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PRODUTO_NIVEL1',
  'E',
  'TABLE',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  5000,
  NULL,
  'tablet',
  'PRODUTO_NIVEL1',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_PRODUTO_RELACIONADO',
  'E',
  'table',
  1,
  6,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'PRODUTO_RELACIONADO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_SITUACAO_CLIENTE',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'SITUACAO_CLIENTE',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_SITUACAO_NOTA_FISCAL',
  'E',
  'TABLE',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  15000,
  NULL,
  'tablet',
  'SITUACAO_NOTA_FISCAL',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_SITUACAO_PEDIDO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'SITUACAO_PEDIDO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_SITUACAO_TITULO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'SITUACAO_TITULO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'TABELA_PRECO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  10000,
  NULL,
  'tablet',
  'TABELA_PRECO_COND_PGTO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_TIPO_MARKETING',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'TIPO_MARKETING',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'TIPO_PEDIDO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_TIPO_PESSOA',
  'E',
  'table',
  1,
  2,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'TIPO_PESSOA',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_TITULO',
  'E',
  'table',
  0,
  5,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'TITULO',
  '' || CHR(10)
  || 'SELECT ' || CHR(10)
  || ' *' || CHR(10)
  || 'FROM' || CHR(10)
  || '  ( SELECT T.*' || CHR(10)
  || '   FROM TBT_MV_TITULO T' || CHR(10)
  || '   WHERE T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '     AND T.ID > :LASTID' || CHR(10)
  || '     AND T.DATAEMISSAO > ADD_MONTHS(SYSDATE, -24)' || CHR(10)
  || '     AND EXISTS' || CHR(10)
  || '       (SELECT *' || CHR(10)
  || '        FROM TBT_MV_USUARIO U' || CHR(10)
  || '        WHERE U.CodUsuario = :USERID' || CHR(10)
  || '         AND (EXISTS' || CHR(10)
  || '                 ( SELECT 1' || CHR(10)
  || '                  FROM TBT_MV_MARCA_CLIENTE MC' || CHR(10)
  || '                  WHERE T.CodPessoaCliente = MC.CodPessoaCliente' || CHR(10)
  || '                    AND (MC.CodPessoaRepresentante = U.CodPessoa OR MC.CodPessoaVendedor = U.CodPessoa) )' || CHR(10)
  || '               ))' || CHR(10)
  || '   ORDER BY T.ID) T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS',
  'SELECT ' || CHR(10)
  || ' COUNT(ID)' || CHR(10)
  || 'FROM' || CHR(10)
  || '  ( SELECT T.*' || CHR(10)
  || '   FROM TBT_MV_TITULO T' || CHR(10)
  || '   WHERE T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '     AND T.ID > :LASTID' || CHR(10)
  || '     AND T.DATAEMISSAO > ADD_MONTHS(SYSDATE, -24)' || CHR(10)
  || '     AND EXISTS' || CHR(10)
  || '       (SELECT *' || CHR(10)
  || '        FROM TBT_MV_USUARIO U' || CHR(10)
  || '        WHERE U.CodUsuario = :USERID' || CHR(10)
  || '           AND (EXISTS' || CHR(10)
  || '                 ( SELECT 1' || CHR(10)
  || '                  FROM TBT_MV_MARCA_CLIENTE MC' || CHR(10)
  || '                  WHERE T.CodPessoaCliente = MC.CodPessoaCliente' || CHR(10)
  || '                    AND (MC.CodPessoaRepresentante = U.CodPessoa OR MC.CodPessoaVendedor = U.CodPessoa) )' || CHR(10)
  || '               ))) T',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'E',
  'table',
  0,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  5000,
  NULL,
  'tablet',
  'TRANSPORTADORA_REP',
  '' || CHR(10)
  || 'SELECT * ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT T.* FROM TBT_MV_TRANSPORTADORA_REP T, TBT_MV_USUARIO, TBT_MV_PESSOA' || CHR(10)
  || '    WHERE TBT_MV_USUARIO.CodUsuario = :USERID' || CHR(10)
  || '    AND TBT_MV_USUARIO.CodPessoa = TBT_MV_PESSOA.CodPessoa  ' || CHR(10)
  || '    AND (' || CHR(10)
  || '        t.CodPessoaRepresentante = TBT_MV_USUARIO.CodPessoa' || CHR(10)
  || '        OR EXISTS (' || CHR(10)
  || '            SELECT 1 ' || CHR(10)
  || '            FROM TBT_MV_MARCA_CLIENTE ' || CHR(10)
  || '            WHERE TBT_MV_MARCA_CLIENTE.CodPessoaRepresentante = T.CodPessoaRepresentante' || CHR(10)
  || '            AND TBT_MV_PESSOA.CodPessoa = TBT_MV_MARCA_CLIENTE.CODPESSOAVENDEDOR' || CHR(10)
  || '        ) OR TBT_MV_PESSOA.CodTipoPEssoa = 1' || CHR(10)
  || '    )' || CHR(10)
  || '    AND T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID' || CHR(10)
  || '    ORDER BY T.ID ' || CHR(10)
  || ') T' || CHR(10)
  || 'WHERE ROWNUM <= :MAXROWS' || CHR(10)
  || '',
  '' || CHR(10)
  || 'SELECT COUNT(ID) ' || CHR(10)
  || 'FROM (' || CHR(10)
  || '    SELECT T.* FROM TBT_MV_TRANSPORTADORA_REP T, TBT_MV_USUARIO, TBT_MV_PESSOA' || CHR(10)
  || '    WHERE TBT_MV_USUARIO.CodUsuario = :USERID' || CHR(10)
  || '    AND TBT_MV_USUARIO.CodPessoa = TBT_MV_PESSOA.CodPessoa  ' || CHR(10)
  || '    AND (' || CHR(10)
  || '        t.CodPessoaRepresentante = TBT_MV_USUARIO.CodPessoa' || CHR(10)
  || '        OR EXISTS (' || CHR(10)
  || '            SELECT 1 ' || CHR(10)
  || '            FROM TBT_MV_MARCA_CLIENTE ' || CHR(10)
  || '            WHERE TBT_MV_MARCA_CLIENTE.CodPessoaRepresentante = T.CodPessoaRepresentante' || CHR(10)
  || '            AND TBT_MV_PESSOA.CodPessoa = TBT_MV_MARCA_CLIENTE.CODPESSOAVENDEDOR' || CHR(10)
  || '        ) OR TBT_MV_PESSOA.CodTipoPEssoa = 1' || CHR(10)
  || '    )' || CHR(10)
  || '    AND T.CTRLDATAOPERACAO >= :LASTSYNCDATE' || CHR(10)
  || '    AND T.ID > :LASTID' || CHR(10)
  || '    ORDER BY T.ID ' || CHR(10)
  || ') T' || CHR(10)
  || '',
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
INSERT INTO AFV_TABELA_SINCRONIZACAO_TBT ("NOMETABELA", "TIPOSINCRONIZACAO", "ALIAS", "INDGENERICA", "ORDEM", "INDBACKUP", "INDDELETE", "TIPOACAOTABELA", "ULTIMAATUALIZACAO", "MAXREGISTER", "TIPOCARGAERP", "DISPOSITIVO", "NOMETABELACLIENTE", "COMANDOCONSULTA", "COMANDOCONSULTACOUNT", "COMANDOEXPORTACAOCLIENTE", "COMANDOSINCRONIZACAO", "COMANDOATUALIZACAO", "COMANDOCONTROLEFLUXO", "ESSENCIAL")
VALUES (
  'TBT_MV_USUARIO',
  'E',
  'table',
  1,
  4,
  0,
  0,
  NULL,
  TO_DATE('2017-01-20 08:24:34', 'YYYY-MM-DD HH24:MI:SS'),
  1000,
  NULL,
  'tablet',
  'USUARIO',
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  NULL,
  1
);
-- 73 linha(s) em AFV_TABELA_SINCRONIZACAO_TBT

INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'CodTipoCaracteristica',
  'CodTipoCaracteristica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'Imagem',
  'Imagem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'CodCaracteristica',
  'CodCaracteristica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'CodIdioma',
  'CodIdioma'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARACTERISTICA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARGO',
  'CTRLDATAOPERACAO',
  'CTRLDATAOPERACAO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARGO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CARGO',
  'DESCRICAO',
  'DESCRICAO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLASSE_RISCO',
  'CodClasseRisco',
  'CodClasseRisco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLASSE_RISCO',
  'PermiteDigitacao',
  'PermiteDigitacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLASSE_RISCO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLASSE_RISCO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLASSE_RISCO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodClasseRisco',
  'CodClasseRisco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodClienteAfv',
  'CodClienteAfv'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodClienteEntrega',
  'CodClienteEntrega'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodCondicaoPagamento',
  'CodCondicaoPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodGrupoCliente',
  'CodGrupoCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodigoSegmento',
  'CodigoSegmento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodSituacaoCliente',
  'CodSituacaoCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CompraPrecoLiquido',
  'CompraPrecoLiquido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'Contato',
  'Contato'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CreditoLiberado',
  'CreditoLiberado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'DataAlteracao',
  'DataAlteracao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'DataCadastro',
  'DataCadastro'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'DiasFatAntecipado',
  'DiasFatAntecipado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'Email',
  'Email'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'EmailNFE',
  'EmailNFE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'IndFatAntecipado',
  'IndFatAntecipado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'IndFatParcial',
  'IndFatParcial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'IndPrecoLiquido',
  'IndPrecoLiquido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'InscricaoEstadual',
  'InscricaoEstadual'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'Licenciamento',
  'Licenciamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'LimiteCredito',
  'LimiteCredito'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'NomeFantasia',
  'NomeFantasia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'PercentualAjustePrecoItem',
  'PercentualAjustePrecoItem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'PermiteAjustePreco',
  'PermiteAjustePreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'RazaoSocial',
  'RazaoSocial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'RestricaoLocal',
  'RestricaoLocal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'Telefone1',
  'Telefone1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'Telefone2',
  'Telefone2'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'TipoVenda',
  'TipoVenda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'UltimoPedido',
  'UltimoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodCategoriaCliente',
  'CodCategoriaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CNPJ',
  'CNPJ'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'PermiteAlterarCondicao',
  'PermiteAlterarCondicao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'UsaClasseRisco',
  'UsaClasseRisco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'Markup',
  'Markup'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CLIENTE',
  'CodPais',
  'CodPais'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'CodCondicaoPagamento',
  'CodCondicaoPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'QtdParcela',
  'QtdParcela'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'PrazoMedio',
  'PrazoMedio'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'Acrescimo',
  'Acrescimo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'ValorMinimoParcela',
  'ValorMinimoParcela'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONDICAO_PAGAMENTO',
  'DescontoMaximo',
  'DescontoMaximo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'CodNivel',
  'CodNivel'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'CodIdioma',
  'CodIdioma'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONFIGURACAO_NIVEL_IDIOMA',
  'Titulo',
  'Titulo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Nome',
  'Nome'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Observacao',
  'Observacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Orientacao',
  'Orientacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'SeqContato',
  'SeqContato'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'SeqLoja',
  'SeqLoja'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Telefone',
  'Telefone'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Cargo',
  'Cargo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Celular',
  'Celular'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'CodInstalacao',
  'CodInstalacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Comunicacao',
  'Comunicacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'DataNascimento',
  'DataNascimento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Email',
  'Email'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Fax',
  'Fax'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'IndRecebeNfe',
  'IndRecebeNfe'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CONTATO',
  'Motivacao',
  'Motivacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'CodCarrinho',
  'CodCarrinho'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'CodGradeItemCarrinho',
  'CodGradeItemCarrinho'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'CodItemCarrinho',
  'CodItemCarrinho'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'SeqCritica',
  'SeqCritica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_CRITICA_CARRINHO',
  'Critica',
  'Critica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO',
  'CodDerivacao',
  'CodDerivacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO',
  'CodSubGrade',
  'CodSubGrade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'Ordem',
  'Ordem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'CodGrade',
  'CodGrade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'Qtd',
  'Qtd'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_GRADE',
  'CodDerivacao',
  'CodDerivacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_PAIS',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_PAIS',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_PAIS',
  'DescricaoDerivacao',
  'DescricaoDerivacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_PAIS',
  'CodDerivacao',
  'CodDerivacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DERIVACAO_PAIS',
  'CodPais',
  'CodPais'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'Incidencia',
  'Incidencia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'Acumulador',
  'Acumulador'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'TipoAtributo',
  'TipoAtributo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'CodGrupoCliente',
  'CodGrupoCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'CodDesconto',
  'CodDesconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'CodAtributo',
  'CodAtributo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_DESCONTO',
  'PercentualDesconto',
  'PercentualDesconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Bairro',
  'Bairro'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'UF',
  'UF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Cidade',
  'Cidade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Complemento',
  'Complemento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Endereco',
  'Endereco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Fax',
  'Fax'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'IndCobranca',
  'IndCobranca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'IndComercial',
  'IndComercial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'IndContato',
  'IndContato'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'IndEntrega',
  'IndEntrega'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'IndPrincipal',
  'IndPrincipal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'IndResidencial',
  'IndResidencial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Latitude',
  'Latitude'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Longitude',
  'Longitude'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Numero',
  'Numero'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'SeqEndereco',
  'SeqEndereco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'Telefone',
  'Telefone'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ENDERECO_CLIENTE',
  'CEP',
  'CEP'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'Custom1',
  'Custom1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'CodFabrica',
  'CodFabrica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'Sigla',
  'Sigla'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'CodCondicaoEspecial',
  'CodCondicaoEspecial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'Custom4',
  'Custom4'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'Custom5',
  'Custom5'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'Custom2',
  'Custom2'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'Custom3',
  'Custom3'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'DataInicial',
  'DataInicial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'CodSemana',
  'CodSemana'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'CodFabrica',
  'CodFabrica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'DataExibicao',
  'DataExibicao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'QuantidadeTotal',
  'QuantidadeTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'DataFinal',
  'DataFinal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FABRICA_SEMANAS',
  'QuantidadeDisponivel',
  'QuantidadeDisponivel'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO',
  'Imagem',
  'Imagem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO',
  'CodProdutoFoto',
  'CodProdutoFoto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'CodProdutoFoto',
  'CodProdutoFoto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_FOTO_PRODUTO_EXTRA',
  'Imagem',
  'Imagem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GERENTE_VENDEDOR',
  'CodPessoaGerente',
  'CodPessoaGerente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GERENTE_VENDEDOR',
  'CodPessoaRepresentante',
  'CodPessoaRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GERENTE_VENDEDOR',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GERENTE_VENDEDOR',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE',
  'TamanhoCaixa',
  'TamanhoCaixa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE',
  'CodGrade',
  'CodGrade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'Excluido',
  'Excluido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'Qtd',
  'Qtd'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'QtdAEntregar',
  'QtdAEntregar'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'QtdCancelado',
  'QtdCancelado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'QtdDevolvido',
  'QtdDevolvido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'CodDerivacao',
  'CodDerivacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'QtdEntregue',
  'QtdEntregue'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'QtdFaturada',
  'QtdFaturada'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'CodPedido',
  'CodPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'CodItemPedido',
  'CodItemPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'CodGradeItemPedido',
  'CodGradeItemPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_ITEM_PEDIDO',
  'QtdEmbalada',
  'QtdEmbalada'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_MODELO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_MODELO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_MODELO',
  'CodProporcionalidade',
  'CodProporcionalidade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_MODELO',
  'CodGrade',
  'CodGrade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRADE_MODELO',
  'CodModelo',
  'CodModelo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_CLIENTE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_CLIENTE',
  'CodGrupoCliente',
  'CodGrupoCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_CLIENTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_CLIENTE',
  'Desconto',
  'Desconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_CLIENTE',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_CLIENTE',
  'DescricaoGrupo',
  'DescricaoGrupo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'CodAgrupamentoLinha',
  'CodAgrupamentoLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'QuantidadeMin',
  'QuantidadeMin'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'QuantidadeMax',
  'QuantidadeMax'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_GRUPO_LINHA_TIPO_PEDIDO',
  'ValorMinimo',
  'ValorMinimo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'CodCliente',
  'CodCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'CodRepresentante',
  'CodRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'DataVenda',
  'DataVenda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'Filial',
  'Filial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'NumeroVenda',
  'NumeroVenda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA',
  'TotalVenda',
  'TotalVenda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'CodColecao',
  'CodColecao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'Filial',
  'Filial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_HISTORICO_VENDA_COLECAO',
  'NumeroVenda',
  'NumeroVenda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'AnoPedido',
  'AnoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'ValorUnitarioLiquido',
  'ValorUnitarioLiquido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodColecao',
  'CodColecao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodEmpresa',
  'CodEmpresa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodFilial',
  'CodFilial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodGrade',
  'CodGrade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodItemPedido',
  'CodItemPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodLancamento',
  'CodLancamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodPedido',
  'CodPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'Cor',
  'Cor'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'Excluido',
  'Excluido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'NumeroNF',
  'NumeroNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'PercentualDesconto',
  'PercentualDesconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'PerDs1',
  'PerDs1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'PerDs2',
  'PerDs2'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'PerDs3',
  'PerDs3'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'PerDs4',
  'PerDs4'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'QtdCaixa',
  'QtdCaixa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'QtdFaturada',
  'QtdFaturada'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'QtdTotal',
  'QtdTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'SerieNF',
  'SerieNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'UnidadeMedida',
  'UnidadeMedida'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'ValorAlterado',
  'ValorAlterado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'ValorTotal',
  'ValorTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'ValorUnitario',
  'ValorUnitario'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PEDIDO',
  'CodClassificacaoItem',
  'CodClassificacaoItem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'CodFabrica',
  'CodFabrica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'Agrupador',
  'Agrupador'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'Estabelecimento',
  'Estabelecimento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'Localizacao',
  'Localizacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'IDExterno',
  'IDExterno'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'CodGrade',
  'CodGrade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'CodItemProntaEntrega',
  'CodItemProntaEntrega'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'QtdCaixa',
  'QtdCaixa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'Quantidade',
  'Quantidade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'DataDisponibilidade',
  'DataDisponibilidade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'IndEstoqueFuturo',
  'IndEstoqueFuturo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_PRONTA_ENTREGA',
  'IndEstoqueAvulso',
  'IndEstoqueAvulso'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'Preco',
  'Preco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'PrecoOriginal',
  'PrecoOriginal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'IndPromocional',
  'IndPromocional'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'Desconto',
  'Desconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'DataEntregaInicial',
  'DataEntregaInicial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'DataEntregaFinal',
  'DataEntregaFinal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'DataPrecoFim',
  'DataPrecoFim'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'HabilitaVenda',
  'HabilitaVenda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'HabilitaVendaPE',
  'HabilitaVendaPE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_ITEM_TABELA_PRECO',
  'PrecoPVL',
  'PrecoPVL'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA',
  'CodFabrica',
  'CodFabrica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA',
  'CodAgrupamentoLinha',
  'CodAgrupamentoLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA',
  'CodLinha',
  'CodLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'CodLinha',
  'CodLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'DataMinima',
  'DataMinima'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'DataMaxima',
  'DataMaxima'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_LINHA_TIPO_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'CorFontButtonNiveis',
  'CorFontButtonNiveis'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'CorDestaque',
  'CorDestaque'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'CorPrimaria',
  'CorPrimaria'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA',
  'CorButtonNiveis',
  'CorButtonNiveis'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'Custom2',
  'Custom2'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodTransportadora',
  'CodTransportadora'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodPessoaRepresentante',
  'CodPessoaRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodPessoaVendedor',
  'CodPessoaVendedor'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodPessoaVendedorSeg',
  'CodPessoaVendedorSeg'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodRedespacho',
  'CodRedespacho'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'AcePar',
  'AcePar'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodCondicaoPagamento',
  'CodCondicaoPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodFormaPagamento',
  'CodFormaPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'Custom3',
  'Custom3'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'IndBloqueioPedido',
  'IndBloqueioPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'TnsPedido',
  'TnsPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'CodListaPreco',
  'CodListaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARCA_CLIENTE',
  'Custom1',
  'Custom1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'CodTipoMarketing',
  'CodTipoMarketing'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'CodMarketing',
  'CodMarketing'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'CodColecao',
  'CodColecao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'ImagemArquivo',
  'ImagemArquivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'IndDestaque',
  'IndDestaque'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'NomeArquivo',
  'NomeArquivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'Publicacao',
  'Publicacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'Titulo',
  'Titulo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING',
  'TipoArquivo',
  'TipoArquivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING_MODELO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING_MODELO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING_MODELO',
  'CodModelo',
  'CodModelo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKETING_MODELO',
  'CodMarketing',
  'CodMarketing'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'TIPOATRIBUTO',
  'TIPOATRIBUTO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'CODATRIBUTO',
  'CODATRIBUTO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'CODGRUPOCLIENTE',
  'CODGRUPOCLIENTE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'CODPESSOACLIENTE',
  'CODPESSOACLIENTE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'MARKUP',
  'MARKUP'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'INDATIVO',
  'INDATIVO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MARKUP_ATRIBUTO',
  'CTRLDATAOPERACAO',
  'CTRLDATAOPERACAO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'TamanhosPossiveis',
  'TamanhosPossiveis'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'Ranking',
  'Ranking'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CodLinha',
  'CodLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'IndMidia',
  'IndMidia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'Empresa',
  'Empresa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'DataVigenciaInicial',
  'DataVigenciaInicial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CodFilial',
  'CodFilial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CodGrade',
  'CodGrade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CodigoBarra',
  'CodigoBarra'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CodModelo',
  'CodModelo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CodProdutoFoto',
  'CodProdutoFoto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'DataEntregaFinal',
  'DataEntregaFinal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'DataEntregaInicial',
  'DataEntregaInicial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO',
  'DataVigenciaFinal',
  'DataVigenciaFinal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO_CARACTERISTICA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO_CARACTERISTICA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO_CARACTERISTICA',
  'CodModelo',
  'CodModelo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO_CARACTERISTICA',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO_CARACTERISTICA',
  'CodLinha',
  'CodLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MODELO_CARACTERISTICA',
  'CodCaracteristica',
  'CodCaracteristica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'IndCapital',
  'IndCapital'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'IPC',
  'IPC'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'MinimoCIF',
  'MinimoCIF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'MinimoFob',
  'MinimoFob'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'MinimoFobClienteNovo',
  'MinimoFobClienteNovo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'NomeMunicipio',
  'NomeMunicipio'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'ParcelaMinima',
  'ParcelaMinima'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'Populacao',
  'Populacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'Uf',
  'Uf'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'Classificacao',
  'Classificacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_MUNICIPIO',
  'CodMunicipio',
  'CodMunicipio'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'CodNivel',
  'CodNivel'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'ExibirNoDetalhe',
  'ExibirNoDetalhe'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'DefineDesconto',
  'DefineDesconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'DefinePreco',
  'DefinePreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'FiltroCatalogo',
  'FiltroCatalogo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'IndTecnologia',
  'IndTecnologia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'Ordem',
  'Ordem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'PermiteSelecaoMultipla',
  'PermiteSelecaoMultipla'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'QuebraPedido',
  'QuebraPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'SegmentaCliente',
  'SegmentaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'Titulo',
  'Titulo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'ValidaMultiplos',
  'ValidaMultiplos'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'FiltroCatalogoSortido',
  'FiltroCatalogoSortido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL',
  'OrdemPE',
  'OrdemPE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_ATRIBUTO',
  'CodNivel',
  'CodNivel'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_ATRIBUTO',
  'CodAtributo',
  'CodAtributo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_ATRIBUTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_ATRIBUTO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_ATRIBUTO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_IDIOMA',
  'CodNivel',
  'CodNivel'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_IDIOMA',
  'Nivel',
  'Nivel'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_IDIOMA',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_IDIOMA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_IDIOMA',
  'CodIdioma',
  'CodIdioma'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_IDIOMA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_PRODUTO',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_PRODUTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_PRODUTO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_PRODUTO',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_PRODUTO',
  'CodAtributo',
  'CodAtributo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NIVEL_PRODUTO',
  'CodNivel',
  'CodNivel'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'DataEntrega',
  'DataEntrega'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'CodEmpresa',
  'CodEmpresa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'CodFilial',
  'CodFilial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'CodNotaFiscal',
  'CodNotaFiscal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'CodSituacaoNotaFiscal',
  'CodSituacaoNotaFiscal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'Custom1',
  'Custom1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'Custom2',
  'Custom2'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'ValorTotal',
  'ValorTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'SerieNF',
  'SerieNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'QtdTotal',
  'QtdTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'NumeroNF',
  'NumeroNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'DataEmissao',
  'DataEmissao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'Custom5',
  'Custom5'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'Custom4',
  'Custom4'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOTA_FISCAL',
  'Custom3',
  'Custom3'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'IndMostrarCliente',
  'IndMostrarCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'CodNovidade',
  'CodNovidade'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'Imagem',
  'Imagem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'DataInicioVigencia',
  'DataInicioVigencia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_NOVIDADE',
  'DataFinalVigencia',
  'DataFinalVigencia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PAIS',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PAIS',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PAIS',
  'CodPais',
  'CodPais'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PAIS',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO',
  'CodParametro',
  'CodParametro'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO',
  'Valor',
  'Valor'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'CodParametro',
  'CodParametro'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'Erro',
  'Erro'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'Mensagem',
  'Mensagem'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PARAMETRO_TIPO_PEDIDO',
  'Valor',
  'Valor'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'Observacoes',
  'Observacoes'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'OrdemCompra',
  'OrdemCompra'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'PercentualComissaoRep',
  'PercentualComissaoRep'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'PercentualDesconto',
  'PercentualDesconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'QtdTotal',
  'QtdTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'TnsPedido',
  'TnsPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'ValorTotal',
  'ValorTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'AceitaFaturamentoAntecipado',
  'AceitaFaturamentoAntecipado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'AcePar',
  'AcePar'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodAtendimento',
  'CodAtendimento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodCarrinho',
  'CodCarrinho'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodCategoriaCliente',
  'CodCategoriaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodCondicaoPagamento',
  'CodCondicaoPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodEvento',
  'CodEvento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodFilial',
  'CodFilial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodFormaPagamento',
  'CodFormaPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodGrupoProduto',
  'CodGrupoProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodInstalacao',
  'CodInstalacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodLinha',
  'CodLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodListaPreco',
  'CodListaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodPedido',
  'CodPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodPedidoRepresentante',
  'CodPedidoRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodPessoaPreposto',
  'CodPessoaPreposto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodPessoaRepresentante',
  'CodPessoaRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodPromocao',
  'CodPromocao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodRedespacho',
  'CodRedespacho'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodSemana',
  'CodSemana'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodSituacaoPedido',
  'CodSituacaoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodTabelaPrecoPVL',
  'CodTabelaPrecoPVL'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodTipoFrete',
  'CodTipoFrete'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodTransportadora',
  'CodTransportadora'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CodUsuario',
  'CodUsuario'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'DataCadastro',
  'DataCadastro'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'DataEmissao',
  'DataEmissao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'DataEntrega',
  'DataEntrega'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'DiasBonificacao',
  'DiasBonificacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'Email',
  'Email'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'IndFaturamentoAntecipado',
  'IndFaturamentoAntecipado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PEDIDO',
  'NumeroNF',
  'NumeroNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CNPJ',
  'CNPJ'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'Telefone1',
  'Telefone1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'PercentualDesconto',
  'PercentualDesconto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'PercentualComissaoBase',
  'PercentualComissaoBase'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'Nome',
  'Nome'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'Email',
  'Email'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'Custom2',
  'Custom2'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'Custom1',
  'Custom1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'Comissao',
  'Comissao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CodTipoPessoa',
  'CodTipoPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CodPessoaAFV',
  'CodPessoaAFV'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CodPessoaERP',
  'CodPessoaERP'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CodPessoaRedespacho',
  'CodPessoaRedespacho'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA',
  'CodPessoaTransportadora',
  'CodPessoaTransportadora'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_CD',
  'CodFabrica',
  'CodFabrica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_CD',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_CD',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_CD',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_CD',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_COND_PGTO',
  'CodCondicaoPagamento',
  'CodCondicaoPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_COND_PGTO',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_COND_PGTO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_COND_PGTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TABELA_PRECO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TABELA_PRECO',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TABELA_PRECO',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TABELA_PRECO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TABELA_PRECO',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PESSOA_TIPO_PEDIDO',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PORTADOR',
  'CodPortador',
  'CodPortador'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PORTADOR',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PORTADOR',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PORTADOR',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'AbatimentoComissao',
  'AbatimentoComissao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'Percentual',
  'Percentual'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'IncidenciaRepresentante',
  'IncidenciaRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'IncidenciaGrupo',
  'IncidenciaGrupo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'IncidenciaCliente',
  'IncidenciaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'DiasPrazoAdicional',
  'DiasPrazoAdicional'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'DiasIni',
  'DiasIni'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'DiasFim',
  'DiasFim'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_ADICIONAL',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_CLIENTE',
  'DiasPrazoAdicional',
  'DiasPrazoAdicional'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_CLIENTE',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_CLIENTE',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_CLIENTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_CLIENTE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_REPRESENTANTE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_REPRESENTANTE',
  'DiasPrazoAdicional',
  'DiasPrazoAdicional'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_REPRESENTANTE',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_REPRESENTANTE',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRAZO_REPRESENTANTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'COMPOSICAO',
  'COMPOSICAO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'EAN',
  'EAN'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'NOVO',
  'NOVO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'INDKIT',
  'INDKIT'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'QTDMULTIPLA',
  'QTDMULTIPLA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'FAMILIA',
  'FAMILIA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'RESTRICAOLOCAL',
  'RESTRICAOLOCAL'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DATAMINIMA',
  'DATAMINIMA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IdProduto',
  'IdProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IdModelo',
  'IdModelo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IdLinha',
  'IdLinha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IdSubCategoria',
  'IdSubCategoria'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IdCategoria',
  'IdCategoria'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IndEstoqueAvulso',
  'IndEstoqueAvulso'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IndMidiaAux',
  'IndMidiaAux'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IndRecomendacao',
  'IndRecomendacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'IndCampeaoVenda',
  'IndCampeaoVenda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CODPRODUTO',
  'CODPRODUTO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CODMODELO',
  'CODMODELO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CODMARCA',
  'CODMARCA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DESCRICAO',
  'DESCRICAO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DESCRICAOCOMPLETA',
  'DESCRICAOCOMPLETA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'VENDABLOQUEADA',
  'VENDABLOQUEADA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DISPONIVELREPRESENTANTE',
  'DISPONIVELREPRESENTANTE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CODBARRA',
  'CODBARRA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'RANKING',
  'RANKING'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'PRECOVENDA',
  'PRECOVENDA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CODPRODUTOFOTO',
  'CODPRODUTOFOTO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'INDPRONTAENTREGA',
  'INDPRONTAENTREGA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'INDPROMOCIONAL',
  'INDPROMOCIONAL'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'INDNOVIDADE',
  'INDNOVIDADE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DATAFINALNOVIDADE',
  'DATAFINALNOVIDADE'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'POSSUIFOTO',
  'POSSUIFOTO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'INDMIDIA',
  'INDMIDIA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DIMENSOES',
  'DIMENSOES'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'PESO',
  'PESO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CUSTOM1',
  'CUSTOM1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CUSTOM2',
  'CUSTOM2'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'CUSTOM3',
  'CUSTOM3'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'TAMANHOINICIAL',
  'TAMANHOINICIAL'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'TAMANHOFINAL',
  'TAMANHOFINAL'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'UNIDADEMEDIDA',
  'UNIDADEMEDIDA'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'ACABAMENTO',
  'ACABAMENTO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'TIPOACABAMENTO',
  'TIPOACABAMENTO'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DATAINICIOVENDAS',
  'DATAINICIOVENDAS'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO',
  'DATAFIMVENDAS',
  'DATAFIMVENDAS'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_NIVEL1',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_NIVEL1',
  'CodNivel1',
  'CodNivel1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_NIVEL1',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_NIVEL1',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_RELACIONADO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_RELACIONADO',
  'CodProdutoRelacionado',
  'CodProdutoRelacionado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_RELACIONADO',
  'CodProduto',
  'CodProduto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_PRODUTO_RELACIONADO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_CLIENTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_CLIENTE',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_CLIENTE',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_CLIENTE',
  'CodSituacaoCliente',
  'CodSituacaoCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_CLIENTE',
  'IDExterno',
  'IDExterno'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_NOTA_FISCAL',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_NOTA_FISCAL',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_NOTA_FISCAL',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_NOTA_FISCAL',
  'CodSituacaoNotaFiscal',
  'CodSituacaoNotaFiscal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_PEDIDO',
  'OrdemExibicao',
  'OrdemExibicao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_PEDIDO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_PEDIDO',
  'CodSituacaoPedido',
  'CodSituacaoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_TITULO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_TITULO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_TITULO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_SITUACAO_TITULO',
  'CodSituacaoTitulo',
  'CodSituacaoTitulo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'Tipo',
  'Tipo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'Moeda',
  'Moeda'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'InicioVigencia',
  'InicioVigencia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'FinalVigencia',
  'FinalVigencia'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'CodCondicaoPagamento',
  'CodCondicaoPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TABELA_PRECO_COND_PGTO',
  'Custom1',
  'Custom1'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_MARKETING',
  'CodTipoMarketing',
  'CodTipoMarketing'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_MARKETING',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_MARKETING',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_MARKETING',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'ValorMinimo',
  'ValorMinimo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'CodTipoPedido',
  'CodTipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'TipoPedido',
  'TipoPedido'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PEDIDO',
  'IndValidaPrazo',
  'IndValidaPrazo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PESSOA',
  'CodTipoPessoa',
  'CodTipoPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PESSOA',
  'Descricao',
  'Descricao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PESSOA',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TIPO_PESSOA',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CodPortador',
  'CodPortador'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CodSituacaoTitulo',
  'CodSituacaoTitulo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'DataEmissao',
  'DataEmissao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'DataPagamento',
  'DataPagamento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'DataVencimento',
  'DataVencimento'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'NumeroNF',
  'NumeroNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'NumeroTitulo',
  'NumeroTitulo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'NumeroTituloBanco',
  'NumeroTituloBanco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'SerieNF',
  'SerieNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'Tipo',
  'Tipo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'ValorAberto',
  'ValorAberto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'ValorPago',
  'ValorPago'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'ValorTotal',
  'ValorTotal'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CodPessoaRepresentante',
  'CodPessoaRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CodFilialNF',
  'CodFilialNF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CodFilial',
  'CodFilial'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TITULO',
  'CodEmpresa',
  'CodEmpresa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'CodPessoaTransportadora',
  'CodPessoaTransportadora'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'CodPortador',
  'CodPortador'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'CodTransportadoraRep',
  'CodTransportadoraRep'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'CodPessoaRepresentante',
  'CodPessoaRepresentante'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'UF',
  'UF'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'CodMunicipio',
  'CodMunicipio'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'CodFabrica',
  'CodFabrica'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_TRANSPORTADORA_REP',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'CodMarca',
  'CodMarca'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'CodPessoa',
  'CodPessoa'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'TipoMercado',
  'TipoMercado'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'SenhaCripto',
  'SenhaCripto'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'CodTabelaPreco',
  'CodTabelaPreco'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'CodUsuario',
  'CodUsuario'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'FazPedidoIpad',
  'FazPedidoIpad'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'ID',
  'ID'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'IndAtivo',
  'IndAtivo'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'Login',
  'Login'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'PermiteForcarImplantacao',
  'PermiteForcarImplantacao'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO',
  'Senha',
  'Senha'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO_CLIENTE',
  'CodPessoaCliente',
  'CodPessoaCliente'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO_CLIENTE',
  'CodUsuario',
  'CodUsuario'
);
INSERT INTO AFV_CAMPOS_SINCRONIZACAO_TBT ("NOMETABELA", "ORIGEM", "DESTINO")
VALUES (
  'TBT_MV_USUARIO_CLIENTE',
  'CtrlDataOperacao',
  'CtrlDataOperacao'
);
-- 729 linha(s) em AFV_CAMPOS_SINCRONIZACAO_TBT

COMMIT;

------------------------------------------------------------------------------------------------
-- 3) RECOMPILA AS VIEWS *_MV_* E LISTA AS INVALIDAS
------------------------------------------------------------------------------------------------
BEGIN
  FOR k IN 1 .. 3 LOOP
    FOR v IN (SELECT object_name FROM user_objects
               WHERE object_type = 'VIEW' AND status = 'INVALID'
                 AND (object_name LIKE 'TBT\_MV\_%' ESCAPE '\' OR object_name LIKE 'AFV\_MV\_%' ESCAPE '\'))
    LOOP
      BEGIN
        EXECUTE IMMEDIATE 'ALTER VIEW "' || v.object_name || '" COMPILE';
      EXCEPTION WHEN OTHERS THEN NULL;
      END;
    END LOOP;
  END LOOP;
  FOR v IN (SELECT o.object_name,
                   (SELECT MIN(e.text) FROM user_errors e WHERE e.name = o.object_name AND e.type = 'VIEW') AS erro
              FROM user_objects o
             WHERE o.object_type = 'VIEW' AND o.status = 'INVALID'
               AND (o.object_name LIKE 'TBT\_MV\_%' ESCAPE '\' OR o.object_name LIKE 'AFV\_MV\_%' ESCAPE '\'))
  LOOP
    DBMS_OUTPUT.PUT_LINE('VIEW INVALIDA: ' || v.object_name || ' - ' || v.erro);
  END LOOP;
END;
/

