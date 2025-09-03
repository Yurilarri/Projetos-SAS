
/*  ===================================================================
	
	ALUNO- YURI LARRI DE CASTRO SOUSA

	ESTUDANTE DA UNIVERSIDADE FBUNI(FARIS BRITO UNIVERSIDADE)

======================================================================= */

/*5.3 Agora, vamos explorar o arquivo “ed_enem_2024_participantes”,
desenvolvendo um programa para: (Programa 05)
5.3.1 Calcule a Distribuição de Frequência das Variáveis a seguir, incluindo o
gráfico de barras simples e acumulado.
• “Nome da UF onde o candidato fez a prova”
• Faixa Etária
• Sexo
• Cor e Raça
5.3.2 Calcule a Distribuição de Frequência Cruzada das Variáveis, NÃO inclua os
gráficos.
• “Nome da UF onde o candidato fez a prova” por Sexo
• Sexo por Cor e Raça
• Cor e Raça por Faixa Etária*/

libname DataIESB postgres
    server='bigdata.dataiesb.com'
    port=5432
    user=data_iesb
    password=iesb
    database=iesb
    schema=public
    access=readonly;
Run;

/* 5.3.1 Calcule a Distribuição de Frequência das Variáveis a seguir, incluindo o
gráfico de barras simples e acumulado.*/


proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    tables nome_uf_prova / out=frequencia_uf;
	label nome_uf_prova="Candidatos por UF da Prova";
run;

proc sgplot data=frequencia_uf;
    vbar nome_uf_prova / response=count datalabel;
    xaxis label="5.3.1 UF";
    yaxis label="Quantidade de Candidatos";
    title "Distribuição por UF onde o candidato fez a prova";
run;

data acumulada_uf;
    set frequencia_uf;
    retain acumulado 0;
    acumulado + count;
run;

proc sgplot data=acumulada_uf;
    vbar nome_uf_prova / response=acumulado datalabel;
    title "Distribuição Acumulada por UF";
run;

/* Distribuição por Faixa Etária */


proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
	tables tp_faixa_etaria / out=frequencia_faixa;
	label tp_faixa_etaria='Faixeitaria por idade';
run;

proc sgplot data=frequencia_faixa;
	vbar tp_faixa_etaria / response=count datalabel;
	xaxis label="Faixa Etária";
    yaxis label="Quantidade";
    title "Distribuição por Faixa Etária";
run;

data acumulado_faixa;
	set frequencia_faixa;
	retain acumulado 0;
	acumulado + count;
run;	

proc sgplot data=ACUMULADO_FAIXA;
    vbar tp_faixa_etaria / response=acumulado datalabel;
    title "Distribuição Acumulada por Faixa Etária";
run;


/*====================================================================== 

				Distribuição por sexo 

====================================================================== */
proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
	table tp_sexo / out=frequencia_sexo;
	label tp_sexo= 'Distribuição por Sexo ';
RUN;

proc sgplot data=frequencia_sexo;
	vbar tp_SEXO / response=count datalabel;
	xaxis label="Sexo";
    yaxis label="Quantidade";
    title "Distribuição por Sexo";
run;

data acumulado_SEXO;
	set frequencia_sexo;
	retain acumulado 0;
	acumulado + count;
run;
	
proc sgplot data=ACUMULADO_SEXO;
    vbar tp_sexo / response=acumulado datalabel;
    title "Distribuição Acumulada por Faixa Etária";
run;


/*====================================================================== 

		Distribuição  por Cor e Raça 

=========================================================================*/

proc freq data=DATAIESB.ED_ENEM_2024_PARTICIPANTES;
	table tp_cor_raca/ out=frequencia_cor_raca;
	label tp_cor_raca= 'Distribuição por Cor e Raça ';
RUN;

proc sgplot data=frequencia_cor_raca;
	vbar tp_cor_raca / response=count datalabel;
 	xaxis label="Cor/Raça";
    yaxis label="Quantidade";
    title "Distribuição por Cor/Raça";
run;

data acumulado_cor_raca;
	set frequencia_cor_raca;
	retain acumulado 0;
	acumulado + count;
run;

proc sgplot data=ACUMULADO_cor_raca;
    vbar tp_cor_raca / response=acumulado datalabel;
    title "Distribuição Acumulada por cor e raça";
run;


/*===============================================================================

5.3.2 Calcule a Distribuição de Frequência Cruzada das Variáveis, NÃO inclua os
gráficos.
• “Nome da UF onde o candidato fez a prova” por Sexo
• Sexo por Cor e Raça
• Cor e Raça por Faixa Etária


===============================================================================*/

/* Criar uma cópia dos dados com os labels aplicados */
data participantes_rotulados;
    set DATAIESB.ED_ENEM_2024_PARTICIPANTES;
    label tp_faixa_etaria = 'Faixa Etária'
          tp_sexo = 'Tipos de Sexo'
          tp_cor_raca = 'Cor/Raça';
run;

/*
    Nome da UF onde o candidato fez a prova por Sexo
*/
proc freq data=participantes_rotulados;
    tables nome_uf_prova * tp_sexo / nopercent norow nocol;
    title 'Distribuição Cruzada: UF da Prova x Sexo';
run;

/*
    Sexo por Cor e Raça
*/
proc freq data=participantes_rotulados;
    tables tp_sexo * tp_cor_raca / nopercent norow nocol;
    title 'Distribuição Cruzada: Sexo x Cor/Raça';
run;

/*
    Cor e Raça por Faixa Etária
*/
proc freq data=participantes_rotulados;
    tables tp_cor_raca * tp_faixa_etaria / nopercent norow nocol;
    title 'Distribuição Cruzada: Cor/Raça x Faixa Etária';
run;





