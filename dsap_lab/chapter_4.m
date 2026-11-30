clc;
clear;
close all;

w = 0:30:360;

Phase = atand((2.7573*sind(w-180)) ./ ...
              (1-2.7573*cosd(w-180))) ...
      + atand((1.0431*sind(w-68.77)) ./ ...
              (1-1.0431*cosd(w-68.77))) ...
      + atand((1.0431*sind(w+68.77)) ./ ...
              (1-1.0431*cosd(w+68.77)));

T = table(w.', Phase.', ...
    'VariableNames', {'Frequency_deg','Phase_deg'});

disp(T);

figure;
plot(w, Phase, '-o', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (degrees)');
ylabel('Phase (degrees)');
title('Phase Response');
xticks(0:30:360);