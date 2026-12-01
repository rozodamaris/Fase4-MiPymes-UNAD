# =====================================================================
# FASE 4 UNAD - PUNTO 5: REDES Y MAPAS BIBLIOMETRICOS
# Bibliometrix 5.6.0 | Scopus 2019-2025
# El corpus original se mantiene intacto.
# =====================================================================
suppressPackageStartupMessages(library(bibliometrix))

root <- file.path("/content","drive","MyDrive","Fase4-MiPymes-UNAD")
rds_v2 <- file.path(root,"datos","procesados","corpus_scopus_bibliometrix_2019_2025_v2.rds")
rds_v1 <- file.path(root,"datos","procesados","corpus_scopus_bibliometrix_2019_2025.rds")
input_rds <- if (file.exists(rds_v2)) rds_v2 else rds_v1
corpus_version <- if (identical(input_rds, rds_v2)) "Ecuación Scopus v2" else "Ecuación Scopus original (v1)"
out_dir <- file.path(root,"resultados","bibliometria_punto5")
dir.create(out_dir,recursive=TRUE,showWarnings=FALSE)
if (!file.exists(input_rds)) stop("No se encuentra el RDS validado: ",input_rds)
M <- readRDS(input_rds)
if (identical(input_rds, rds_v1) && nrow(M)!=23534) stop("El RDS de la ecuación original no contiene exactamente 23.534 documentos.")
if (nrow(M) < 1) stop("El RDS no contiene documentos.")
if (!all(c("PY","DE","UT","C1") %in% names(M))) stop("Faltan campos PY, DE, UT o C1.")
cat("Corpus:",nrow(M),"documentos | Versión:",corpus_version," | Bibliometrix:",as.character(packageVersion("bibliometrix")),"\n")

# Sinónimos: se unifican variantes de etiquetas frecuentes solo en el análisis de palabras clave.
kw_synonyms <- c(
  "SMES;SME;SMEs;MSME;MSMEs;MIPYME;MIPYMES;PYME;PYMES",
  "SMALL AND MEDIUM-SIZED ENTERPRISES;SMALL AND MEDIUM SIZED ENTERPRISES;SMALL AND MEDIUM ENTERPRISES",
  "SMALL AND MEDIUM-SIZED ENTERPRISE;SMALL AND MEDIUM SIZED ENTERPRISE;SMALL AND MEDIUM ENTERPRISE",
  "SMALL BUSINESS;SMALL BUSINESSES;SMALL FIRMS;SMALL FIRM",
  "INDUSTRY 4.0;INDUSTRY 4 0"
)
remove_terms <- c("ARTICLE","HUMAN","HUMANS","FEMALE","MALE","ADULT","MIDDLE AGED","NONHUMAN")

# 1) Red de coocurrencia de palabras clave de autores (DE).
cat("1/5 Red de coocurrencia DE...\n")
Net_DE <- biblioNetwork(M,analysis="co-occurrences",network="author_keywords",sep=";",n=100,short=TRUE,synonyms=kw_synonyms,remove.terms=remove_terms)
saveRDS(Net_DE,file.path(out_dir,"matriz_coocurrencia_author_keywords.rds"))
write.csv(as.matrix(Net_DE),file.path(out_dir,"matriz_coocurrencia_author_keywords.csv"),row.names=TRUE,fileEncoding="UTF-8")
png(file.path(out_dir,"01_red_coocurrencia_author_keywords.png"),width=2400,height=1800,res=220)
networkPlot(Net_DE,normalize="association",n=50,Title="Coocurrencia de palabras clave de autores",type="fruchterman",labelsize=0.75,size=6,size.cex=TRUE,weighted=TRUE,edgesize=1.5,cluster="walktrap",seed=20261130)
dev.off()

# 2) Red de colaboración entre países, derivada de afiliaciones.
cat("2/5 Red de colaboración por países...\n")
M_country <- metaTagExtraction(M,Field="AU_CO",sep=";")
if (!"AU_CO" %in% names(M_country)) stop("No fue posible extraer AU_CO desde afiliaciones.")
Net_country <- biblioNetwork(M_country,analysis="collaboration",network="countries",sep=";",n=60,short=TRUE)
saveRDS(Net_country,file.path(out_dir,"matriz_colaboracion_paises.rds"))
write.csv(as.matrix(Net_country),file.path(out_dir,"matriz_colaboracion_paises.csv"),row.names=TRUE,fileEncoding="UTF-8")
png(file.path(out_dir,"02_red_colaboracion_paises.png"),width=2400,height=1800,res=220)
networkPlot(Net_country,n=40,Title="Colaboración científica entre países",type="fruchterman",labelsize=0.75,size=6,size.cex=TRUE,weighted=TRUE,edgesize=1.5,cluster="walktrap",seed=20261130)
dev.off()

# 3) Red de colaboración entre autores (solo autores más productivos para legibilidad).
cat("3/5 Red de colaboración entre autores...\n")
Net_authors <- biblioNetwork(M,analysis="collaboration",network="authors",sep=";",n=50,short=TRUE)
saveRDS(Net_authors,file.path(out_dir,"matriz_colaboracion_autores_top50.rds"))
png(file.path(out_dir,"03_red_colaboracion_autores_top50.png"),width=2400,height=1800,res=220)
networkPlot(Net_authors,n=40,Title="Colaboración entre autores más productivos",type="fruchterman",labelsize=0.65,size=5,size.cex=TRUE,weighted=TRUE,edgesize=1.2,cluster="walktrap",seed=20261130)
dev.off()

# 4) Mapa temático basado en Author Keywords (DE).
cat("4/5 Mapa temático DE...\n")
mapa <- thematicMap(M,field="DE",n=250,minfreq=5,ngrams=1,stemming=FALSE,size=0.55,n.labels=3,repel=TRUE,cluster="louvain",synonyms=kw_synonyms,remove.terms=remove_terms,seed=20261130)
saveRDS(mapa,file.path(out_dir,"mapa_tematico_DE.rds"))
if (!is.null(mapa$map)) ggplot2::ggsave(file.path(out_dir,"04_mapa_tematico_author_keywords.png"),plot=mapa$map,width=11,height=8,dpi=300)
if (!is.null(mapa$clusters)) write.csv(as.data.frame(mapa$clusters),file.path(out_dir,"clusters_mapa_tematico.csv"),row.names=FALSE,fileEncoding="UTF-8")
if (!is.null(mapa$words)) capture.output(mapa$words,file=file.path(out_dir,"terminos_por_cluster_mapa_tematico.txt"))

# 5) Evolución temática: cuatro cortes temporales. La estructura de salida varía entre versiones;
# se guarda íntegramente y se grafica solo cuando Nodes/Edges están presentes.
cat("5/5 Evolución temática...\n")
evo <- thematicEvolution(M,field="DE",years=c(2019,2021,2023,2025),n=150,minFreq=2,ngrams=1,stemming=FALSE,n.labels=3,repel=TRUE,cluster="louvain",synonyms=kw_synonyms,remove.terms=remove_terms,seed=20261130)
saveRDS(evo,file.path(out_dir,"evolucion_tematica_DE.rds"))
writeLines(capture.output(str(evo,max.level=2)),file.path(out_dir,"estructura_evolucion_tematica.txt"))
if (!is.null(evo$Nodes) && !is.null(evo$Edges)) {
  p_evo <- plotThematicEvolution(evo$Nodes,evo$Edges)
  if (inherits(p_evo,"ggplot")) {
    ggplot2::ggsave(file.path(out_dir,"05_evolucion_tematica.png"),plot=p_evo,width=12,height=8,dpi=300)
  } else if (inherits(p_evo,"htmlwidget")) {
    htmlwidgets::saveWidget(p_evo,file.path(out_dir,"05_evolucion_tematica.html"),selfcontained=TRUE)
  } else {
    capture.output(str(p_evo),file=file.path(out_dir,"salida_plot_evolucion_tematica.txt"))
  }
  write.csv(as.data.frame(evo$Nodes),file.path(out_dir,"nodos_evolucion_tematica.csv"),row.names=FALSE,fileEncoding="UTF-8")
  write.csv(as.data.frame(evo$Edges),file.path(out_dir,"aristas_evolucion_tematica.csv"),row.names=FALSE,fileEncoding="UTF-8")
} else {
  warning("La estructura devuelta por thematicEvolution no incluye Nodes/Edges. Se guardaron el objeto RDS y su estructura para revisión.")
}

writeLines(c(
  paste("Fecha de ejecución:",Sys.Date()),
  paste("Bibliometrix:",as.character(packageVersion("bibliometrix"))),
  paste("R:",R.version.string),
  paste("Documentos:",nrow(M)),
  paste("Corpus utilizado:",corpus_version),
  paste("RDS de entrada:",input_rds),
  "Palabras clave temáticas: Author Keywords (DE).",
  "Las variantes SME/SMEs/MSME/MiPyme se agrupan mediante sinónimos solo para estos mapas.",
  "Keywords Plus (ID) se conserva fuera del mapa central por presencia de términos genéricos.",
  "Los mapas del corpus completo son exploratorios hasta evaluar/restringir pertinencia temática.",
  "No se modificó el RDS ni los CSV originales."
),con=file.path(out_dir,"README_resultados_punto5.txt"))
cat("\nREDES Y MAPAS: ejecución finalizada. Resultados en ",out_dir,"\n")
