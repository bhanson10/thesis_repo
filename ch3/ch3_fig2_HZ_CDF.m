% ch3_fig2_HZ_CDF.m

clearvars; close all; clc; 

% inputs
load colors.mat
d = 6; 
n = 5000; 
a0 = 0.003;
x = 0.9:0.001:1.1;

% computing HZ^* and CDF
b    = 1/(sqrt(2))*((2*d + 1)/4)^(1/(d + 4))*(n^(1/(d + 4))); % smoothing parameter
a    = 1 + 2*b^2;
wb   = (1 + b^2)*(1 + 3*b^2); 
mu_h = 1 - a^(- d/2)*(1 + d*b^2/a + (d*(d + 2)*(b^4))/(2*a^2)); % HZ mean
s2_h  = 2*(1 + 4*b^2)^(- d/2) + 2*a^(-d)*(1 + (2*d*b^4)/a^2 + (3*d*...
       (d + 2)*b^8)/(4*a^4)) - 4*wb^(-d/2)*(1 + (3*d*b^4)/(2*wb) + (d*...
       (d + 2)*b^8)/(2*wb^2)); % HZ variance
HZ_s = mu_h * (1 + (s2_h / mu_h^2))^(-1/2) * exp(norminv(1 - a0) * sqrt(log(1 + (s2_h / mu_h^2))));
pmu = log(sqrt(mu_h^4/(s2_h + mu_h^2))); %lognormal HZ mean
psi = sqrt(log((s2_h + mu_h^2)/mu_h^2)); %lognormal HZ variance
p = logncdf(x, pmu, psi);

% plotting
f = figure; hold on; grid on; box on; f.Position = [254, 289, 1118, 443];
set(gca, "FontName", "times", "FontSize", 24, "LineWidth", 2);

f1 = fill([x(1), x(1), HZ_s, HZ_s], [0, 1, 1, 0], [0.8, 1, 0.8], "EdgeColor", "none", "HandleVisibility", "off"); 
f2 = fill([HZ_s, HZ_s, x(end), x(end)], [0, 1, 1, 0], [1, 0.8, 0.8], "EdgeColor", "none", "HandleVisibility", "off");
uistack(f1, 'bottom');
uistack(f2, 'bottom');
f1.FaceAlpha = 0.6; 
f2.FaceAlpha = 0.6; 
text(x(1)*1.001, 0.98, "Gaussian", 'HorizontalAlignment', 'left', ...
                 "Color", [0.1, 0.5, 0.1], 'VerticalAlignment', 'top', ...
                 "FontSize", 24, "FontName", "times");
text(x(end)*.999, 0.02, "Non-Gaussian", 'HorizontalAlignment', 'right', ...
                 "Color", [0.5, 0.1, 0.1], 'VerticalAlignment', 'bottom', ...
                 "FontSize", 24, "FontName", "times");
xline(HZ_s, "--", "$\mathrm{HZ}^* \ \{\alpha_0 = 0.003, \ d = 6, \ n = 5{,}000\}$", "LineWidth", 2, "Color", "k", "Interpreter", "latex", ...
      "LabelHorizontalAlignment", "left", "LabelVerticalAlignment", "middle", "FontSize", 18, "HandleVisibility", "off");
p_top = plot(x, p, "k", "LineStyle", "-", "LineWidth", 2); 
xlabel("$x$", "Interpreter", "latex", "FontSize", 28); 
ylabel("$F_{\mathrm{HZ}}(x)$", "Interpreter", "latex", "FontSize", 28); 
xlim([x(1), x(end)]);
