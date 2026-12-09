/*
  GERADOR DO SCRIPT DO BANCO DE TESTE (PegadaTST) COM AS VIEWS DO MV RENOMEADAS (TBT_X -> TBT_MV_X)

  Como usar:
    1. No SQL Developer, abrir este arquivo CONECTADO NO PegadaMV (o banco de produção do MV: só lê, não altera nada).
    2. Executar como SCRIPT (F5). O resultado é gravado no arquivo do SPOOL abaixo
       (ajuste o caminho se quiser) e também aparece na aba "Saída do Script".
    3. Conferir o arquivo gerado (procure por "ATENCAO") e executá-lo como script (F5) CONECTADO NO PegadaTST.

  O que o script gerado faz no PegadaTST:
    - CREATE OR REPLACE FORCE VIEW de cada view TBT_* do PegadaMV com o nome TBT_MV_*.
      Referências a outras views renomeadas dentro do SELECT também passam para TBT_MV_*.
      Views AFV_* entram (como AFV_MV_*) somente se fizerem parte da carga (AFV_TABELA_SINCRONIZACAO_TBT).
      O prefixo do schema AFV (AFV.TABELA) é retirado e esses nomes não são renomeados: são as tabelas base,
      que no PegadaTST ficam no próprio schema (ver c_schemas_remover).
    - Apaga e regrava (pode rodar mais de uma vez) as linhas da carga do MV em AFV_TABELA_SINCRONIZACAO_TBT e
      AFV_CAMPOS_SINCRONIZACAO_TBT, com NOMETABELA e comandos (ComandoConsulta etc.) apontando para as views *_MV_*.
      A coluna NOMETABELACLIENTE NÃO é alterada: é ela que dá o nome das tabelas locais/SYNC_ no app.
      As linhas que já existem no PegadaTST (TBT_PRODUTO etc.) não são tocadas.
    - Recompila as views *_MV_* e lista as que ficarem inválidas.
*/
SET DEFINE OFF
SET SCAN OFF
SET SERVEROUTPUT ON SIZE UNLIMITED FORMAT WRAPPED
SET FEEDBACK OFF
SET ECHO OFF
SET VERIFY OFF
SET HEADING OFF
SET PAGESIZE 0
SET LINESIZE 32767
SET TRIMSPOOL ON
SET TRIMOUT ON

SPOOL C:\Developer\PegadaMV\Scripts\02_PEGADATST_TBT_MV_GERADO.sql

DECLARE
    TYPE t_nomes IS TABLE OF VARCHAR2(128) INDEX BY PLS_INTEGER;
    g_orig        t_nomes;      -- nome no PegadaMV (TBT_PRODUTO)
    g_novo        t_nomes;      -- nome no PegadaTST (TBT_MV_PRODUTO)
    g_lista_orig  VARCHAR2(32767);
    g_lista_novo  VARCHAR2(32767);
    g_qtd_views   PLS_INTEGER := 0;

    c_tab_tabela  CONSTANT VARCHAR2(30) := 'AFV_TABELA_SINCRONIZACAO_TBT';
    c_tab_campos  CONSTANT VARCHAR2(30) := 'AFV_CAMPOS_SINCRONIZACAO_TBT';
    c_max_linha   CONSTANT PLS_INTEGER  := 2000;
    -- schemas cujo prefixo é retirado das views/comandos (separar por | : 'AFV|OUTRO')
    c_schemas_remover CONSTANT VARCHAR2(200) := 'AFV';

    PROCEDURE p(p_texto VARCHAR2) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(p_texto);
    END;

    -- Imprime um CLOB linha a linha (DBMS_OUTPUT e o executor de script não gostam de linhas enormes).
    -- Linha acima de c_max_linha é quebrada no último espaço/vírgula antes do limite.
    PROCEDURE p_clob(p_texto CLOB) IS
        v_pos   PLS_INTEGER := 1;
        v_ini   PLS_INTEGER;
        v_len   PLS_INTEGER;
        v_nl    PLS_INTEGER;
        v_linha VARCHAR2(32767);
        v_corte PLS_INTEGER;
    BEGIN
        IF p_texto IS NULL THEN
            RETURN;
        END IF;
        v_len := DBMS_LOB.GETLENGTH(p_texto);
        WHILE v_pos <= v_len LOOP
            v_nl := DBMS_LOB.INSTR(p_texto, CHR(10), v_pos);
            IF v_nl = 0 THEN
                v_nl := v_len + 1;
            END IF;
            IF v_nl = v_pos THEN
                p('');                                   -- linha em branco
            ELSE
                v_ini := v_pos;
                WHILE v_ini < v_nl LOOP                  -- linha lida em pedaços de até 30000 caracteres
                    v_linha := DBMS_LOB.SUBSTR(p_texto, LEAST(30000, v_nl - v_ini), v_ini);
                    v_ini := v_ini + LENGTH(v_linha);
                    v_linha := REPLACE(v_linha, CHR(13));
                    WHILE LENGTH(v_linha) > c_max_linha LOOP
                        v_corte := GREATEST(INSTR(SUBSTR(v_linha, 1, c_max_linha), ' ', -1),
                                            INSTR(SUBSTR(v_linha, 1, c_max_linha), ',', -1));
                        IF v_corte <= 1 THEN
                            v_corte := c_max_linha;
                        END IF;
                        p(SUBSTR(v_linha, 1, v_corte));
                        v_linha := SUBSTR(v_linha, v_corte + 1);
                    END LOOP;
                    p(v_linha);
                END LOOP;
            END IF;
            v_pos := v_nl + 1;
        END LOOP;
    END;

    FUNCTION novo_nome(p_nome VARCHAR2) RETURN VARCHAR2 IS
        v_i PLS_INTEGER := INSTR(p_nome, '_');
    BEGIN
        -- TBT_PRODUTO -> TBT_MV_PRODUTO / AFV_FOTO_MARCA -> AFV_MV_FOTO_MARCA
        RETURN SUBSTR(p_nome, 1, v_i) || 'MV_' || SUBSTR(p_nome, v_i + 1);
    END;

    -- Troca, como palavra inteira, cada nome do PegadaMV pelo nome *_MV_ (TBT_PRODUTO não pega TBT_PRODUTO_NIVEL1).
    -- Nome qualificado por schema (AFV.TBT_PRODUTO) é tabela de outro schema, não a view do MV: não é renomeado,
    -- e o prefixo dos schemas de c_schemas_remover é retirado (no PegadaTST as tabelas estão no próprio schema).
    FUNCTION renomear(p_texto CLOB) RETURN CLOB IS
        v_texto CLOB := p_texto;
        c_marca CONSTANT VARCHAR2(1) := CHR(1);
    BEGIN
        IF p_texto IS NULL OR DBMS_LOB.GETLENGTH(p_texto) = 0 THEN
            RETURN p_texto;
        END IF;
        -- AFV.X / "AFV"."X" -> <marca>X (a marca impede a troca de nome logo abaixo)
        v_texto := REGEXP_REPLACE(v_texto, '(^|[^A-Za-z0-9_$#])"?(' || c_schemas_remover || ')"?\.', '\1' || c_marca, 1, 0, 'i');
        v_texto := REGEXP_REPLACE(v_texto, c_marca || '"([A-Z0-9_$#]+)"', c_marca || '\1');
        FOR i IN 1 .. g_orig.COUNT LOOP
            IF DBMS_LOB.INSTR(UPPER(v_texto), g_orig(i)) > 0 THEN
                -- 2 passadas: em "TBT_A,TBT_A" o separador consumido pela 1ª ocorrência esconde a 2ª
                FOR k IN 1 .. 2 LOOP
                    v_texto := REGEXP_REPLACE(v_texto,
                                              '(^|[^A-Za-z0-9_$#.' || c_marca || '])' || g_orig(i) || '($|[^A-Za-z0-9_$#])',
                                              '\1' || g_novo(i) || '\2', 1, 0, 'i');
                END LOOP;
            END IF;
        END LOOP;
        RETURN REPLACE(v_texto, c_marca);
    END;

    -- Literal SQL de um texto, em pedaços curtos ('abc' || CHR(10) || 'def'), sem quebrar linha dentro de aspas.
    FUNCTION literal(p_texto CLOB, p_eh_clob BOOLEAN) RETURN CLOB IS
        v_ret   CLOB;
        v_len   PLS_INTEGER;
        v_pos   PLS_INTEGER := 1;
        v_parte VARCHAR2(32767);
        c_tam   CONSTANT PLS_INTEGER := 700;
    BEGIN
        IF p_texto IS NULL OR DBMS_LOB.GETLENGTH(p_texto) = 0 THEN
            RETURN 'NULL';
        END IF;
        v_len := DBMS_LOB.GETLENGTH(p_texto);
        WHILE v_pos <= v_len LOOP
            v_parte := DBMS_LOB.SUBSTR(p_texto, c_tam, v_pos);
            v_pos := v_pos + c_tam;
            v_parte := '''' || REPLACE(v_parte, '''', '''''') || '''';
            v_parte := REPLACE(v_parte, CHR(13), ''' || CHR(13) || ''');
            v_parte := REPLACE(v_parte, CHR(10), ''' || CHR(10)' || CHR(10) || '  || ''');
            IF p_eh_clob THEN
                v_parte := 'TO_CLOB(' || v_parte || ')';
            END IF;
            IF v_ret IS NULL THEN
                v_ret := v_parte;
            ELSE
                v_ret := v_ret || CHR(10) || '  || ' || v_parte;
            END IF;
        END LOOP;
        RETURN v_ret;
    END;

    -- Gera DELETE + INSERT das linhas da carga (qualquer estrutura de colunas, via DBMS_SQL).
    PROCEDURE exportar_linhas(p_tabela VARCHAR2) IS
        v_cur   INTEGER;
        v_qtd   INTEGER;
        v_desc  DBMS_SQL.DESC_TAB2;
        v_vc    VARCHAR2(32767);
        v_num   NUMBER;
        v_dt    DATE;
        v_ts    TIMESTAMP(9);
        v_cl    CLOB;
        v_cols  VARCHAR2(32767);
        v_vals  CLOB;
        v_val   CLOB;
        v_ign   INTEGER;
        v_linhas PLS_INTEGER := 0;
    BEGIN
        v_cur := DBMS_SQL.OPEN_CURSOR;
        DBMS_SQL.PARSE(v_cur,
            'SELECT * FROM ' || p_tabela || ' WHERE UPPER(NOMETABELA) IN (' || g_lista_orig || ') ORDER BY NOMETABELA',
            DBMS_SQL.NATIVE);
        DBMS_SQL.DESCRIBE_COLUMNS2(v_cur, v_qtd, v_desc);

        FOR i IN 1 .. v_qtd LOOP
            CASE v_desc(i).col_type
                WHEN 2   THEN DBMS_SQL.DEFINE_COLUMN(v_cur, i, v_num);
                WHEN 12  THEN DBMS_SQL.DEFINE_COLUMN(v_cur, i, v_dt);
                WHEN 180 THEN DBMS_SQL.DEFINE_COLUMN(v_cur, i, v_ts);
                WHEN 112 THEN DBMS_SQL.DEFINE_COLUMN(v_cur, i, v_cl);
                WHEN 1   THEN DBMS_SQL.DEFINE_COLUMN(v_cur, i, v_vc, 32767);
                WHEN 96  THEN DBMS_SQL.DEFINE_COLUMN(v_cur, i, v_vc, 32767);
                ELSE
                    p('-- ATENCAO: coluna ' || p_tabela || '.' || v_desc(i).col_name || ' (tipo ' || v_desc(i).col_type || ') nao exportada.');
            END CASE;
            IF v_desc(i).col_type IN (1, 2, 12, 96, 112, 180) THEN
                v_cols := v_cols || CASE WHEN v_cols IS NOT NULL THEN ', ' END || '"' || v_desc(i).col_name || '"';
            END IF;
        END LOOP;

        v_ign := DBMS_SQL.EXECUTE(v_cur);
        WHILE DBMS_SQL.FETCH_ROWS(v_cur) > 0 LOOP
            v_vals := NULL;
            FOR i IN 1 .. v_qtd LOOP
                v_val := NULL;
                CASE v_desc(i).col_type
                    WHEN 2 THEN
                        DBMS_SQL.COLUMN_VALUE(v_cur, i, v_num);
                        v_val := NVL(TO_CHAR(v_num, 'TM9', 'NLS_NUMERIC_CHARACTERS=''.,'''), 'NULL');
                    WHEN 12 THEN
                        DBMS_SQL.COLUMN_VALUE(v_cur, i, v_dt);
                        v_val := CASE WHEN v_dt IS NULL THEN 'NULL'
                                      ELSE 'TO_DATE(''' || TO_CHAR(v_dt, 'YYYY-MM-DD HH24:MI:SS') || ''', ''YYYY-MM-DD HH24:MI:SS'')' END;
                    WHEN 180 THEN
                        DBMS_SQL.COLUMN_VALUE(v_cur, i, v_ts);
                        v_val := CASE WHEN v_ts IS NULL THEN 'NULL'
                                      ELSE 'TO_TIMESTAMP(''' || TO_CHAR(v_ts, 'YYYY-MM-DD HH24:MI:SS.FF6') || ''', ''YYYY-MM-DD HH24:MI:SS.FF6'')' END;
                    WHEN 112 THEN
                        DBMS_SQL.COLUMN_VALUE(v_cur, i, v_cl);
                        v_val := literal(renomear(v_cl), TRUE);
                    WHEN 1 THEN
                        DBMS_SQL.COLUMN_VALUE(v_cur, i, v_vc);
                        IF UPPER(v_desc(i).col_name) = 'NOMETABELACLIENTE' THEN
                            v_val := literal(v_vc, FALSE);            -- nome local no app: não muda
                        ELSE
                            v_val := literal(renomear(v_vc), FALSE);
                        END IF;
                    WHEN 96 THEN
                        DBMS_SQL.COLUMN_VALUE(v_cur, i, v_vc);
                        v_val := literal(v_vc, FALSE);
                    ELSE
                        NULL;
                END CASE;
                IF v_val IS NOT NULL THEN
                    IF v_vals IS NULL THEN
                        v_vals := v_val;
                    ELSE
                        v_vals := v_vals || ',' || CHR(10) || '  ' || v_val;
                    END IF;
                END IF;
            END LOOP;
            p('INSERT INTO ' || p_tabela || ' (' || v_cols || ')');
            p('VALUES (');
            p_clob('  ' || v_vals);
            p(');');
            v_linhas := v_linhas + 1;
        END LOOP;
        DBMS_SQL.CLOSE_CURSOR(v_cur);
        p('-- ' || v_linhas || ' linha(s) em ' || p_tabela);
        p('');
    EXCEPTION
        WHEN OTHERS THEN
            IF DBMS_SQL.IS_OPEN(v_cur) THEN
                DBMS_SQL.CLOSE_CURSOR(v_cur);
            END IF;
            RAISE;
    END;

    FUNCTION ddl_view(p_nome VARCHAR2) RETURN CLOB IS
        v_ddl CLOB;
    BEGIN
        v_ddl := DBMS_METADATA.GET_DDL('VIEW', p_nome);
        -- sem o schema do MV: o objeto é criado no schema conectado (PegadaTST)
        v_ddl := REPLACE(v_ddl, '"' || USER || '".', '');
        -- cabeçalho padrão: FORCE (cria mesmo fora de ordem de dependência), sem EDITIONABLE
        v_ddl := REGEXP_REPLACE(v_ddl,
                    '^\s*CREATE\s+OR\s+REPLACE\s+((NO\s+)?FORCE\s+)?((NON)?EDITIONABLE\s+)?VIEW',
                    'CREATE OR REPLACE FORCE VIEW', 1, 1, 'i');
        -- cláusulas de versões novas que o PegadaTST pode não aceitar
        v_ddl := REGEXP_REPLACE(v_ddl, '\s+DEFAULT\s+COLLATION\s+"?[A-Z_]+"?', '', 1, 0, 'i');
        RETURN renomear(v_ddl);
    END;

BEGIN
    DBMS_METADATA.SET_TRANSFORM_PARAM(DBMS_METADATA.SESSION_TRANSFORM, 'SQLTERMINATOR', FALSE);
    DBMS_METADATA.SET_TRANSFORM_PARAM(DBMS_METADATA.SESSION_TRANSFORM, 'PRETTY', TRUE);

    -- Views a replicar: todas as TBT_* e as AFV_* que fazem parte da carga
    FOR r IN (SELECT v.view_name
                FROM user_views v
               WHERE v.view_name LIKE 'TBT\_%' ESCAPE '\'
                 AND v.view_name NOT LIKE 'TBT\_MV\_%' ESCAPE '\'
              UNION
              SELECT v.view_name
                FROM user_views v
               WHERE v.view_name LIKE 'AFV\_%' ESCAPE '\'
                 AND EXISTS (SELECT 1 FROM afv_tabela_sincronizacao_tbt t WHERE UPPER(t.nometabela) = v.view_name)
               ORDER BY 1)
    LOOP
        g_orig(g_orig.COUNT + 1) := r.view_name;
        g_novo(g_novo.COUNT + 1) := novo_nome(r.view_name);
        g_lista_orig := g_lista_orig || CASE WHEN g_lista_orig IS NOT NULL THEN ', ' END || '''' || r.view_name || '''';
        g_lista_novo := g_lista_novo || CASE WHEN g_lista_novo IS NOT NULL THEN ', ' || CHR(10) || '  ' END || '''' || novo_nome(r.view_name) || '''';
    END LOOP;

    p('/*');
    p('  SCRIPT GERADO A PARTIR DO PegadaMV (' || USER || ') EM ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS'));
    p('  EXECUTAR COMO SCRIPT (F5) CONECTADO NO PegadaTST.');
    p('  Views replicadas: ' || g_orig.COUNT);
    p('*/');
    p('SET DEFINE OFF');
    p('SET SCAN OFF');
    p('SET SQLBLANKLINES ON');
    p('SET SERVEROUTPUT ON');
    p('');

    -- Linhas da carga que não serão replicadas (não são views do MV): decidir manualmente
    FOR r IN (SELECT t.nometabela
                FROM afv_tabela_sincronizacao_tbt t
               WHERE NOT EXISTS (SELECT 1 FROM user_views v WHERE v.view_name = UPPER(t.nometabela)
                                    AND (v.view_name LIKE 'TBT\_%' ESCAPE '\' OR v.view_name LIKE 'AFV\_%' ESCAPE '\'))
               ORDER BY 1)
    LOOP
        p('-- ATENCAO: ' || r.nometabela || ' esta na carga do MV mas nao e view TBT_/AFV_ do PegadaMV: NAO replicada.');
    END LOOP;
    FOR r IN (SELECT v.view_name
                FROM user_views v
               WHERE v.view_name NOT LIKE 'TBT\_%' ESCAPE '\'
                 AND NOT EXISTS (SELECT 1 FROM afv_tabela_sincronizacao_tbt t WHERE UPPER(t.nometabela) = v.view_name)
               ORDER BY 1)
    LOOP
        p('-- ATENCAO: view ' || r.view_name || ' nao faz parte da carga: NAO replicada.');
    END LOOP;
    p('');

    p('------------------------------------------------------------------------------------------------');
    p('-- 1) VIEWS *_MV_*');
    p('------------------------------------------------------------------------------------------------');
    FOR i IN 1 .. g_orig.COUNT LOOP
        p('');
        p('-- ' || g_orig(i) || ' -> ' || g_novo(i));
        p_clob(ddl_view(g_orig(i)));
        p('/');
        g_qtd_views := g_qtd_views + 1;
    END LOOP;
    p('');

    p('------------------------------------------------------------------------------------------------');
    p('-- 2) CARGA DE SINCRONIZACAO (somente as linhas *_MV_*; as linhas que ja existem no PegadaTST ficam como estao)');
    p('------------------------------------------------------------------------------------------------');
    p('DELETE FROM ' || c_tab_campos || ' WHERE UPPER(NOMETABELA) IN (');
    p('  ' || g_lista_novo || ');');
    p('DELETE FROM ' || c_tab_tabela || ' WHERE UPPER(NOMETABELA) IN (');
    p('  ' || g_lista_novo || ');');
    p('');
    exportar_linhas(c_tab_tabela);
    exportar_linhas(c_tab_campos);
    p('COMMIT;');
    p('');

    p('------------------------------------------------------------------------------------------------');
    p('-- 3) RECOMPILA AS VIEWS *_MV_* E LISTA AS INVALIDAS');
    p('------------------------------------------------------------------------------------------------');
    p('BEGIN');
    p('  FOR k IN 1 .. 3 LOOP');
    p('    FOR v IN (SELECT object_name FROM user_objects');
    p('               WHERE object_type = ''VIEW'' AND status = ''INVALID''');
    p('                 AND (object_name LIKE ''TBT\_MV\_%'' ESCAPE ''\'' OR object_name LIKE ''AFV\_MV\_%'' ESCAPE ''\''))');
    p('    LOOP');
    p('      BEGIN');
    p('        EXECUTE IMMEDIATE ''ALTER VIEW "'' || v.object_name || ''" COMPILE'';');
    p('      EXCEPTION WHEN OTHERS THEN NULL;');
    p('      END;');
    p('    END LOOP;');
    p('  END LOOP;');
    p('  FOR v IN (SELECT o.object_name,');
    p('                   (SELECT MIN(e.text) FROM user_errors e WHERE e.name = o.object_name AND e.type = ''VIEW'') AS erro');
    p('              FROM user_objects o');
    p('             WHERE o.object_type = ''VIEW'' AND o.status = ''INVALID''');
    p('               AND (o.object_name LIKE ''TBT\_MV\_%'' ESCAPE ''\'' OR o.object_name LIKE ''AFV\_MV\_%'' ESCAPE ''\''))');
    p('  LOOP');
    p('    DBMS_OUTPUT.PUT_LINE(''VIEW INVALIDA: '' || v.object_name || '' - '' || v.erro);');
    p('  END LOOP;');
    p('END;');
    p('/');
END;
/

SPOOL OFF
