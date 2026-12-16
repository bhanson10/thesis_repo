% chA_fig1_mvggd.m

clearvars; close all; clc; 

% inputs
mu = [1 -1]; Sigma = [.9 .4; .4 .3]; beta = [0.75, 1, 2]; 

% grid to evaluate P(X) on
[X1, X2] = meshgrid(linspace(-1, 3, 100)', linspace(-2.5, 0.5, 100)'); 
X = [X1(:) X2(:)]; xL = [min(X(:, 1)), max(X(:, 1))]; yL = [min(X(:, 2)), max(X(:, 2))];

% plotting
figure("Position", [300, 300, 1000, 300]); hold on; 
tiledlayout(1, 3, "TileSpacing", "compact", "Padding", "compact");

ax = gobjects(1, 3);
cmin = inf;
cmax = -inf;

for i = 1:3
    ax(i) = nexttile; box on; hold on; axis equal;
    set(gca, "FontName", "times", "FontSize", 24, "LineWidth", 2);
    
    P = mvggd(X, mu, Sigma, beta(i));
    surf(X1, X2, reshape(P, 100, 100), "EdgeColor", "none");
    
    xlabel("$x$", "FontSize", 28, "interpreter", "latex"); xlim(xL); 
    ylabel("$y$", "FontSize", 28, "interpreter", "latex"); ylim(yL);
    title("$\beta = $" + num2str(beta(i)), "FontSize", 28, "interpreter", "latex");

    cmin = min(cmin, min(P)); cmax = max(cmax, max(P));
end

set(ax, "CLim", [cmin, cmax]);
cmap = colormap(slanCM("bubblegum")); 
cb = colorbar;
cb.Layout.Tile = "east";
cb.Label.String = "$p$";
cb.Label.Interpreter = "latex";
cb.Label.FontSize = 28;