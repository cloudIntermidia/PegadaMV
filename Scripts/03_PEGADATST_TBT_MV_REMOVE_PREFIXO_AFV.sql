/*
  RECRIA AS VIEWS TBT_MV_* / AFV_MV_* NO PegadaTST SEM O PREFIXO DE SCHEMA AFV (AFV-ponto) NAS TABELAS LIDAS.
  Ex.: AFV-ponto-AFV_DERIVACAO vira AFV_DERIVACAO; AFV-ponto-TBT_PRODUTO continua TBT_PRODUTO (tabela base,
  nao a view TBT_MV_PRODUTO). Referencias as views do MV sem schema seguem como TBT_MV_*.
  EXECUTAR COMO SCRIPT (F5) CONECTADO NO PegadaTST. Pode rodar mais de uma vez.
*/
SET DEFINE OFF
SET SCAN OFF
SET SQLBLANKLINES ON
SET SERVEROUTPUT ON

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

