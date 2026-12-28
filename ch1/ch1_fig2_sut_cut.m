% ch1_fig2_sut_cut.m

clearvars; close all; clc; 

% inputs
load("colors.mat"); 
mu = [1; -1]; S = [1 0.4; 0.4 1];

% transforms
[Z, W]   = mssp(mu, S, 0.8, 2, 0);
[Z6, W6] = cut6(mu, S); 

% plotting
figure("Position", [300, 300, 850, 450]); hold on; 
tiledlayout(1, 2, "TileSpacing", "compact", "Padding", "none");

nexttile(1); hold on; box on; axis equal; 
set(gca, "FontName", "times", "FontSize", 24, "LineWidth", 2);
xlabel("$x$", "Interpreter", "latex", "FontSize", 28);
ylabel("$y$", "Interpreter", "latex", "FontSize", 28);
scatter(Z(:, 1), Z(:, 2), 300, 'filled', "d", "MarkerFaceColor", hanred, "DisplayName", "SUT");
plot_gaussian_ellipsoid(mu, S); 
xlim([-3.5, 5.25]); ylim([-5.25, 3.25]); 

nexttile(2); hold on; box on; axis equal; 
set(gca, "FontName", "times", "FontSize", 24, "LineWidth", 2);
xlabel("$x$", "Interpreter", "latex", "FontSize", 28);
ylabel("$y$", "Interpreter", "latex", "FontSize", 28);
scatter(Z6(:, 1), Z6(:, 2), 500, 'filled', "pentagram", "MarkerFaceColor", hanred, "DisplayName", "CUT6");
plot_gaussian_ellipsoid(mu, S); 
xlim([-3.5, 5.25]); ylim([-5.25, 3.25]); 

% legend
LH(1) = plot(nan, nan, "d", "LineStyle", "none", "MarkerFaceColor", hanred, "MarkerEdgeColor", hanred, "MarkerSize", 14);
L{1} = "SUT";
LH(2) = plot(nan, nan, "pentagram", "LineStyle", "none", "MarkerFaceColor", hanred, "MarkerEdgeColor", hanred, "MarkerSize", 18);
L{2} = "CUT6";
LH(3) = plot(nan, nan, "Color", hanred, "Marker", "none", "LineStyle", "-", "LineWidth", 4);
L{3} = "$3\sigma$ covariance";
leg = legend(LH, L, "FontSize", 24, "FontName", "times", "Interpreter", "latex", ...
             "LineWidth", 2, "Orientation", "horizontal");
leg.IconColumnWidth = 45; 
leg.Layout.Tile = 'north';