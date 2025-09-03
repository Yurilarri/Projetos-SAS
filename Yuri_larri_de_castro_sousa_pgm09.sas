/*============================================================
 PROGRAMA 09 - Utilizando as tabelas ED_ENEM_2024_RESULTADOS e
ED_ENEM_2024_PARTICIPANTES selecionando apenas a unidade da 
federação do seu curso (SP, RJ, DF,RS, CE, BA, ....).
 Autor: Yuri Larri de Castro Sousa
 Universidade: FBUNI (Farias Brito)
==============================================================*/

/* Conexão com o banco de dados PostgreSQL */
libname DataIesb postgres 
    server='bigdata.dataiesb.com'
    port=5432 
    user=data_iesb 
    password=iesb 
    database=iesb 
    schema=public;
run;

/* -----------------------------------------------------------
Selecionando Linhas e Colunas da tabela e gerando
o novo data set SAS.
-----------------------------------------------------------
*/

/* Novo Data Set ENEM_2024_RESULTADOS_CE */
proc sql;

create table dados_01.ENEM_2024_RESULTADOS_CE as     /* Definindo o novo data set SAS */

    select *

    from DATAIESB.ED_ENEM_2024_RESULTADOS
    where SG_UF_PROVA= 'CE';

quit;


/* Novo Data Set ENEM_2024_PARTICIPANTES_CE */
proc sql;
create table dados_01.ENEM_2024_PARTICIPANTES_CE as     /* Definindo o novo data set SAS */
    select *
    from DATAIESB.ED_ENEM_2024_PARTICIPANTES
    where SG_UF_PROVA= 'CE';
quit;


/* Análise Estatística com medidas de resumo e gráficos apropriados */

/* ------ 1. Estatísticas da Tabela ED_ENEM_2024_RESULTADOS_CE -------- */
TITLE "Resumo Estatístico das Notas - CE (RESULTADOS)";
PROC MEANS DATA=dados_01.ENEM_2024_RESULTADOS_CE N MEAN MEDIAN STD MIN MAX;
    VAR nota_mt_matematica
        nota_cn_ciencias_da_natureza
        nota_ch_ciencias_humanas
        nota_lc_linguagens_e_codigos
        nota_redacao
        nota_media_5_notas;
RUN;

TITLE "Resumo Estatístico das Notas por Município (RESULTADOS)";
PROC MEANS DATA=dados_01.ENEM_2024_RESULTADOS_CE N MEAN MEDIAN STD;
    CLASS no_municipio_Prova;
    VAR nota_media_5_notas;
RUN;

/* Criar tabela agregada com média da nota por municipio */
PROC SQL;
    CREATE TABLE dados_01.NOTA_MEDIA_CE AS
    SELECT no_municipio_Prova,
           MEAN(nota_media_5_notas) AS media_nota
    FROM dados_01.ENEM_2024_RESULTADOS_CE
    GROUP BY no_municipio_Prova;
QUIT;

/* Ordenar por nota média decrescente e manter só os 10 primeiros */
PROC SORT DATA=dados_01.NOTA_MEDIA_CE OUT=top10_municipios;
    BY DESCENDING media_nota;
RUN;

DATA top10_municipios;
    SET top10_municipios;
    IF _N_ <= 10;  /* Mantém apenas os 10 primeiros */
RUN;

TITLE "Top 10 Municípios com Maior Nota Média - ENEM 2024 (CE)";
PROC SGPLOT DATA=top10_municipios;
    VBAR no_municipio_prova / RESPONSE=media_nota DATALABEL CATEGORYORDER=RESPDESC;
    XAXIS LABEL="Município" FITPOLICY=STAGGER;
    YAXIS LABEL="Nota Média Geral";
RUN;



/*  2. Estatísticas da Tabela ED_ENEM_2024_PARTICIPANTES */

TITLE "Frequência por Sexo (PARTICIPANTES)";
PROC FREQ DATA=dados_01.ENEM_2024_PARTICIPANTES_CE;
    TABLES tp_sexo;
RUN;

TITLE "Frequência por Cor/Raça (PARTICIPANTES)";
PROC FREQ DATA=dados_01.ENEM_2024_PARTICIPANTES_CE;
    TABLES tp_cor_raca;
RUN;

TITLE "Frequência Cruzada: Sexo vs Cor/Raça (PARTICIPANTES)";
PROC FREQ DATA=dados_01.ENEM_2024_PARTICIPANTES_CE;
    TABLES tp_sexo * tp_cor_raca;
RUN;

TITLE "Distribuição de Participantes por Município CE (PARTICIPANTES)";
PROC FREQ DATA=dados_01.ENEM_2024_PARTICIPANTES_CE;
    TABLES no_municipio_Prova;
RUN;


/* Contar número de participantes por município */
PROC SQL;
    create TABLE dados_01.PARTICIPANTES_POR_MUN_CE AS
    SELECT 
        NO_MUNICIPIO_PROVA,
        COUNT(*) AS TOTAL_PARTICIPANTES
    FROM dados_01.ENEM_2024_PARTICIPANTES_CE
    GROUP BY NO_MUNICIPIO_PROVA;
QUIT;

/* Ordenar por total de participantes e manter os 10 maiores */
PROC SORT DATA=dados_01.PARTICIPANTES_POR_MUN_CE 
          OUT=TOP10_MUNICIPIOS_CE;
    BY DESCENDING TOTAL_PARTICIPANTES;
RUN;

DATA TOP10_MUNICIPIOS_CE;
    SET TOP10_MUNICIPIOS_CE;
    IF _N_ <= 10;
RUN;

/* Gráfico horizontal para melhor leitura */
TITLE "Top 10 Municípios com Mais Participantes - CE (ENEM 2024)";
PROC SGPLOT DATA=TOP10_MUNICIPIOS_CE;
    HBAR NO_MUNICIPIO_PROVA / RESPONSE=TOTAL_PARTICIPANTES 
                              DATALABEL CATEGORYORDER=RESPDESC;
    XAXIS LABEL="Total de Participantes";
    YAXIS LABEL="Município";
RUN;