% chA_fig2_mvggdaf_2d.m

clearvars; close all; clc; 

% inputs
mu = [1 -1]; Sigma = [1 0.4; 0.4 1]; beta = [3 1; 1 3; 2 0.5]; 

% grid to evaluate P(X) on
[X1, X2] = meshgrid(linspace(-1, 3, 100)', linspace(-3, 1, 100)'); 
X = [X1(:) X2(:)]; xL = [min(X(:, 1)), max(X(:, 1))]; yL = [min(X(:, 2)), max(X(:, 2))];

% plotting
figure("Position", [300, 300, 1215, 330]); hold on; 
tiledlayout(1, 3, "TileSpacing", "compact", "Padding", "none");

for i = 1:3
    nexttile; box on; hold on; axis equal;
    set(gca, "FontName", "times", "FontSize", 24, "LineWidth", 2);
    
    P = mvggdaf(X, mu, Sigma, beta(i, :)');
    contour(X1, X2, reshape(P, 100, 100), 5, 'LineWidth', 2);
    
    xlabel("$x$", "FontSize", 28, "interpreter", "latex"); xlim(xL); 
    ylabel("$y$", "FontSize", 28, "interpreter", "latex"); ylim(yL);
    title("$\mathbf{\beta} = [" + num2str(beta(i, 1)) + "," + num2str(beta(i, 2)) + "]$" ...
           , "FontSize", 28, "interpreter", "latex");

    cmap = colormap(slanCM("bubblegum")); 
    cb = colorbar;
    cb.Label.String = "$p$";
    cb.Label.Interpreter = "latex";
    cb.Label.FontSize = 28;
end