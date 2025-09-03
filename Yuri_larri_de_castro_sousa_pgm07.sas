/*
6.Trabalhando no SAS Workbench
6.1 Carga e dados e acesso ao projeto Big Data-IESB (Programa 07)
6.1.1 Crie a pasta Dados em seu MyFolder.
6.1.2 Crie a pasta Programas em seu MyFolder.
6.1.3 Faça o upload do arquivo “Enem_2024_Amostra_Perfeita.xlsx” para a
pasta Dados.
6.1.4 Crie a Library Dados_01 referenciando a pasta Dados.
6.1.5 Importe o arquivo “Enem_2024_Amostra_Perfeita.xlsx” usando a
library Dados_01.
6.1.6 Execute a Proc Contents para o arquivo Importado.
6.1.7 Crie a Library DataIesb usando estes parâmetros para conexão:
server='bigdata.dataiesb.com'
port=5432
user=data_iesb
password=iesb
database=iesb
schema=public;
6.1.8 Execute a Proc Contents para as seguintes tabelas do Banco de Dados:
• CENSO_2022_MUNICIPIO_SEXO_IDADE
• DATAIESB.ED_ENEM_2024_RESULTADOS
• DATAIESB.ED_ENEM_2024_RESULTADOS_AMOS_PER
• DATAIESB.ED_ENEM_2024_PARTICIPANTES */


/* 6.1.4 Crie a Library Dados_01 referenciando a pasta Dados */
libname Dados_01 '/workspaces/myfolder/Dados';
run;

/* 6.1.5 Importar o arquivo Excel para uma tabela SAS */
proc import datafile='/workspaces/myfolder/Dados/dados/Enem_2024_Amostra_Perfeita.xlsx'
    out=Dados_01.Enem_2024_Amostra_Perfeita
    dbms=xlsx
    replace;
run;

/* 6.1.6 Executar Proc Contents para o arquivo importado */
proc contents data=DADOS_01.ENEM_2024_AMOSTRA_PERFEITA;
run;

/* 6.1.7 Criar a Library DataIesb para conexão Postgres */
libname DataIesb postgres 
    server='bigdata.dataiesb.com'
    port=5432 
    user='data_iesb' 
    password='iesb' 
    database='iesb' 
    schema='public';
run;

/* 6.1.8 Executar Proc Contents para as tabelas do Banco de Dados */
/* Atenção para não colocar espaço entre o nome do schema e a tabela */
proc contents data=DataIesb.CENSO_2022_MUNICIPIO_SEXO_IDADE;
run;

proc contents data=DataIesb.ED_ENEM_2024_RESULTADOS;
run;

proc contents data=DataIesb.ED_ENEM_2024_RESULTADOS_AMOS_PER;
run;

proc contents data=DataIesb.ED_ENEM_2024_PARTICIPANTES;
run;