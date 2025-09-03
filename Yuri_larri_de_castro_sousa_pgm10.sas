/* Biblioteca com os dados */
libname dados_01 '/workspaces/myfolder/Dados';

/* ==============================
   Exportar para PDF
   ============================== */
ods pdf file="/workspaces/myfolder/Dados/Yuri_enem_2024.pdf";
title "Resultados do ENEM 2024 - Top 100";

proc print data=dados_01.enem_2024_amostra_perfeita(obs=100);
    var NU_ANO NU_SEQUENCIAL NOTA_CN_CIENCIAS_DA_NATUREZA;
run;

ods pdf close;


/* ==============================
   Exportar para PowerPoint
   ============================== */
ods powerpoint file="/workspaces/myfolder/Dados/Yuri_enem_2024.pptx";
title "Resultados do ENEM 2024 - Top 100";

proc report data=dados_01.enem_2024_amostra_perfeita(obs=100) nowd;
    columns NU_ANO NU_SEQUENCIAL NOTA_CN_CIENCIAS_DA_NATUREZA;
run;

ods powerpoint close;


/* ==============================
   Exportar para Word (RTF)
   ============================== */
ods rtf file="/workspaces/myfolder/Dados/Yuri_enem_2024.docx";
title "Resultados do ENEM 2024 - Top 100";

proc print data=dados_01.enem_2024_amostra_perfeita(obs=100);
    var NU_ANO NU_SEQUENCIAL NOTA_CN_CIENCIAS_DA_NATUREZA;
run;

ods rtf close;


/* ==============================
   Exportar para Excel
   ============================== */
ods excel file="/workspaces/myfolder/Dados/Yuri_enem_2024.xlsx"
    options(sheet_name="Top_100");
title "Resultados do ENEM 2024 - Top 100";

proc print data=dados_01.enem_2024_amostra_perfeita(obs=100);
    var NU_ANO NU_SEQUENCIAL NOTA_CN_CIENCIAS_DA_NATUREZA;
run;

ods excel close;


/* ==============================
   Exportar para CSV
   ============================== */
proc export data=dados_01.enem_2024_amostra_perfeita(obs=100)
    outfile="/workspaces/myfolder/Dados/Yuri_enem_2024.csv"
    dbms=csv
    replace;
run;
