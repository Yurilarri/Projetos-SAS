/*============================================================
 PROGRAMA 08 - ANÁLISE DO ENEM 2024 (SEM JUNÇÃO DE TABELAS)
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

/* Configuração para permitir visualização com grandes volumes de dados */
ods graphics / reset=all maxobs=5000000;
options nosource nonotes;

/* ===== Criar formatos para as variáveis categóricas ===== */
proc format;
    value $sexo_fmt
        'M' = 'Masculino'
        'F' = 'Feminino'
        other = 'Outro';
    value $uf_fmt
        'AC'='Acre' 'AL'='Alagoas' 'AP'='Amapá' 'AM'='Amazonas' 'BA'='Bahia'
        'CE'='Ceará' 'DF'='Distrito Federal' 'ES'='Espírito Santo' 'GO'='Goiás'
        'MA'='Maranhão' 'MT'='Mato Grosso' 'MS'='Mato Grosso do Sul' 'MG'='Minas Gerais'
        'PA'='Pará' 'PB'='Paraíba' 'PR'='Paraná' 'PE'='Pernambuco' 'PI'='Piauí'
        'RJ'='Rio de Janeiro' 'RN'='Rio Grande do Norte' 'RS'='Rio Grande do Sul'
        'RO'='Rondônia' 'RR'='Roraima' 'SC'='Santa Catarina' 'SP'='São Paulo'
        'SE'='Sergipe' 'TO'='Tocantins'
        other='Outro';
run;

/* ===== Visualização da estrutura das tabelas ===== */
proc contents data=DATAIESB.ED_ENEM_2024_RESULTADOS varnum;
    title "Estrutura da Tabela: RESULTADOS ENEM 2024";
run;

proc contents data=DATAIESB.ED_ENEM_2024_PARTICIPANTES varnum;
    title "Estrutura da Tabela: PARTICIPANTES ENEM 2024";
run;

/* ===== Resumo Estatístico Nacional - Notas do ENEM 2024 ===== */
proc means data=DATAIESB.ED_ENEM_2024_RESULTADOS n mean std min p25 median p75 max maxdec=1;
    var nota_mt_matematica 
        nota_cn_ciencias_da_natureza 
        nota_ch_ciencias_humanas 
        nota_lc_linguagens_e_codigos 
        nota_redacao;
    title "Resumo Estatístico Nacional - Notas do ENEM 2024";
run;

/* ===== Análise de Distribuição por UF ===== */
/* Tabela de frequência */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables sg_uf_prova / nocum nopercent;
    format sg_uf_prova $uf_fmt.;
    title "Distribuição de Participantes por UF - ENEM 2024";
run;

/* Gráfico otimizado - agregando dados antes */
proc sql;
    create table uf_counts as
    select sg_uf_prova, count(*) as count
    from DATAIESB.ED_ENEM_2024_PARTICIPANTES
    group by sg_uf_prova;
quit;

proc sgplot data=uf_counts;
    format sg_uf_prova $uf_fmt.;
    vbar sg_uf_prova / response=count datalabel datalabelattrs=(size=8);
    title "Participantes por UF - ENEM 2024";
    xaxis label="Unidade da Federação" display=(nolabel);
    yaxis label="Número de Participantes";
    xaxis fitpolicy=rotatethin;
run;

/* ===== Análise de Distribuição por Sexo ===== */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables tp_sexo / nocum nopercent;
    format tp_sexo $sexo_fmt.;
    title "Distribuição por Sexo - ENEM 2024";
run;

proc sql;
    create table sexo_counts as
    select tp_sexo,tp_cor_raca, count(*) as count
    from DATAIESB.ED_ENEM_2024_PARTICIPANTES
    group by tp_sexo, tp_cor_raca;
quit;

proc sgplot data=sexo_counts;
    vbar tp_sexo / response=count datalabel;
    label tp_cor_raca = 'Cores/Raça'
    title "Participantes por Sexo - ENEM 2024";
    xaxis label="Sexo";
    yaxis label="Número de Participantes";
run;

/* ===== Análise de Distribuição por Cor/Raça ===== */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables tp_cor_raca / nocum nopercent;
    title "Distribuição por Cor/Raça - ENEM 2024";
run;

proc sql;
    create table cor_raca_counts as
    select tp_cor_raca, count(*) as count
    from DATAIESB.ED_ENEM_2024_PARTICIPANTES
    group by tp_cor_raca;
quit;

proc sgplot data=cor_raca_counts;
    format tp_cor_raca;
    vbar tp_cor_raca / response=count datalabel;
    title "Participantes por Cor/Raça - ENEM 2024";
    xaxis label="Cor/Raça";
    yaxis label="Número de Participantes";
run;

/* ===== Visualização de Notas (usando amostra o total que o serviço workbeach aceita!!) ===== */
data notas_sample;
    set DATAIESB.ED_ENEM_2024_RESULTADOS (obs=2000000); /* Amostra menor para gráficos pois é oque o sistema aguenta
                                                           Apenas 2M de obs rodados ao mesmo tempo.    */
run;

/* Histograma das notas */
proc sgplot data=notas_sample;
    histogram nota_redacao / binwidth=20;
    density nota_redacao;
    title "Distribuição das Notas de Redação";
run;

/* Finaliza com reset das opções */
ods graphics / reset;
options source notes;












