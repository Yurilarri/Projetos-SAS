   
/* ---------------------------------------------------
   Criação da Library
5.1.1 Calcular a população do Brasil.
5.1.2 Calcular a população do Brasil por Região.
5.1.3 Calcular a população do Brasil por Unidade da Federação.
5.1.4 Calcular a população do Brasil por Sexo.
5.1.5 Calcular a população do Brasil por Idade.
1.1.1 Calcular a população do Brasil por Unidade da Federação*Sexo.
1.1.2 Calcular a população do Brasil por Unidade da Federação*Sexo*Idade.
1.1.3 Construir um gráfico, apresentando o total da população do Brasil por
Unidade da Federação.
1.1.4 Construir um Mapa do Brasil por Município, sendo a população o
tamanho da bola.
1.1.5 Sugira e construa mais 3 relatórios com esta base de dados.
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

/* 5.1.1 Calcular a população do Brasil.*/

proc means data=DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE sum maxdec=0;
	var total;
	title '5.1.1 - População Total do Brasil';
run;
/* 5.1.2 Calcular a população do Brasil por Região.============================*/


proc sort data=dataiesb.censo_2022_municipio_sexo_idade
		out=ordernados_regiao; 
	by nome_regiao;
run;
proc means data=ordernados_regiao sum maxdec=0;
    class nome_regiao;
 	VAR TOTAL;
    title "População Total por regiao - Censo 2022";
run;

/*5.1.3 Calcular a população do Brasil por Unidade da Federação.*/

PROC SORT DATA=DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE
	OUT=POPULACAO_FEDERACAO;
	BY sigla_UF;
RUN;
	
proc means data=DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE sum maxdec=0;
	class sigla_uf;
	var total;
	title '5.1.2 - População do Brasil por Região';
run;


/*5.1.4 Calcular a população do Brasil por Sexo.*/
proc sort data=dataiesb.censo_2022_municipio_sexo_idade
		out=ordernados_sexo; 
	by sexo;
run;

proc means data=DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE sum maxdec=0;
	class sexo;
	var total;
	 title '5.1.4 - População por Sexo';
run;

/*5.1.5 Calcular a população do Brasil por Idade.*/

proc freq data=DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE;
	tables (idade) / nocum  nopercent;
	weight total;
	title '5.1.5 - População por Idade';
run;

/*1.1.1 Calcular a população do Brasil por Unidade da Federação*Sexo.*/


proc summary data=DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE nway;
	class sigla_uf sexo;
	var total;
	output out=pop_uf_sexo sum=população;
run;

proc print data=pop_uf_sexo noobs;
	where sexo = 'Homens';
	var sigla_uf sexo população;
	format população 18.1;
	title '1.1.1 - População por UF e Sexo';
run;

proc print data=pop_uf_sexo noobs;
	where sexo = 'Mulheres';
	var sigla_uf sexo população;
	format população 18.1;
	title '1.1.1 - População por UF e Sexo';
run;

/*=========================================================================
 
1.1.2 Calcular a população do Brasil por Unidade da Federação*Sexo*Idade. 

========================================================================= */



data base_com_faixa;
	set DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE;
	select;
		when (idade <= 17)    faixa = '0-17';
		when (idade <= 30)   faixa = '18-30';
		when (idade <= 50)   faixa = '31-50';
		when (idade <= 70)   faixa = '51-70';
		when (idade < 100)   faixa = '70-99';
		otherwise           faixa = '100 ou mais';
	end;
run;

/* Agrupar por UF * Sexo * Faixa Etária */

proc summary data=base_com_faixa nway;
	class sigla_uf sexo faixa;
	var total;
	output out=pop_uf_sexo_faixa sum=pop;
run;

/*Imprimir com casas decimais */
proc print data=pop_uf_sexo_faixa noobs;
	where sexo = 'Homens';
	var sigla_uf sexo faixa pop;
	format pop 18.1;
	title '1.1.2 - População por UF, Sexo e Faixa Etária';
run;

proc print data=pop_uf_sexo_faixa noobs;
	where sexo = 'Mulheres';
	var sigla_uf sexo faixa pop;
	format pop 18.1;
	title '1.1.2 - População por UF, Sexo e Faixa Etária(idade)';
run;

/*=========================================================================

 1.1.3 Construir um gráfico, apresentando o total da população do Brasil por
Unidade da Federação.

=============================================================================*/

proc sql;
    create table populacao_por_uf as
    select 
        sigla_uf,
        nome_uf,
        sum(TOTAL) as populacao_total
    from DATAIESB.CENSO_2022_MUNICIPIO_SEXO_IDADE
    group by sigla_uf, nome_uf;
quit;

proc sgplot data=populacao_por_uf;
    vbar sigla_uf / response=populacao_total 
        datalabel 
        datalabelfitpolicy=none
        fillattrs=(color=steelblue);
    yaxis label="1.1.3 População Total";
    xaxis label="Unidade da Federação (UF)";
    title "População Total por UF - Censo 2022";
run;
/*=============================================================================

	1.1.4 Construir um Mapa do Brasil por Município, sendo a população o
tamanho da bola.

=============================================================================*/

PROC SQL; 
	CREATE TABLE populacao_por_MUNICIPIO as
    select 
	co_municipio,
	nome_regiao,
	nome_municipio,
	latitude,
	longitude,
	sum(total) as populacao_total
	from dataiesb.CENSO_2022_MUNICIPIO_SEXO_IDADE
	group by co_municipio, nome_regiao,nome_regiao, latitude, longitude;
 
quit;

proc sgmap plotdata=populacao_por_MUNICIPIO;
    openstreetmap;
    bubble x=longitude y=latitude size=populacao_total /
        datalabel=nome_municipio
        fillattrs=(color=blue)
        transparency=0.3;
    title " 1.1.4  População por Município - Censo 2022";
run;

ods graphics / reset;


/*========================================================================

	1.1.5 Sugira e construa mais 3 relatórios com esta base de dados.
	TODOS OS CODIGOS A MAIS EU PESQUISEI NOS FORUM DO SAS, PARA TER O MELHOR	
	RESULTADO E DE FORMA MAIS SIMPLES DE SE ENTENDER.

==========================================================================*/

/* Agrupa população por idade e sexo */
proc sql;
    create table faixa_idade_sexo as
    select 
        idade,          /* Faixa etária */
        sexo,           /* Sexo (M/F) */
        sum(total) as populacao  /* Soma da população */
    from dataiesb.CENSO_2022_MUNICIPIO_SEXO_IDADE
    group by idade, sexo
    order by idade, sexo;
quit;

/* Gráfico de barras agrupadas: população por idade e sexo */
proc sgplot data=faixa_idade_sexo;
    vbar idade / response=populacao 
        group=sexo 
        groupdisplay=cluster 
        datalabel 
        datalabelfitpolicy=none;
    xaxis label="Faixa Etária" values=(0 to 90 by 5);
    yaxis label="População";
    title "Distribuição da População por Faixa Etária e Sexo";
run;


/* =============================================================================
   Este código gera um gráfico de barras verticais com a população total por região do Brasil,
   utilizando dados agregados do Censo 2022.

   A tabela 'faixa_total_RG' é criada via PROC SQL, somando a população total por 'nome_regiao'.
   O gráfico utiliza PROC SGPLOT com VBAR para comparar visualmente as regiões.
   A variável 'populacao_total' determina o tamanho das barras, e 'nome_regiao' define o eixo X.
   O datalabel exibe os valores nas barras. Os eixos e o título são personalizados
   para melhor compreensão da visualização.
=============================================================================*/

proc sql;
	create table faixa_total_RG as
	select 
		nome_regiao,
		sum(total) as populacao_total
 	from dataiesb.CENSO_2022_MUNICIPIO_SEXO_IDADE
	group by  nome_regiao
	order by  populacao_total desc;
quit;

proc sgplot data=faixa_total_RG;
    vbar nome_regiao / response=populacao_total 
        group=nome_regiao 
        groupdisplay=cluster 
        datalabel 
        datalabelfitpolicy=none;
    xaxis label="Faixa Etária";
    yaxis label="População por Região";
    title "Distribuição da População por Região";
run;
/* =============================================================================
   Este código gera um gráfico de barras horizontais com os 10 municípios mais populosos do Brasil,
   usando dados agregados do Censo 2022.

   Utiliza PROC SGPLOT com HBAR(para colocar em horizontal) para facilitar a leitura dos nomes dos municípios.
   A variável 'populacao_total' define o tamanho das barras e 'nome_municipio' as categorias no eixo Y.
   O datalabel exibe os valores nas barras. O título e os rótulos dos eixos foram personalizados
   para tornar o gráfico mais claro e informativo.
=============================================================================*/
proc sql;
    create table populacao_por_municipio as
    select 
        nome_municipio,             /* Nome do município */
        sum(total) as populacao_total  /* População total */
    from dataiesb.CENSO_2022_MUNICIPIO_SEXO_IDADE
    group by nome_municipio
    order by populacao_total desc;
quit;

/* 	 =============================================================================
										AVISO

  	professor sergio, estar apenas dando um aviso por conta q eu quis testar apenas com 10 minucipios e eu sei q tem mais do q isso
	e fui pesquisar e o erro mostra q é por conta disso.

      =============================================================================*/
proc sql outobs=10;
	select * from populacao_por_municipio;
quit;

proc sgplot data=populacao_por_municipio(obs=10);
    hbar nome_municipio / response=populacao_total 
        datalabel 
        datalabelfitpolicy=none;
    xaxis label="População Total";
    yaxis label="Município";
    title "Top 10 Municípios Mais Populosos - Censo 2022";
run;






















