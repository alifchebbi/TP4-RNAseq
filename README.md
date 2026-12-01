# TP 4 - Transcriptomique (RNA-seq) avec R

**ISBST - Université de la Manouba** | Enseignant : Dr. Alif Chebbi

Analyse RNA-seq complète dans R, de la table de comptage aux réseaux d'interactions : normalisation (CPM, FPKM, TPM), gènes différentiellement exprimés (DESeq2), ACP, volcano plot, enrichissement fonctionnel (g:Profiler) et réseau STRING.

Jeu de données : inactivation du gène *pasilla* chez *Drosophila melanogaster* (Brooks et al., 2011, *Genome Research* 21:193-202).

---

## Installation en 4 étapes

### Etape 1 - Installer R et RStudio (une seule fois)

1. **R** (version 4.4 ou plus récente) : <https://cran.r-project.org>
   - Windows : *Download R for Windows* > *base* > *Download R-x.x.x for Windows*
   - macOS : choisir le fichier `.pkg` correspondant à votre processeur (Apple Silicon ou Intel)
2. **RStudio Desktop** (gratuit) : <https://posit.co/download/rstudio-desktop/>

Installez R **avant** RStudio.

### Etape 2 - Télécharger ce dossier

Sur cette page GitHub : bouton vert **`<> Code`** > **Download ZIP**, puis décompressez le fichier (clic droit > *Extraire tout* sous Windows).

Ou, si vous utilisez git :

```bash
git clone https://github.com/alifchebbi/TP4-RNAseq.git
```

### Etape 3 - Installer les paquets R (une seule fois, avec Internet)

1. Double-cliquez sur **`TP4_RNAseq.Rproj`** : RStudio s'ouvre dans le bon dossier.
2. Ouvrez **`00_installation.R`** et cliquez sur **Source** (en haut à droite de l'éditeur).
3. Attendez le message : `>>> Tout est prêt !` (5 à 15 minutes).

Si R demande *« Update all/some/none? »*, tapez `n` puis Entrée.
Si R demande *« Do you want to install from sources? »*, tapez `no` puis Entrée.

### Etape 4 - Faire le TP

Ouvrez **`TP4_RNAseq_etudiant.Rmd`**, exécutez les blocs de code un par un (▶), répondez aux questions, puis cliquez sur **Knit** pour générer votre compte rendu HTML.

> Les parties C (g:Profiler) et D (STRING) interrogent des serveurs en ligne : **une connexion Internet est nécessaire pendant le TP**.

---

## Contenu du dépôt

| Fichier | Rôle |
|---|---|
| `00_installation.R` | Installe et vérifie tous les paquets nécessaires |
| `TP4_RNAseq_etudiant.Rmd` | Sujet du TP (code + questions) |
| `TP4_RNAseq.Rproj` | Projet RStudio (à ouvrir en premier) |
| `data/counts_matrix.tsv` | Matrice de comptage brute : 14 599 gènes x 7 échantillons |
| `data/sample_info.csv` | Description des échantillons (condition, type de séquençage, nombre de lectures) |
| `data/gene_lengths.tsv` | Longueur exonique de chaque gène (pour FPKM et TPM) |
| `resultats/` | Dossier où le TP enregistre vos tableaux |

Voir [`data/README.md`](data/README.md) pour l'origine des données.

## Paquets utilisés

CRAN : `rmarkdown`, `knitr`, `ggplot2`, `ggrepel`, `pheatmap`, `gprofiler2`, `igraph`
Bioconductor : `DESeq2`, `STRINGdb`

## Problèmes fréquents

| Problème | Solution |
|---|---|
| `there is no package called 'DESeq2'` | Relancer `00_installation.R` |
| `cannot open file 'data/...'` | Ouvrir le projet via `TP4_RNAseq.Rproj`, pas le fichier `.Rmd` seul |
| Erreur de g:Profiler ou STRING | Vérifier la connexion Internet et réexécuter le bloc |
| Linux : échec d'installation de paquets | Installer d'abord `libcurl4-openssl-dev libssl-dev libxml2-dev` |

## Référence

Brooks AN, Yang L, Duff MO, Hansen KD, Park JW, Dudoit S, Brenner SE, Graveley BR (2011). Conservation of an RNA regulatory map between *Drosophila* and mammals. *Genome Research* 21(2):193-202. doi:10.1101/gr.108662.110
