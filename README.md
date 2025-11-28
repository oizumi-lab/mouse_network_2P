# Code for "Single-cell resolution functional networks during unconsciousness are segregated into spatially intermixed modules"

This repository contains the MATLAB code to load the data and reproduce the figures presented in the paper.

## Data

Before running the scripts, please download `mouse_data.zip` from the following DOI: https://doi.org/10.5281/zenodo.17667863  
Unzip the archive, and move the extracted folder `mouse_data` into this repository at:  
`mouse_network_2P/mouse_data`

## Dependencies

We used the **Brain Connectivity Toolbox (BCT)** for calculating modularity: https://sites.google.com/site/bctnet/  
The BCT is already included in this repository at: `functions/2019_03_03_BCT/`  
No additional installation is required.

## Usage

- To see an example of how to load the time-series data recorded with two-photon calcium imaging, please run `load_data_demo.m`.
- To reproduce the figures from the paper, please run the scripts in the `plot_fig/` directory.
- To reproduce the analyses of the figures, please run the scripts in the `scripts/` directory.

