# =====================================================================
#  TP 4 - Transcriptomique (RNA-seq) - Script d'installation
#  ISBST - Université de la Manouba - Dr. Alif Chebbi
#
#  A lancer UNE SEULE FOIS, avant la séance :
#    1. Ouvrir le projet TP4_RNAseq.Rproj dans RStudio
#    2. Ouvrir ce fichier puis cliquer sur "Source" (en haut à droite)
#  Durée : 5 à 15 minutes selon la connexion. Une connexion Internet
#  est nécessaire.
# =====================================================================

options(repos = c(CRAN = "https://cloud.r-project.org"))

cat("\n>>> Version de R :", R.version.string, "\n")
if (getRversion() < "4.4.0") {
  stop("Votre version de R est trop ancienne. Installez R 4.4 ou plus récent ",
       "depuis https://cran.r-project.org puis relancez ce script.")
}

# --- 1. Paquets CRAN -------------------------------------------------
paquets_cran <- c("rmarkdown", "knitr", "ggplot2", "ggrepel", "pheatmap",
                  "gprofiler2", "igraph", "BiocManager")
a_installer <- setdiff(paquets_cran, rownames(installed.packages()))
if (length(a_installer) > 0) {
  cat(">>> Installation CRAN :", paste(a_installer, collapse = ", "), "\n")
  install.packages(a_installer)
}

# --- 2. Paquets Bioconductor -----------------------------------------
paquets_bioc <- c("DESeq2", "STRINGdb")
a_installer <- setdiff(paquets_bioc, rownames(installed.packages()))
if (length(a_installer) > 0) {
  cat(">>> Installation Bioconductor :", paste(a_installer, collapse = ", "), "\n")
  BiocManager::install(a_installer, update = FALSE, ask = FALSE)
}

# --- 3. Vérification -------------------------------------------------
cat("\n================ VERIFICATION ================\n")
tous <- c(paquets_cran, paquets_bioc)
ok <- sapply(tous, requireNamespace, quietly = TRUE)
for (p in tous) cat(sprintf("  %-12s %s\n", p, ifelse(ok[p], "OK", "ECHEC")))

fichiers <- c("data/counts_matrix.tsv", "data/sample_info.csv", "data/gene_lengths.tsv")
present <- file.exists(fichiers)
for (i in seq_along(fichiers))
  cat(sprintf("  %-26s %s\n", fichiers[i], ifelse(present[i], "OK", "ABSENT")))

if (all(ok) && all(present)) {
  cat("\n>>> Tout est prêt ! Ouvrez TP4_RNAseq_etudiant.Rmd et cliquez sur 'Knit'.\n\n")
} else {
  cat("\n>>> Problème détecté. Relancez le script ; si l'erreur persiste,",
      "copiez le message d'erreur rouge et envoyez-le à l'enseignant.\n\n")
}
