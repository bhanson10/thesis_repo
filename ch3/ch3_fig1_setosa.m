% ch3_fig1_setosa.m

clearvars; close all; clc; 

% inputs
load colors.mat
load fisheriris

% looking at setosa dataset
x = meas(species == "setosa", :); 

% plotting
f = figure; hold on; box on; set(gca, "FontName", "times", "FontSize", 24, "LineWidth", 2);
scatter(x(:,1), x(:,2), 150, hanred, "filled");
xlabel("Sepal length (cm)", "FontSize", 28); 
ylabel("Sepal width (cm)", "FontSize", 28);