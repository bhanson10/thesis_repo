% chA_fig2_mvggdaf_3d.m

clearvars; close all; clc; 

% inputs
mu = [1 -1 0]; Sigma = [1.0 0.4 0.2; 0.4 1.0 -0.3; 0.2 -0.3 1.0];
beta = [3 1 0.5; 2 2 0.5; 0.5 3 3];

% grid to evaluate P(X) on
x1 = linspace(mu(1) - 2.5, mu(1) + 2.5, 50);
x2 = linspace(mu(2) - 2.5, mu(2) + 2.5, 50);
x3 = linspace(mu(3) - 2.5, mu(3) + 2.5, 50);
[X1, X2, X3] = meshgrid(x1, x2, x3);
X = [X1(:) X2(:) X3(:)];
xL = [min(x1), max(x1)];
yL = [min(x2), max(x2)];
zL = [min(x3), max(x3)];

% plotting
figure("Position", [200, 200, 1350, 420]);
tiledlayout(1, 3, "TileSpacing", "compact", "Padding", "compact");

isovals = [0.15, 0.40, 0.70];         
alphas   = [0.68, 0.40, 0.22];         
for i = 1:3
    nexttile; box on; grid on; hold on; axis equal;
    set(gca, "FontName", "times", "FontSize", 20, "LineWidth", 1.5);

    P = mvggdaf(X, mu, Sigma, beta(i, :)); P = reshape(P, size(X1));
    for k = 1:numel(isovals)
        isosurface(X1, X2, X3, P, isovals(k) * max(P, [], "all"), ...
            "HandleVisibility","off"); alpha(alphas(k));
    end

    xlabel("$x$", "FontSize", 28, "Interpreter", "latex"); xlim(xL);
    ylabel("$y$", "FontSize", 28, "Interpreter", "latex"); ylim(yL);
    zlabel("$z$", "FontSize", 28, "Interpreter", "latex"); zlim(zL);
    title("$\beta = [" + num2str(beta(i, 1)) + "," + ...
          num2str(beta(i, 2)) + "," + num2str(beta(i, 3)) + "]$", ...
          "FontSize", 28, "Interpreter", "latex");
    
    cmap = colormap(slanCM("bubblegum")); 
    cb = colorbar;
    cb.Label.String = "$p$";
    cb.Label.Interpreter = "latex";
    cb.Label.FontSize = 28;

    view(3);
    camlight("headlight");
    lighting gouraud;
end