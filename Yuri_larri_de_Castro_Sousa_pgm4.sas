/*============================================================
 PROGRAMA 04 - Análise da Distribuição das Notas do ENEM 2024
 Autor: Yuri Larri de Castro Sousa
 Universidade: FBUNI (Farias Brito)
=============================================================*/

/* Libname com dados locais */
libname DADOS_04 '/export/viya/homes/2510349@aluno.fbuni.edu.br/SAS Programa júnior/Dados_04';
run;

/*============================================================
 5.2.1 – Análise da Distribuição: Nota de Matemática
============================================================*/
title "Distribuição da Nota de Matemática - ENEM 2024 (Amostra CE)";
proc univariate data=Dados_04.Enem_2024_Amostra_Perfeita normal;
  var NOTA_MT_MATEMATICA;
  histogram NOTA_MT_MATEMATICA / 
    normal(color=blue)
    kernel(color=red)
    midpoints=200 to 1000 by 50;
  inset n mean median std min max kurtosis skewness / position=ne;
run;

/*============================================================
 5.2.2 – Análise da Distribuição: Média das 5 Notas
============================================================*/
title "Distribuição da Média das 5 Notas - ENEM 2024 (Amostra CE)";
proc univariate data=Dados_04.Enem_2024_Amostra_Perfeita normal;
  var NOTA_MEDIA_5_NOTAS;
  histogram NOTA_MEDIA_5_NOTAS / 
    normal(color=blue)
    kernel(color=red)
    midpoints=200 to 1000 by 50;
  inset n mean median std min max kurtosis skewness / position=ne;
run;

/* Limpa títulos e rodapés ao final */
title;
footnote;