/* -----------------------------------------------------------------------------------------
   Yuri larri de castro sousa - FBUNI
   ----------------------------------------------------------------------------------


/* -----------------------------------------------------------------------------------------
   Conexão com o SGBD PostgreSQL na Amazon - Projeto Big Data IESB
   ------------------------------------------------------------------------------------------- */
/* ---------------------------------------------------
   Criação da Library
   --------------------------------------------------- */
libname DataIESB postgres
    server='bigdata.dataiesb.com'
    port=5432
    user=data_iesb
    password=iesb
    database=iesb
    schema=public
    access=readonly;
Run;

/* -----------------------------------------------------------------------------------------
 VERIFICANDO AS CARACTERISTICAS  DAS TANLES SAS
   ---------------------------------------------------------------------------------- */

PROC CONTENTS DATA=Dados_04.Enem_2024_Amostra_Perfeita varnum;
RUN;

PROC CONTENTS DATA=Dados_04.SUS_PROD_AMB_2024_2025 varnum;
RUN;

PROC CONTENTS DATA=DataIESB.censo_2022_municipio_sexo_idade varnum;
RUN;

PROC CONTENTS DATA=DataIESB.ed_enem_2024_participantes varnum;
RUN;

PROC CONTENTS DATA=DataIESB.ed_enem_2024_resultados varnum;
RUN;

PROC CONTENTS DATA=DataIESB.municipio varnum;
RUN;

PROC CONTENTS DATA=DataIESB.unidade_federacao varnum;
RUN;

PROC CONTENTS DATA=DataIESB.regiao varnum;
RUN;

proc contents data=DATAIESB.EDUCACAO_BASICA varnum;
run;
