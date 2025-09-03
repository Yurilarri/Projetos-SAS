/* -------------------------------------------------------------
   PROGRAMA 06 - ANÁLISE SEPARADA DOS BANCOS PARTICIPANTES E RESULTADOS
   Autor: Yuri
   Objetivo: Fazer análise sociodemográfica e de desempenho
-------------------------------------------------------------- */

/* ===== PARTE 1 - ANÁLISE SOCIODEMOGRÁFICA (com o banco PARTICIPANTES) ===== */

libname DataIesb postgres 
    server='bigdata.dataiesb.com'
    port=5432 
    user=data_iesb 
    password=iesb 
    database=iesb 
    schema=public;
Run;

/* Frequência simples da variável TP_SEXO (Sexo) */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables TP_SEXO;
    title 'Distribuição de Frequência - Sexo';
run;

/* Frequência simples da variável TP_COR_RACA (Cor/Raça) */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables TP_COR_RACA;
    title 'Distribuição de Frequência - Cor/Raça';
run;

/* Frequência cruzada entre Sexo e Cor/Raça */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables TP_SEXO * TP_COR_RACA / nopercent norow nocol;
    label TP_COR_RACA = 'Cor/Raça';
    label TP_SEXO = 'Sexo';
    title 'Distribuição Cruzada: Sexo x Cor/Raça';
run;

/* Frequência cruzada entre Cor/Raça e Faixa Etária */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables TP_COR_RACA * TP_FAIXA_ETARIA / nopercent norow nocol;
    label TP_COR_RACA = 'Cor/Raça';
    label TP_FAIXA_ETARIA = 'Faixa Etária';
    title 'Distribuição Cruzada: Cor/Raça x Faixa Etária';
run;


/* ===== PARTE 2 - ANÁLISE DE DESEMPENHO (com o banco RESULTADOS) ===== */

/* Criação de um novo dataset filtrando as notas de Ciências Humanas acima de 600,
   formatando as variáveis e calculando a média de exatas */
data RESULTADOS_FILTRADOS;
    set DATAIESB.ED_ENEM_2024_RESULTADOS;

    /* Filtro: apenas participantes com nota > 600 em Ciências Humanas */
    if NOTA_CH_CIENCIAS_HUMANAS > 600;

    /* Cálculo da média entre Matemática e Ciências da Natureza */
    Nota_Media_Exatas = (NOTA_MT_MATEMATICA + NOTA_CN_CIENCIAS_NATUREZA) / 2;

    /* Formatação das notas:
       - NOTA_MEDIA_5_NOTAS com 1 casa decimal
       - Demais notas com valor inteiro (sem casas decimais) */
    format NOTA_MEDIA_5_NOTAS 8.1;
    format 
        NOTA_MT_MATEMATICA 
        NOTA_CN_CIENCIAS_NATUREZA 
        NOTA_CH_CIENCIAS_HUMANAS 
        NOTA_LC_LINGUAGENS_CODIGOS 
        NOTA_REDACAO 8.0;

    /* Seleção de variáveis de interesse */
    keep 
        SG_UF_PROVA 
        NOTA_CN_CIENCIAS_NATUREZA 
        NOTA_CH_CIENCIAS_HUMANAS 
        NOTA_LC_LINGUAGENS_CODIGOS 
        NOTA_MT_MATEMATICA 
        NOTA_REDACAO 
        NOTA_MEDIA_5_NOTAS 
        Nota_Media_Exatas;
run;


/* ===== PARTE 3 - ANÁLISE ESTATÍSTICA E DISTRIBUIÇÃO DAS NOTAS ===== */

/* Geração de estatísticas descritivas + histograma para 3 variáveis:
   - nota_media_5_notas
   - Nota_Media_Exatas
   - nota_ch_ciencias_humanas */
proc univariate data=RESULTADOS_FILTRADOS;
    var NOTA_MEDIA_5_NOTAS Nota_Media_Exatas NOTA_CH_CIENCIAS_HUMANAS;
    histogram NOTA_MEDIA_5_NOTAS Nota_Media_Exatas NOTA_CH_CIENCIAS_HUMANAS;
    title 'Análise Estatística e Histograma das Notas';
run;


proc contents data=RESULTADOS_FILTRADOS;
run;



