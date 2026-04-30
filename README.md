This repository contains the python codes to simulate the dynamics of bacterial communities with species that can communicate through Quorum Sensing (QS).

Authors: Ivan Lechuga and James Boedicker.

The file LVQS_model contains the basic model that captures QS as density dependent interaction parameters. The code allows to generate data for different parameters considered as variables (the density activation threshold is shown as an example). This model considers a fitness cost to QS that can be activated with a binary variable. It generates the data for Figures 2, 3A, 5, 6, 7 and 8 of the main manuscript. Also shows the code to generate Figure 1d of the manuscript. The files beta_fig1.npy and qs_list_figure_1.npy neccesary to reproduce figure 1d are uploaded to the repository.

The file LVQS_cheating shows the code to include a QS strain that does not pay the fitness cost of QS. Generates data for Figure 3C.

The file LVQS_antifragility contains the code to increase the variability of QS species within the community and generate the data for testing antifragility in the LVQS model with no cost. Generates data for Figure 4.

The file LVQS_data_analysis_figures has the code used to analyse the data generated with our model. It generates data for figures 2a,2d, and 4b. It plots Figures 2b, 2b, 2e, 2f, 3a, 3c, 4a, 5, 7 and 8.

The file LVLVQSScatter.m plots Figure 6. It uses data for figure 2a available in file figure2a_data.csv.

The file figures_data.xslx contains the data to generate figures. First collumn is x axis variable, y axis variables follow next together with their error bars. Figures 2a, 2d and 4b are generated using the corresponding data set figure##_data.csv in the dabest script that can be obteined from Ho, et. al. Nature Methods (2019).
