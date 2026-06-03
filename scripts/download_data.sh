#!/bin/bash
# Data Download Script
# Paper: Kuppe et al., Nature 2022
# Downloads smallest Visium files used in this reproduction

echo "Creating data directory..."
mkdir -p ../data/spatial

echo "Downloading Visium_control_P17.h5ad (78 MB)..."
wget -P ../data/spatial/ "https://zenodo.org/record/6578047/files/Visium_control_P17.h5ad"

echo "Downloading Visium_RZ_P11.h5ad (74 MB)..."
wget -P ../data/spatial/ "https://zenodo.org/record/6578047/files/Visium_RZ_P11.h5ad"

echo "Downloading Visium_FZ_P18.h5ad (66 MB)..."
wget -P ../data/spatial/ "https://zenodo.org/record/6578047/files/Visium_FZ_P18.h5ad"

echo ""
echo "All files downloaded. Total ~218 MB"
echo "Full dataset (25.4 GB) available at: https://zenodo.org/record/6578047"
