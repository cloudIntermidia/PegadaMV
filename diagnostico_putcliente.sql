/* =====================================================================
   Diagnóstico PutCliente (ORACLE): "Cliente não tem relacionamento com o representante!"
   Rodar conectado no banco/schema do WSGenerico (iOS, funciona) e depois
   no do Pegada_upload (MV, falha). Só leitura.
   SQL Developer: rode com F5 (Run Script) e ative a saída do DBMS_OUTPUT.
   SQL*Plus: SET SERVEROUTPUT ON SIZE UNLIMITED (já está abaixo).
   ===================================================================== */
SET SERVEROUTPUT ON SIZE UNLIMITED
SET LINESIZE 250
SET PAGESIZE 200

DEFINE CLI = 'C11384'
DEFINE ERP = '11021000095'
DEFINE REP = 'P212'
DEFINE GER = 'R104'

PROMPT === 0. Banco / schema atual ===
SELECT SYS_CONTEXT('USERENV','DB_NAME') AS banco,
       SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS schema_atual
  FROM dual;

/* 1. Onde está a validação: código PL/SQL (procedure/package/function/trigger)
      com a mensagem. Vazio nos dois = validação no C# do serviço. */
PROMPT === 1. Codigo com a mensagem de erro ===
SELECT owner, name, type, line, TRIM(text) AS trecho
  FROM all_source
 WHERE UPPER(text) LIKE '%RELACIONAMENTO%'æ
 ORDER BY owner, name, line;

/* 2. Objetos de cliente/pessoa/marca: comparar LAST_DDL_TIME entre os bancos. */
PROMPT === 2. Objetos de cliente/pessoa/marca ===
SELECT owner, object_name, object_type, status, last_ddl_time
  FROM all_objects
 WHERE object_type IN ('PROCEDURE','FUNCTION','PACKAGE','PACKAGE BODY','TRIGGER','VIEW')
   AND (object_name LIKE '%CLIENTE%' OR object_name LIKE '%PESSOA%'
        OR object_name LIKE '%MARCA%' OR object_name LIKE '%REPRES%')
   AND owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS','ORDSYS','WMSYS','OLAPSYS','APEX_PUBLIC_USER')
 ORDER BY object_name, object_type;

/* 3. Em que tabelas o cliente aparece (contagem por tabela/coluna). */
PROMPT === 3. Tabelas com linhas do cliente ===
DECLARE
  v_qtd NUMBER;
BEGIN
  FOR c IN (SELECT owner, table_name, column_name
              FROM all_tab_columns
             WHERE column_name IN ('CODPESSOACLIENTE','CODPESSOA','CODCLIENTE','CODPESSOAAFV','CODPESSOAERP')
               AND data_type IN ('VARCHAR2','CHAR','NVARCHAR2','NCHAR')
               AND owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS')
               AND table_name NOT LIKE 'BIN$%')
  LOOP
    BEGIN
      EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM "' || c.owner || '"."' || c.table_name ||
                        '" WHERE "' || c.column_name || '" IN (:1, :2)'
        INTO v_qtd USING '&CLI', '&ERP';
      IF v_qtd > 0 THEN
        DBMS_OUTPUT.PUT_LINE(RPAD(c.owner || '.' || c.table_name || '.' || c.column_name, 70) || v_qtd);
      END IF;
    EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END LOOP;
END;
/

/* 4. Vínculo cliente x representante/vendedor/preposto: imprime as linhas
      completas das tabelas que têm CodPessoaCliente + coluna de representante. */
PROMPT === 4. Vinculo do cliente com representante/vendedor/preposto ===
DECLARE
  v_cols VARCHAR2(4000);
  v_cur  SYS_REFCURSOR;
  v_lin  VARCHAR2(4000);
BEGIN
  FOR t IN (SELECT DISTINCT a.owner, a.table_name
              FROM all_tab_columns a
             WHERE a.column_name = 'CODPESSOACLIENTE'
               AND a.owner NOT IN ('SYS','SYSTEM')
               AND EXISTS (SELECT 1 FROM all_tab_columns b
                            WHERE b.owner = a.owner AND b.table_name = a.table_name
                              AND (b.column_name LIKE '%REPRESENTANTE%' OR b.column_name LIKE '%VENDEDOR%'
                                   OR b.column_name LIKE '%PREPOSTO%' OR b.column_name LIKE '%GERENTE%')))
  LOOP
    SELECT LISTAGG('"' || column_name || '"', q'[||' | '||]') WITHIN GROUP (ORDER BY column_id)
      INTO v_cols
      FROM all_tab_columns
     WHERE owner = t.owner AND table_name = t.table_name
       AND (column_name LIKE 'COD%' OR column_name LIKE 'IND%' OR column_name LIKE 'DATA%' OR column_name LIKE 'DT%');
    DBMS_OUTPUT.PUT_LINE('--- ' || t.owner || '.' || t.table_name);
    DBMS_OUTPUT.PUT_LINE('    ' || REPLACE(REPLACE(v_cols, q'[||' | '||]', ' | '), '"', ''));
    BEGIN
      OPEN v_cur FOR 'SELECT ' || v_cols || ' FROM "' || t.owner || '"."' || t.table_name ||
                     '" WHERE CODPESSOACLIENTE IN (:1, :2)' USING '&CLI', '&ERP';
      LOOP
        FETCH v_cur INTO v_lin;
        EXIT WHEN v_cur%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('    ' || v_lin);
      END LOOP;
      CLOSE v_cur;
    EXCEPTION WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('    (erro: ' || SQLERRM || ')');
    END;
  END LOOP;
END;
/

/* 5. Representante e gerente existem? (contagem por tabela) */
PROMPT === 5. Representante P212 e gerente R104 ===
DECLARE
  v_qtd NUMBER;
BEGIN
  FOR c IN (SELECT owner, table_name, column_name
              FROM all_tab_columns
             WHERE column_name IN ('CODPESSOA','CODPESSOAREPRESENTANTE','CODPESSOAVENDEDOR','CODPESSOAPREPOSTO')
               AND data_type IN ('VARCHAR2','CHAR','NVARCHAR2','NCHAR')
               AND owner NOT IN ('SYS','SYSTEM')
               AND table_name NOT LIKE '%PEDIDO%' AND table_name NOT LIKE '%LOG%'
               AND table_name NOT LIKE 'BIN$%')
  LOOP
    BEGIN
      EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM "' || c.owner || '"."' || c.table_name ||
                        '" WHERE "' || c.column_name || '" IN (:1, :2)'
        INTO v_qtd USING '&REP', '&GER';
      IF v_qtd > 0 THEN
        DBMS_OUTPUT.PUT_LINE(RPAD(c.owner || '.' || c.table_name || '.' || c.column_name, 70) || v_qtd);
      END IF;
    EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END LOOP;
END;
/
