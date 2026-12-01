# Fase 4 UNAD — MiPymes en Villavicencio y el Meta

**Curso:** Métodos Cuantitativos y Cualitativos para los Negocios (107071)  
**Periodo bibliográfico:** Scopus 2019–2025  
**Carpeta de trabajo Google Drive:** `/content/drive/MyDrive/Fase4-MiPymes-UNAD/`

## Objetivo
Integrar caracterización empresarial regional, análisis bibliométrico, NLP, estadística, modelos predictivos cuando la granularidad temporal lo permita, dashboard con interpretación LLM y propuestas de estrategias/KPI.

## Estado resumido
- Punto 3: preparación de datos empresariales documentada y cerrada según los controles realizados.
- Punto 4: informe de problemática preparado.
- Punto 5: corpus de 23.534 documentos importado y validado con Bibliometrix 5.6.0; falta ejecutar/revisar redes y mapas del script R.
- Punto 6: notebook preparado; sentimiento aún requiere ejecución y revisión humana.
- Punto 7: conteo anual 2019–2025 y tendencia estadística exploratoria disponibles; PDF de activos y ML dependen de ejecutar el notebook y confirmar granularidad temporal mensual. No entrenar un modelo de serie temporal con solo siete conteos anuales.
- Punto 8: dashboard PDF y cuadro LLM requieren ejecución y revisión de fidelidad.
- Puntos 9–10: informe de estrategias y matriz de KPI preparados; metas propuestas deben ser validadas por el grupo.
- Punto 11: estructura para GitHub preparada; falta publicar y comprobar la URL.

## Estructura de Drive

```text
Fase4-MiPymes-UNAD/
├── README.md
├── .gitignore
├── requirements_Fase4.txt
├── datos/
│   ├── originales/
│   │   ├── 40-InformacionAfiliados-20260331-144232.xlsx
│   │   ├── Paquete_Datos_Fase4_MiPymes/
│   │   │   ├── csv/
│   │   │   └── documentacion/
│   │   └── scopus/
│   │       ├── scopus_mipymes_2019.csv
│   │       ├── scopus_mipymes_2020.csv
│   │       ├── scopus_mipymes_2021.csv
│   │       ├── scopus_mipymes_2022.csv
│   │       ├── scopus_mipymes_2023.csv
│   │       ├── scopus_mipymes_2024.csv
│   │       └── scopus_mipymes_2025.csv
│   └── procesados/
│       ├── corpus_scopus_bibliometrix_2019_2025.rds
│       ├── conciliacion_corpus_bibliometrix.csv
│       ├── campos_bibliograficos_disponibles.csv
│       ├── muestra_piloto_pertinencia_scopus_140_revision_final.csv
│       ├── revision_15_dudosos_scopus_resuelta.csv
│       ├── resumen_revision_pertinencia_scopus_140_FINAL.csv
│       └── estimacion_ponderada_pertinencia_muestra_140.csv
├── notebooks/
│   └── Fase4_Puntos6a8_NLP_Modelacion_Dashboard.ipynb
├── scripts/
│   └── Punto5_Redes_Mapas_Bibliometrix.R
├── resultados/
│   ├── bibliometria_punto5/
│   ├── puntos6a8/
│   └── dashboard/
├── documentos/
│   ├── Informe_Fase4_Punto4_Problematica_MiPymes_APA7_FINAL.docx/.pdf
│   ├── Informe_Fase4_Punto5_Analisis_Bibliometrico_APA7.docx
│   ├── Informe_Puntos6a8_NLP_Modelacion_Dashboard_APA7.docx/.pdf
│   ├── Informe_Puntos9y10_Estrategias_KPIs_APA7.docx/.pdf
│   ├── Matriz_Estrategias_KPI_y_Cierre_Fase4.xlsx
│   ├── Prompt_LLM_Interpretacion_Dashboard_Fase4.txt
│   └── ecuacion_scopus_v2_recomendada.txt
└── docs_tecnicos/
    └── EJECUCION_Y_PUBLICACION_PASO_A_PASO.md
```

Los archivos originales y el RDS no se duplican en este ZIP de actualización: deben conservarse en la carpeta Drive existente.

## Archivos generados en esta actualización
- Informes Word/PDF de los puntos 4, 5, 6–8 y 9–10.
- Notebook de Colab de los puntos 6–8.
- Script R para redes y mapas Bibliometrix.
- Matriz de estrategias/KPI y libro privado de revisión de pertinencia.
- Muestra final de 140 y resolución de los 15 dudosos (privadas).

## Seguridad
No publicar en GitHub los archivos originales, los siete CSV Scopus, el RDS, la muestra con títulos y resúmenes, los libros de control que contengan abstracts, datos personales o registros individuales. El `.gitignore` bloquea estos elementos por defecto, pero siempre se debe revisar `git status` y el contenido antes de publicar.
