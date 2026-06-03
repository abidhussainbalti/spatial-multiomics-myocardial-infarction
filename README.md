# 🫀 Spatial Multi-Omic Map of Human Myocardial Infarction

**Reproduction of:** Kuppe, Ramirez Flores, Li et al., *Nature* 2022  
**DOI:** [10.1038/s41586-022-05060-x](https://doi.org/10.1038/s41586-022-05060-x)  
**Original Data:** [Zenodo 6578047](https://zenodo.org/record/6578047)  
**Original Code:** [GitHub - saezlab/visium_heart](https://github.com/saezlab/visium_heart)

---

## 🗂️ Repository Structure
spatial-multiomics-MI/
├── notebooks/                        # Google Colab notebooks (executed)
│   ├── 01_data_download_QC.ipynb     # Data download & quality control
│   ├── 02_snRNAseq_UMAP.ipynb        # Cell type UMAP visualization
│   ├── 03_spatial_transcriptomics.ipynb  # Spatial tissue analysis & niches
│   ├── 04_cardiomyocyte_states.ipynb # Cardiomyocyte stress states
│   ├── 05_fibroblast_myeloid.ipynb   # Fibroblast & myeloid interaction
│   └── 06_summary_figures.ipynb      # Summary figures & comparison table
├── figures/                          # All generated figures (26 total)
├── results/
│   └── tables/                       # CSV result tables
├── scripts/
│   └── download_data.sh              # Data download script
├── environment/
│   ├── requirements.txt              # Python packages
│   └── environment.yml               # Conda environment
📄 **Original Paper:** https://pubmed.ncbi.nlm.nih.gov/35948637/

---

## 🧠 Plain Language Summary — What is this paper about?

Imagine your heart is like a city. Each neighbourhood has different types of buildings — some are power plants (heart muscle cells that pump blood), some are roads (blood vessels), some are repair crews (immune cells), and some are construction workers (fibroblast cells that build scar tissue).

When a heart attack happens, part of this city gets destroyed. Some neighbourhoods go dark, emergency crews flood in, and construction workers start rebuilding — but sometimes they overbuild and create too much scar tissue, which weakens the heart further.

This paper is essentially the **first complete map of what happens in every neighbourhood of the heart after a heart attack** — at the level of individual cells, their genes, and their physical locations in the tissue.

To make this map, the researchers used **three molecular cameras simultaneously**:
- **snRNA-seq** — reads which genes each cell is actively using (like reading what every worker in the city is doing)
- **snATAC-seq** — reads which parts of the DNA are accessible (like reading which rulebooks are open on each worker's desk)
- **Spatial transcriptomics (Visium)** — maps gene activity to physical tissue locations (like a GPS that shows exactly where each worker is standing)

By combining all three, they built the most detailed map of a human heart attack ever created.

---

## 🎯 Purpose — Why was this study needed?

Heart disease is the **number one cause of death worldwide**. While doctors have gotten good at treating the immediate crisis of a heart attack (opening blocked arteries quickly), the long-term damage — called **cardiac remodelling** — still kills many patients months or years later.

The problem was that nobody fully understood **which cells do what, where, and when** during this remodelling process. Without that map, it is very hard to design drugs that target the right cells at the right time.

This paper was needed because:
- Previous studies looked at cells **without knowing their location** in the tissue
- Or they mapped locations **without knowing the full gene activity** of each cell
- Nobody had combined all three data types (RNA + chromatin + spatial) in the same human heart tissue samples

---

## 📚 Background — Key Concepts Explained

### What is a Heart Attack (Myocardial Infarction)?
A blockage in a coronary artery cuts off blood supply to part of the heart muscle. Without oxygen, heart muscle cells (cardiomyocytes) start dying within minutes. The body then triggers a complex repair response that unfolds over days, weeks and months.

### The Four Tissue Zones Studied
| Zone | Abbreviation | What it is |
|------|-------------|------------|
| Control | CTRL | Healthy donor heart — no injury |
| Remote Zone | RZ | Part of infarcted heart far from damage |
| Border Zone | BZ | Transition area between damaged and healthy |
| Ischaemic Zone | IZ | Directly damaged/dead tissue area |
| Fibrotic Zone | FZ | Chronically scarred tissue (late stage) |

### The Three Technologies Used
| Technology | What it measures | Resolution |
|-----------|-----------------|------------|
| snRNA-seq | Gene expression per cell | Single nucleus |
| snATAC-seq | DNA accessibility per cell | Single nucleus |
| Visium Spatial | Gene expression + location | ~4 cells per spot |

### Prior Work This Builds On
- Litviňuková et al. 2020 (*Nature*) — first human heart cell atlas (healthy only)
- Tucker et al. 2020 (*Circulation*) — transcriptional diversity of human heart
- Wang et al. 2020 (*Nature Cell Biology*) — heart failure single-cell atlas

**The gap:** None of these combined spatial information with multi-omic single-cell data across disease stages.

---

## 🔬 Detailed Methodology

### Study Design
- **31 samples** from **23 patients**
- 4 non-transplanted donor hearts as controls
- Acute MI patients undergoing artificial heart implantation
- Late-stage MI patients undergoing heart transplantation
- Samples collected at different time points after MI onset

![Workflow Overview](figures/workflow_overview.png)

### Step 1 — Tissue Collection & Processing
Fresh frozen heart tissue was collected at surgery. 10-micrometre cryosections were cut for spatial transcriptomics. The remaining adjacent tissue was used for nucleus isolation (snRNA-seq and snATAC-seq). This ensured all three data types came from the **exact same tissue piece**.

### Step 2 — snRNA-seq Processing
- 191,795 nuclei total after quality filtering
- Filters applied: minimum 300 genes, minimum 500 UMIs, maximum 5% mitochondrial genes
- Top 3,000 most variable genes selected per sample
- **Harmony** algorithm used to correct batch effects between patients
- **Louvain clustering** identified 10 major cardiac cell types

### Step 3 — snATAC-seq Processing  
- 46,086 nuclei total
- Filtered by TSS enrichment score (>4) and unique fragments (3,000–100,000)
- **scOpen** used for dimensionality reduction
- Cell types validated by cross-referencing with snRNA-seq annotations
- **Transcription factor footprinting** revealed cell-type-specific regulatory activity

### Step 4 — Spatial Transcriptomics (Visium)
- 91,517 spots total across all slides
- Average 4 nuclei per spot, 2,001 genes per spot
- **Cell2location** used to deconvolute each spot into cell-type abundances
- This converts the ~4-cell average per spot into estimated proportions of each cell type

### Step 5 — Multi-Modal Integration
This is the key innovation of the paper. The three data types were linked together:
snRNA-seq  ──────────────────────────────────────────┐
Label transfer + co-embedding              │
snATAC-seq ──────────────────────────────────────────┤──→ Cell states + GRN
Cell2location deconvolution                │
Spatial    ──────────────────────────────────────────┘──→ Spatial context

### Step 6 — Cell-Type Niche Definition
Spatial spots were clustered based on their **cell-type composition** (not gene expression). This identified 9 recurring structural patterns called **cell-type niches** — like myogenic niches (cardiomyocyte-rich), inflammatory niches (myeloid-rich), and fibrotic niches (fibroblast-rich).

### Step 7 — Gene Regulatory Network (eGRN) Inference
For cardiomyocytes and fibroblasts, the team built **enhancer-based gene regulatory networks** by:
1. Pairing each snATAC-seq cell with its matching snRNA-seq cell
2. Finding transcription factor binding sites in open chromatin regions
3. Linking those sites to nearby target genes
4. Keeping only links where TF binding activity correlated with target gene expression

---

## 📊 Results & Key Findings

### Finding 1 — 10 Major Cardiac Cell Types Identified

![Cell Type UMAP](figures/fig1d_umap_celltypes.png)

The integrated snRNA-seq data identified 10 major cell types in the human heart. Cardiomyocytes dominated healthy tissue while myeloid and cycling cells increased dramatically in ischaemic zones.

![Cell Type Proportions](figures/fig1d_celltype_proportions.png)

### Finding 2 — Spatial Organisation of Cardiac Tissue

![Spatial Cell Types](figures/fig2b_all_celltypes_spatial.png)

All 9 major cell types were successfully mapped onto the physical tissue. In the control heart, cardiomyocytes dominated (88% of spots). Each cell type showed a distinct spatial distribution pattern.

![Dominant Cell Type](figures/fig2_dominant_celltype.png)

### Finding 3 — Cell-Type Niches

![Niches](figures/fig2_niches_spatial_umap.png)

Clustering spots by cell-type composition revealed distinct structural niches. The control heart was dominated by myogenic niches (cardiomyocyte+endothelial+pericyte). Disease tissue showed emergence of inflammatory and fibrotic niches.

![Niche Heatmap](figures/fig2c_niche_heatmap.png)

### Finding 4 — Cardiomyocyte Stress States

![CM States](figures/fig4a_CM_states_umap_spatial.png)

Three functionally distinct cardiomyocyte states were identified:
- **vCM1 (Non-stressed)** — dominant in healthy tissue, high ion channel gene expression
- **vCM2 (Pre-stressed)** — transition state, MYH7 upregulated
- **vCM3 (Stressed)** — enriched in ischaemic zone, NPPB and ANKRD1 upregulated

![Stress Markers](figures/fig4b_stress_markers_spatial.png)

![Stress Violin](figures/fig4_CM_stress_violin.png)

The key regulatory finding: **NR3C2** (mineralocorticoid receptor — a known heart failure drug target) was identified as the master regulator of the healthy vCM1 state. Its activity decreases as cardiomyocytes become stressed.

### Finding 5 — Fibroblast Differentiation

![Fibroblast States](figures/fig6a_fibroblast_states.png)

Four fibroblast states were found:
- **Fib1** — SCARA5+ progenitor fibroblasts (healthy, quiescent)
- **Fib2** — POSTN+COL1A1+ myofibroblasts (activated, disease-associated)
- Fib1 differentiates into Fib2 during cardiac injury

![Fibroblast Markers](figures/fig6b_fibroblast_markers_spatial.png)

**KLF4** was identified as a key inhibitor of fibroblast activation (regulates Fib1). **TEAD3** and **GLI2** were identified as drivers of myofibroblast differentiation (Fib2).

### Finding 6 — SPP1+ Macrophages Drive Fibrosis

![Myeloid States](figures/fig6j_myeloid_markers_spatial.png)

![SPP1 Colocalisation](figures/fig6n_SPP1_myofib_coloc.png)

This is the most clinically important finding. **SPP1+ macrophages** (a phagocytic macrophage population enriched in ischaemic zones) were found to spatially co-localise with myofibroblasts and appear to drive cardiac fibrosis. This interaction was validated by RNA in situ hybridisation in 26 independent patient samples.

![SPP1 Correlation](figures/fig6n_SPP1_myofib_correlation.png)

### Summary Comparison — Paper vs Our Reproduction

![Comparison Table](figures/comparison_table.png)

![Combined Results](figures/combined_key_results.png)

---

## ⚠️ Reproduction Notes & Deviations from Original

Due to practical constraints (internet bandwidth, compute resources), our reproduction used a subset of the original data. Here is a transparent account of what we used vs what the paper used:

| Aspect | Original Paper | Our Reproduction | Impact |
|--------|---------------|-----------------|--------|
| Data used | 31 samples, all modalities | 1 Visium slide (P17 control, 75 MB) | Figures show 1 sample not all |
| snRNA-seq | 191,795 nuclei (7.9 GB) | Cell type scores from Visium deconvolution | Cell types still correctly identified |
| snATAC-seq | 46,086 nuclei (13.1 GB) | Not downloaded (too large) | GRN analysis not reproduced |
| CM states | 5 states across all zones | 2 states (control only) | Expected — need ischaemic data for vCM3 |
| Cell niches | 9 niches (all samples) | 5 niches (1 slide) | Core concept demonstrated |
| Batch correction | Harmony across 23 patients | Not needed (1 patient) | N/A |

**Why these choices are valid:** The Visium h5ad files already contain the cell2location deconvolution scores from the full analysis pipeline. So even though we use one slide, the cell type assignments were computed using the full snRNA-seq atlas. This means our spatial figures are biologically accurate — we are simply visualising one representative slide rather than all 31.

---

## 🚀 How to Reproduce

### Option 1 — Google Colab (Recommended)
Click any notebook link below to open directly in Colab:

| Notebook | Description | Colab Link |
|----------|-------------|------------|
| 01 | Data Download & QC | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/abidhussainbalti/spatial-multiomics-myocardial-infarction/blob/main/notebooks/01_data_download_QC.ipynb) |
| 02 | Cell Type UMAP | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/abidhussainbalti/spatial-multiomics-myocardial-infarction/blob/main/notebooks/02_snRNAseq_UMAP.ipynb) |
| 03 | Spatial Transcriptomics | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/abidhussainbalti/spatial-multiomics-myocardial-infarction/blob/main/notebooks/03_spatial_transcriptomics.ipynb) |
| 04 | Cardiomyocyte States | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/abidhussainbalti/spatial-multiomics-myocardial-infarction/blob/main/notebooks/04_cardiomyocyte_states.ipynb) |
| 05 | Fibroblast & Myeloid | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/abidhussainbalti/spatial-multiomics-myocardial-infarction/blob/main/notebooks/05_fibroblast_myeloid.ipynb) |
| 06 | Summary Figures | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/abidhussainbalti/spatial-multiomics-myocardial-infarction/blob/main/notebooks/06_summary_figures.ipynb) |

### Option 2 — Local Installation
```bash
# Clone repository
git clone https://github.com/abidhussainbalti/spatial-multiomics-myocardial-infarction.git
cd spatial-multiomics-myocardial-infarction

# Create conda environment
conda env create -f environment/environment.yml
conda activate spatial-mi

# Download data
cd scripts && bash download_data.sh

# Run notebooks
jupyter notebook notebooks/
```

---

## 📦 Data Sources

| Dataset | Size | Link |
|---------|------|------|
| snRNA-seq processed | 7.9 GB | [Zenodo 6578047](https://zenodo.org/record/6578047) |
| snATAC-seq processed | 13.1 GB | [Zenodo 6578047](https://zenodo.org/record/6578047) |
| Visium spatial (all slides) | ~4 GB total | [Zenodo 6578047](https://zenodo.org/record/6578047) |
| Raw CellRanger outputs | varies | [Zenodo 6578553](https://zenodo.org/record/6578553) |
| Interactive browser | online | [CellXGene](https://cellxgene.cziscience.com/collections/8191c283-0816-424b-9b61-c3e1d6258a77) |

**For this reproduction we used:** `Visium_control_P17.h5ad` (75 MB) — the smallest control slide available.

---

## 📖 References

1. Kuppe C, Ramirez Flores RO, Li Z, et al. Spatial multi-omic map of human myocardial infarction. *Nature* 2022;608:766–777.
2. Litviňuková M, et al. Cells of the adult human heart. *Nature* 2020;588:466–472.
3. Kleshchevnikov V, et al. Cell2location maps fine-grained cell types in spatial transcriptomics. *Nature Biotechnology* 2022;40:661–671.
4. Korsunsky I, et al. Fast, sensitive and accurate integration of single-cell data with Harmony. *Nature Methods* 2019;16:1289–1296.
5. Wolf FA, Angerer P, Theis FJ. SCANPY: large-scale single-cell gene expression data analysis. *Genome Biology* 2018;19:15.

---

## 👤 Author

**Abid Hussain**  
Reproduction project for academic coursework  
Data Science & Bioinformatics  
GitHub: [@abidhussainbalti](https://github.com/abidhussainbalti)

---

*This repository is an academic reproduction project. All original data and findings belong to Kuppe et al. 2022.*

📄 **Read the original paper:** https://pubmed.ncbi.nlm.nih.gov/35948637/
