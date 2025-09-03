/* ===================================================================
	
	ALUNO: YURI LARRI DE CASTRO SOUSA
	UNIVERSIDADE: FBUNI (FARIS BRITO UNIVERSIDADE)
	PROJETO: ANÁLISE DOS DADOS AMBULATORIAIS DO SUS E AMOSTRA ENEM 2024

======================================================================= */

/* ===============================
   1. DEFINIÇÃO DE BIBLIOTECA E ARQUIVOS
   =============================== */

/* Cria uma biblioteca (libref) chamada DADOS_04 que aponta para o diretório onde os datasets SAS serão salvos */
libname DADOS_04 '/export/viya/homes/2510349@aluno.fbuni.edu.br/SAS Programa júnior/Dados_04';
run;

/* Define um apelido (filename) para o arquivo CSV com codificação adequada para acentuação */
filename Dados_04 "/export/viya/homes/2510349@aluno.fbuni.edu.br/SAS Programa júnior/Dados_04/SUS_PROD_AMB_2024_2025.csv" 
encoding='windows-1252';

/* ===============================
   2. IMPORTAÇÃO DOS DADOS
   =============================== */

/* Importa o arquivo CSV do SUS para o SAS, salvando na biblioteca DADOS_04 */
proc import datafile=Dados_04
    out=Dados_04.SUS_PROD_AMB_2024_2025
    dbms=csv
    replace;
    delimiter=';';          /* Define o delimitador como ponto e vírgula */
    getnames=yes;           /* Considera a primeira linha como nomes das variáveis */
    guessingrows=max;       /* Analisa todas as linhas para identificar o tipo de cada variável */
run;

/* ===============================
   3. MAPA COM BOLHAS GEOGRÁFICAS
   =============================== */

/* Ativa os gráficos e define tamanho da imagem */
ods graphics / reset width=6.4in height=4.8in;

/* Cria um mapa com bolhas no local dos municípios usando latitude/longitude e o valor total como tamanho */
proc sgmap plotdata=DADOS_04.SUS_PROD_AMBULATORIAL_TRD;
	openstreetmap;                    /* Utiliza o fundo de mapa OpenStreetMap */
	bubble x=LONGITUDE y=LATITUDE size=VL_Total; /* Coordenadas geográficas e variável de tamanho da bolha */
run;

/* ===============================
   4. ATRIBUIÇÃO DE LABELS (DESCRIÇÕES) ÀS VARIÁVEIS
   =============================== */

/* Cria uma nova tabela SAS com rótulos descritivos para facilitar interpretação posterior */
Data DADOS_04.SUS_PROD_AMBULATORIAL_TRD;
     Set DADOS_04.SUS_PROD_AMB_2024_2025;

	/* Labels das variáveis de localização e identificação */
	 Label
       Ano_Producao_Ambulatorial = 'Ano do Atendimento Ambulatorial'
       Mes_Producao_Ambulatorial = 'Mês do Atendimento Ambulatorial'
	   Municipio_Codigo_com_dv   = 'Código do Município com DV' 
       Municipio_Codigo          = 'Código do Município'
	   Municipio_nome            = 'Nome do Município'
       UF_Codigo                 = 'Código da Unidade da Federação' 
       UF_Sigla                  = 'Sigla da Unidade da Federação' 
       UF_Nome                   = 'Nome da Unidade da Federação' 
       Municipio_Capital         = 'Município é a Capital da Unidade da Federação?'  
       Regiao_Codigo             = 'Código da Região'  
       Regiao_Nome               = 'Nome da Região'  

	/* Labels das variáveis de quantidade de procedimentos */
       QTD_01 = '01 Quantidade de Ações de Promoção e Prevenção em Saúde'  
       QTD_02 = '02 Quantidade de Procedimentos com Finalidade Diagnóstica'
       QTD_03 = '03 Quantidade de Procedimentos Clínicos' 
       QTD_04 = '04 Quantidade de Procedimentos Cirúrgicos'
       QTD_05 = '05 Quantidade de Transplantes de Órgãos, Tecidos e Células'
       QTD_06 = '06 Quantidade de Medicamentos'  
       QTD_07 = '07 Quantidade de Órteses, Próteses e Materiais Especiais' 
       QTD_08 = '08 Quantidade de Ações Complementares da Atenção à Saúde'
       QTD_09 = '09 Quantidade de Cuidados Integrados à Saúde' 
       QTD_Total = '10 Quantidade Total de Procedimentos' 

	/* Labels das variáveis de valores financeiros */
       VL_01 = '01 Valor das Ações de Promoção e Prevenção em Saúde (R$)'  
       VL_02 = '02 Valor dos Procedimentos Diagnósticos (R$)'
       VL_03 = '03 Valor dos Procedimentos Clínicos (R$)' 
       VL_04 = '04 Valor dos Procedimentos Cirúrgicos (R$)'
       VL_05 = '05 Valor dos Transplantes (R$)'
       VL_06 = '06 Valor dos Medicamentos (R$)'  
       VL_07 = '07 Valor das Órteses e Próteses (R$)' 
       VL_08 = '08 Valor das Ações Complementares (R$)'
       VL_09 = '09 Valor dos Cuidados Integrados (R$)' 
       VL_Total = '10 Valor Total de Procedimentos (R$)' 

	/* Labels das coordenadas geográficas */
       LATITUDE = 'Latitude'
       LONGITUDE = 'Longitude' 
	 ;
Run;

/* ===============================
   5. ANÁLISE FREQUENCIAL
   =============================== */

/* Mostra uma análise de frequência das variáveis da tabela tratada */
proc freq data=DADOS_04.SUS_PROD_AMBULATORIAL_TRD;
run;