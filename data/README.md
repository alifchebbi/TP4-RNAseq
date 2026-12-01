# Données du TP 4

Source : jeu de données *pasilla* (Brooks et al., 2011, GEO GSE18508), tel que distribué dans le paquet Bioconductor `pasilla` (fichiers `pasilla_gene_counts.tsv`, `pasilla_sample_annotation.csv` et annotation `Dmel.BDGP5.25.62.DEXSeq.chr.gff`).

| Fichier | Contenu |
|---|---|
| `counts_matrix.tsv` | Comptages bruts par gène (identifiants FlyBase `FBgn...`), 14 599 gènes x 7 échantillons |
| `sample_info.csv` | `condition` : `ctrl` (non traité) ou `trt` (ARNi *pasilla*) ; `type` : single-read ou paired-end ; `reads_sequenced` : nombre total de lectures séquencées (pour le paired-end, les 2 lectures de chaque paire sont comptées) ; `reads_counted` : lectures assignées aux exons |
| `gene_lengths.tsv` | Longueur exonique de chaque gène en paires de bases (somme des parties exoniques non chevauchantes, annotation BDGP5.25) |

Le gène inactivé, *pasilla* (*ps*), a pour identifiant **FBgn0261552**.
