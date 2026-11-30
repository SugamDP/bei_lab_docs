%% Experiment 3: Differential Pulse Code Modulation (DPCM)
% Name: Sugam Dev Pant
% Roll No: HCE079BEI016

clc; clear; close all;

%% ---- Parameters ----
fm = 1;              % Signal frequency (Hz)
fs = 32;             % Sampling frequency
n = 3;               % Bits for difference encoding
L = 2^n;             % Quantization levels for difference
A = 1;               % Amplitude

%% ---- Original signal (sampled) ----
t = 0 : 1/fs : 1 - 1/fs;
x = A * sin(2*pi*fm * t);
N = length(x);

%% ---- DPCM Encoder ----
x_pred = zeros(1, N);  % Predicted values
e = zeros(1, N);       % Prediction error
e_q = zeros(1, N);     % Quantized error
x_recon = zeros(1, N); % Reconstructed (encoder side)

% Quantizer parameters for difference signal
d_max = 2*A;
delta = d_max / (L / 2);

for k = 1:N
    % Predict from previous reconstructed sample
    if k == 1
        x_pred(k) = 0;
    else
        x_pred(k) = x_recon(k-1);
    end
    
    % Compute error
    e(k) = x(k) - x_pred(k);
    
    % Quantize error
    level = round(e(k) / delta);
    level = max(min(level, L/2 - 1), -L/2); % Clip to quantization range
    e_q(k) = level * delta;
    
    % Reconstruct
    x_recon(k) = x_pred(k) + e_q(k);
end

%% ---- DPCM Decoder (identical to encoder reconstruction) ----
x_dec = zeros(1, N);
x_pred_dec = zeros(1, N);

for k = 1:N
    if k == 1
        x_pred_dec(k) = 0;
    else
        x_pred_dec(k) = x_dec(k-1);
    end
    x_dec(k) = e_q(k) + x_pred_dec(k);
end

%% ---- Errors and SQNR ----
error_dpcm = x - x_dec;

SQNR_dpcm = 10 * log10(mean(x.^2) / mean(error_dpcm.^2));
fprintf('DPCM SQNR: %.2f dB (with %d bits)\n', SQNR_dpcm, n);

%% ---- Plot ----
figure('Name','DPCM','NumberTitle','off','Position',[100 50 900 650]);

subplot(4,1,1);
plot(t, x, 'b', 'LineWidth', 1.5);
title('Original Sampled Signal');
ylabel('Amplitude'); grid on;

subplot(4,1,2);
stem(t, e, 'g', 'filled', 'MarkerSize', 4);
hold on;
stem(t, e_q, 'r', 'filled', 'MarkerSize', 4);
legend('Error e[n]', 'Quantized Error e_q[n]');
title('Prediction Error and Quantized Error');
ylabel('Amplitude'); grid on;

subplot(4,1,3);
plot(t, x, 'b--', 'LineWidth', 1.2); hold on;
plot(t, x_dec, 'r', 'LineWidth', 1.5);
legend('Original', 'DPCM Decoded');
title(sprintf('Reconstructed Signal (SQNR = %.2f dB)', SQNR_dpcm));
ylabel('Amplitude'); grid on;

subplot(4,1,4);
plot(t, error_dpcm, 'k', 'LineWidth', 1.2);
title('Reconstruction Error');
ylabel('Error'); xlabel('Time (s)'); grid on;

sgtitle(['Differential Pulse Code Modulation (DPCM) - ', 'Sugam Dev Pant (HCE079BEI016)'], ...
    'FontSize', 13, 'FontWeight', 'bold');