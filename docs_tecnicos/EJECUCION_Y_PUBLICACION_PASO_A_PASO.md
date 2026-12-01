# Guía operativa — organizar Drive, terminar la Fase 4 y publicar GitHub

## A. Antes de mover archivos: respaldo

1. En Google Drive, ubicar `Fase4-MiPymes-UNAD/`.
2. Crear una copia de seguridad (por ejemplo, `Fase4-MiPymes-UNAD_BACKUP_2026-11-30/`) o copiarla completa a una carpeta privada de respaldo.
3. No borrar ni reemplazar `datos/originales/`, sus exportaciones Scopus, el Excel original, el paquete de CSV ni el RDS existente.

## B. Incorporar esta actualización a Google Drive

1. Subir `Actualizacion_Drive_Fase4_MiPymes_UNAD.zip` a `Mi unidad` (My Drive), fuera de la carpeta del proyecto.
2. Abrir Colab y ejecutar:

```python
from google.colab import drive
from zipfile import ZipFile
from pathlib import Path

drive.mount('/content/drive')
zip_path = Path('/content/drive/MyDrive/Actualizacion_Drive_Fase4_MiPymes_UNAD.zip')
assert zip_path.exists(), 'Sube primero el ZIP a Mi unidad.'
with ZipFile(zip_path, 'r') as z:
    z.extractall('/content/drive/MyDrive')
print('Actualización extraída. Revisa la carpeta Fase4-MiPymes-UNAD.')
```

3. El ZIP contiene una carpeta raíz con el mismo nombre `Fase4-MiPymes-UNAD`; al extraerla en My Drive, sus archivos nuevos se incorporan a esa estructura. No contiene el Excel original, las exportaciones anuales ni el RDS, así que esos originales no se reemplazan.
4. Copiar/verificar que los siete CSV anuales continúen en `datos/originales/scopus/`.
5. Verificar que permanezcan `datos/originales/40-InformacionAfiliados-20260331-144232.xlsx`, `datos/originales/Paquete_Datos_Fase4_MiPymes/csv/` y `datos/procesados/corpus_scopus_bibliometrix_2019_2025.rds`.
6. Comprobar rutas desde Colab:

```python
from pathlib import Path
ROOT = Path('/content/drive/MyDrive/Fase4-MiPymes-UNAD')
checks = {
 'Excel original': ROOT/'datos/originales/40-InformacionAfiliados-20260331-144232.xlsx',
 'CSV Scopus 2019': ROOT/'datos/originales/scopus/scopus_mipymes_2019.csv',
 'CSV Scopus 2025': ROOT/'datos/originales/scopus/scopus_mipymes_2025.csv',
 'RDS Bibliometrix': ROOT/'datos/procesados/corpus_scopus_bibliometrix_2019_2025.rds',
 'Muestra 140': ROOT/'datos/procesados/muestra_piloto_pertinencia_scopus_140_revision_final.csv',
 'Agregados empresariales': ROOT/'datos/originales/Paquete_Datos_Fase4_MiPymes/csv/afiliados_por_municipio.csv',
}
for name, path in checks.items():
    print(f'{name}:', path.exists(), path)
```

## C. Cerrar el punto 5 — redes y mapas

1. Confirmar que el paquete `bibliometrix` 5.6.0 está cargado en R y que el RDS existe.
2. Ejecutar una celda Python con `%load_ext rpy2.ipython` solo si la magia R no está disponible. Si ya está cargada, no hace falta repetirla.
3. Ejecutar el script en una celda R:

```r
%%R
library(bibliometrix)
source('/content/drive/MyDrive/Fase4-MiPymes-UNAD/scripts/Punto5_Redes_Mapas_Bibliometrix.R')
```

4. La salida se guarda en `resultados/bibliometria_punto5/`.
5. Verificar que queden las matrices/PNG de: coocurrencia de palabras clave de autores, colaboración por países, colaboración por autores, mapa temático y evolución temática; revisar también `README_resultados_punto5.txt` y `estructura_evolucion_tematica.txt`.
6. Si alguna visualización falla, no vuelvas a importar los 23.534 CSV. Reejecuta solamente el bloque que falló, revisando el mensaje específico. Si el mapa temático o evolución queda vacío, bajar `minFreq` o `minfreq` con justificación y documentar el parámetro usado. No declarar el subpaso terminado sin su gráfico o una limitación documentada.
7. La ecuación Scopus v2 es opcional como refinamiento; no bloquea el cierre del paso 5 si el grupo conserva el corpus original con su limitación de pertinencia explícita. Si se ejecuta, registrar fecha, ecuación, filtros, total y nueva conciliación; no sustituir ni borrar v1.

## D. Ejecutar los puntos 6, 7 y 8 en el notebook

1. Abrir desde Drive `notebooks/Fase4_Puntos6a8_NLP_Modelacion_Dashboard.ipynb` con Google Colab.
2. Ejecutar todas las celdas en orden desde arriba. La primera instala dependencias; la siguiente monta Drive y valida rutas.
3. Si falla la celda de rutas, comparar con el `README.md`; no cambiar el nombre de carpeta al azar.

### Punto 6 — NLP

4. El notebook filtra la muestra piloto por `Clasificacion_final == 'Pertinente directa'`, revisa si el resumen tiene longitud útil y detecta idioma.
5. FinBERT se ejecuta únicamente sobre inglés y produce etiqueta, probabilidades de tres clases y valencia. Los otros idiomas quedan como no procesados; no traducirlos ni sumarlos a las clases del inglés.
6. Mantener los CSV de puntuaciones y la plantilla de validación humana en `resultados/puntos6a8/` en Drive privado.
7. Revisar hasta 30 resúmenes seleccionados y completar `sentimiento_revisor` y `justificacion_revisor`. Después volver a ejecutar la celda de métricas humanas. Si se revisan menos de 10, el notebook informa que la validación es insuficiente; idealmente completar 30.
8. Interpretación: FinBERT fue entrenado para texto financiero en inglés; en resúmenes académicos de negocios es transferencia de dominio exploratoria. El resultado no representa la opinión de empresarios, clientes ni comunidad.

### Punto 7 — serie temporal, PDF y ML

9. Verificar que la serie anual coincide con 2.185, 2.601, 2.676, 3.151, 3.601, 4.215 y 5.105 documentos. El modelo Poisson/cuasi-Poisson es exploratorio por disponer de siete puntos anuales.
10. Para la PDF, el notebook lee los valores individuales de activos del Excel original en Drive privado. Si encuentra más de una columna candidata o ninguna, detenerse y confirmar el nombre exacto; no usar la mediana ni rangos como sustitutos de datos individuales.
11. El modelo Random Forest temporal solo se ejecuta si los CSV contienen una fecha real mensual válida y se forman al menos 36 meses; además, usa los últimos 12 meses como prueba temporal. Si Scopus solo exportó `Year`, el notebook deja ML como `not_trained`. No inventar granularidad mensual ni entrenar ML con siete puntos anuales.
12. Si no existe fecha mensual, solicitar una exportación desde Scopus con el campo de fecha completa (por ejemplo `Cover Date`/fecha de publicación), preservar la ecuación y filtros usados y repetir la conciliación; solo hacerlo si el campo está disponible en la interfaz/exportación de Scopus. Si no se puede obtener, documentar la limitación y consultarla con el tutor antes de afirmar que la casilla ML quedó cumplida.

### Punto 8 — Dashboard y LLM

13. Cuando terminen NLP, GLM, densidad, panel empresarial y estado ML, ejecutar la celda que crea `metricas_para_llm.json` y `prompt_interpretacion_llm.txt`.
14. Copiar el prompt generado y sus métricas a ChatGPT/LLM. Solicitar una interpretación basada exclusivamente en esos valores, sin inventar cifras, causalidad ni diagnósticos locales no medidos.
15. Revisar la respuesta línea por línea. Guardar el texto aprobado como `resultados/puntos6a8/llm_interpretacion_validada.txt` (UTF-8).
16. Ejecutar nuevamente la última celda de notebook. Debe producir `dashboard_fase4_puntos6a8.pdf` y mostrar `Interpretación LLM incluida: True`.
17. Abrir el PDF y revisar que no queden avisos `PENDIENTE`, que los títulos/valores coincidan con los CSV y que no haya filas ni datos individuales.
18. Copiar la versión final del PDF a `resultados/dashboard/` y mantener la copia fuente en `resultados/puntos6a8/`.

## E. Validar puntos 9 y 10

1. Abrir los informes Word/PDF de puntos 9–10 y `documentos/Matriz_Estrategias_KPI_y_Cierre_Fase4.xlsx`.
2. Completar integrantes, tutor, grupo y fecha de entrega donde corresponda.
3. Revisar que las estrategias respondan a hallazgos reales y que las líneas base se distingan de metas propuestas.
4. Validar con el equipo las metas, responsables, frecuencia y fuente de cada KPI. Mantener “No disponible” cuando no hay medición; no fabricar líneas base.
5. No usar activos como ventas/productividad ni solicitudes como desembolsos.

## F. Preparar el repositorio público GitHub

**No subir la carpeta completa de Drive.** El repositorio público debe usar el ZIP `Paquete_GitHub_Publicable_Fase4_MiPymes.zip`, que excluye los datos originales, exportaciones Scopus, RDS, muestra con resúmenes y outputs individuales.

1. Crear un repositorio vacío en GitHub, con nombre por ejemplo `Fase4-MiPymes-UNAD`; seleccionar `Public`. No inicializar con README si se va a cargar la carpeta que ya contiene uno.
2. Extraer `Paquete_GitHub_Publicable_Fase4_MiPymes.zip` en el computador.
3. Revisar la carpeta `Fase4-MiPymes-UNAD_GitHub/`; contiene README, `.gitignore`, notebook, script R, informes y materiales metodológicos.
4. Abrir Git Bash/PowerShell dentro de esa carpeta y ejecutar:

```bash
git init
git add .
git status --short
```

5. Antes de hacer commit, confirmar que `git status` NO muestra archivos de `datos/originales`, `datos/procesados`, `.rds`, CSV Scopus, muestra de 140, abstracts, nombres, documentos o teléfonos. Si aparecen, no continuar; corregir `.gitignore` y retirar el archivo del staging.
6. Revisar los nombres/archivos staged. Luego:

```bash
git commit -m "Entrega Fase 4 UNAD: inteligencia de negocios MiPymes"
git branch -M main
git remote add origin https://github.com/USUARIO/REPOSITORIO.git
git push -u origin main
```

Reemplazar `USUARIO/REPOSITORIO` por la URL real creada en GitHub.

7. Abrir la URL pública en una ventana de incógnito y comprobar que README, notebook, scripts e informes se visualizan.
8. Registrar la URL del repositorio en la entrega de la actividad. Activar Dependabot y revisión de seguridad si la cuenta lo permite.
9. Incluir como autores solamente a quienes hayan realizado aportes verificables.

## G. Checklist final de la guía

- [ ] Paso 3: fuentes identificadas, preparadas y controles documentados.
- [ ] Paso 4: problemática formulada y delimitada.
- [ ] Paso 5: Bibliometrix, redes y mapas ejecutados/revisados.
- [ ] Paso 6: NLP genera calificación; revisión humana reportada.
- [ ] Paso 7: tendencia estadística, PDF de densidad y estado/resultado ML documentados con validación temporal o limitación explícita aceptada por tutor.
- [ ] Paso 8: dashboard PDF final con gráficos y cuadro LLM revisado.
- [ ] Paso 9: estrategias revisadas por el equipo.
- [ ] Paso 10: KPIs con fórmula, fuente, frecuencia, línea base o “No disponible”, y metas identificadas como propuestas.
- [ ] Paso 11: GitHub público, README actualizado, notebook visible y URL verificada.
- [ ] Evidencia individual de participación en el foro.
- [ ] Datos privados y metadatos no autorizados excluidos del repositorio público.

## Referencias operativas

- Documentación CRAN de Bibliometrix: https://cran.r-project.org/web/packages/bibliometrix/refman/bibliometrix.html
- Ficha del modelo ProsusAI/FinBERT: https://huggingface.co/ProsusAI/finbert
- Documentación GitHub para crear repositorios: https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-new-repository
- Buenas prácticas de repositorios: https://docs.github.com/en/repositories/creating-and-managing-repositories/best-practices-for-repositories
