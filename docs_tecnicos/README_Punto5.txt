# Fase 4 UNAD — Punto 5: paquete de análisis bibliométrico

## Estado

- Corpus Scopus 2019–2025: 7 archivos; 23.534 registros; 23.534 EID únicos; 0 vacíos y 0 duplicados.
- Bibliometrix 5.6.0: importación, validación y análisis descriptivo ejecutados en Google Colab.
- Muestra piloto de pertinencia: 140 documentos, 20 por año.
- Clasificación consolidada: 94 pertinencia directa, 12 contextual y 34 no pertinentes.
- Los 15 casos inicialmente dudosos fueron resueltos a partir de título, resumen y palabras clave.
- El resumen anual anterior tenía un descuadre en 2025; el archivo `resumen_revision_pertinencia_scopus_140_FINAL.csv` contiene el recuento corregido desde los 140 registros.

## Archivos incluidos

1. `Informe_Fase4_Punto5_Analisis_Bibliometrico_APA7.docx`: reporte académico del corpus, indicadores, muestra piloto, decisiones, límites y cierre.
2. `Control_Revision_y_Resultados_Punto5.xlsx`: libro de control con resumen, resultados anuales, estimación ponderada, muestra de 140 filas, revisión de 15 dudosos y metodología.
3. `muestra_piloto_pertinencia_scopus_140_revision_final.csv`: muestra de 140 con clasificación final consolidada y trazabilidad.
4. `revision_15_dudosos_scopus_resuelta.csv`: resolución individual de los 15 casos dudosos.
5. `resumen_revision_pertinencia_scopus_140_FINAL.csv`: conteos corregidos por año.
6. `estimacion_ponderada_pertinencia_muestra_140.csv`: estimación exploratoria ponderada por año e IC aproximados.
7. `Punto5_Redes_Mapas_Bibliometrix.R`: script para redes de coocurrencia, colaboración, mapa temático y evolución temática.
8. `ecuacion_scopus_v2_recomendada.txt`: propuesta de búsqueda afinada; todavía no ejecutada en Scopus.

## Resultado de los 15 dudosos

- Contextual: REV-001, REV-004, REV-005, REV-019, REV-066, REV-072, REV-077, REV-092, REV-107, REV-115, REV-127 y REV-132 (12).
- No pertinente: REV-056 y REV-097 (2).
- Pertinente directa: REV-104 (1).

## Advertencias metodológicas

- La clasificación es un cribado asistido de título, resumen y palabras clave; no equivale a lectura de texto completo ni a revisión sistemática completa.
- Las 125 clasificaciones previas se conservan como precribado inicial asistido y no fueron reabiertas una por una. La revisión focalizada se hizo sobre los 15 casos inicialmente dudosos.
- La muestra tiene igual tamaño por año; los porcentajes simples describen los 140 casos. Las estimaciones ponderadas ajustan por el tamaño de cada año, pero siguen siendo exploratorias y no incorporan el error de clasificación.
- Los 23.534 documentos únicos no son automáticamente 23.534 documentos pertinentes. No ejecutar el NLP de punto 6 indiscriminadamente sobre todos los resúmenes si no se ha justificado su pertinencia.
- La ecuación Scopus v2 es una recomendación, no un resultado ejecutado. No hay un nuevo número de documentos hasta correrla y exportar los resultados desde Scopus.
- El script R de redes/mapas está preparado, pero sus gráficos no se consideran ejecutados hasta correrlo en Google Colab y guardar sus archivos de salida.

## Cómo ejecutar el script de redes en Colab

1. Confirmar que Google Drive está montado y que `bibliometrix` 5.6.0 está cargado.
2. Subir este archivo R a `datos/procesados/` o copiar su contenido en una celda `%%R`.
3. Ejecutar el archivo con `source()` o el contenido en la celda.
4. El script busca primero `corpus_scopus_bibliometrix_2019_2025_v2.rds`; si no existe, utiliza el RDS original `corpus_scopus_bibliometrix_2019_2025.rds`.
5. Los resultados quedan en `resultados/bibliometria_punto5/`.
6. Revisar el log, las matrices y los PNG/HTML antes de declarar cerradas las redes y mapas.

## Secuencia para iniciar el punto 6

Antes de procesar sentimientos, elegir y documentar un corpus temáticamente defendible: (a) ejecutar la ecuación v2 y exportar los registros completos; o (b) aplicar un cribado reproducible al corpus original. Conservar siempre los documentos contextuales separados de los directamente pertinentes.

## Referencias metodológicas

- Aria, M., & Cuccurullo, C. (2017). bibliometrix: An R-tool for comprehensive science mapping analysis. *Journal of Informetrics, 11*(4), 959–975. https://doi.org/10.1016/j.joi.2017.08.007
- Elsevier. (2026, 24 de agosto). *How can I best use the Advanced search?* Scopus Support Center. https://www.elsevier.support/scopus/answer/how-can-i-best-use-the-advanced-search
- Elsevier. (2025, 20 de octubre). *Search tips: What makes a Scopus search complex?* Scopus Support Center. https://www.elsevier.support/scopus/answer/search-tips-what-makes-a-scopus-search-complex
