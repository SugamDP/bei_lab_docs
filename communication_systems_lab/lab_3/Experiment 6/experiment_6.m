%% Experiment 6: Eye Diagram Analysis
% Name: Sugam Dev Pant
% Roll No: HCE079BEI016
% Department: Electronics, Communication and Information Engineering
% Institution: Institute of Engineering (IOE), TU

clc; clear; close all;

%% ---- Parameters ----
N_bits = 500;       % Number of bits
sps = 16;           % Samples per symbol
SNR_dB = 15;        % Signal-to-noise ratio (dB)
alpha = 0.35;       % Raised-cosine roll-off factor
span = 6;           % Filter span in symbols

%% ---- Generate random BPSK data ----
data_bits = randi([0 1], 1, N_bits);
symbols = 2*data_bits - 1; % BPSK: 0 -> -1, 1 -> +1

%% ---- Upsample ----
x_up = upsample(symbols, sps);

%% ---- Raised-Cosine Filter ----
rcos_filt = rcosdesign(alpha, span, sps, 'sqrt');

% Apply filter (matched filter at transmitter)
x_filt = filter(rcos_filt, 1, x_up);

% Delay compensation
delay = floor(span * sps / 2);

%% ---- Add AWGN noise ----
signal_power = mean(abs(x_filt).^2);
noise_var = signal_power / (10^(SNR_dB/10));
noise = sqrt(noise_var) * randn(size(x_filt));
x_rx = x_filt + noise;

% Apply matched filter at receiver
x_mf = filter(rcos_filt, 1, x_rx);

% Remove filter delay
x_mf_cut = x_mf(2*delay+1 : end);

%% ---- Draw Eye Diagram (Manual Plotting) ----
eye_len = 2 * sps; % 2 symbol periods per trace
n_traces = floor(length(x_mf_cut) / eye_len) - 1;
t_eye = linspace(0, 2, eye_len); % Normalized time (0 to 2T)

figure('Name','Eye Diagram','NumberTitle','off','Position',[100 50 800 650]);

subplot(2,1,1);
for k = 1:n_traces
    seg = x_mf_cut((k-1)*eye_len + 1 : k*eye_len);
    plot(t_eye, seg, 'b', 'LineWidth', 0.4, 'Color', [0 0.4 0.8 0.2]);
    hold on;
end
xline(1, '--r', 'LineWidth', 1.5, 'Label', 'Sampling Instant');
xlabel('Time (Symbol Periods)');
ylabel('Amplitude');
% Corrected title for Alpha display
title(sprintf('Eye Diagram (SNR = %d dB, \\alpha = %.2f)', SNR_dB, alpha), 'Interpreter', 'tex');
grid on;

%% ---- Eye Diagram with higher noise (ISI effect) ----
SNR_low = 8;
noise_lo = sqrt(signal_power / 10^(SNR_low/10)) * randn(size(x_filt));
x_rx_lo = x_filt + noise_lo;
x_mf_lo = filter(rcos_filt, 1, x_rx_lo);
x_mf_lo = x_mf_lo(2*delay+1 : end);

subplot(2,1,2);
for k = 1:n_traces
    if (k-1)*eye_len + eye_len <= length(x_mf_lo)
        seg = x_mf_lo((k-1)*eye_len + 1 : k*eye_len);
        plot(t_eye, seg, 'r', 'LineWidth', 0.4, 'Color', [0.8 0.1 0.1 0.2]);
        hold on;
    end
end
xline(1, '--k', 'LineWidth', 1.5, 'Label', 'Sampling Instant');
xlabel('Time (Symbol Periods)');
ylabel('Amplitude');
title(sprintf('Eye Diagram (SNR = %d dB -- More Noise / ISI)', SNR_low));
grid on;

sgtitle(['Eye Diagram Analysis - ', 'Sugam Dev Pant (HCE079BEI016)'], ...
    'FontSize', 13, 'FontWeight', 'bold');

%% ---- Effect of Roll-off Factor ----
figure('Name','Effect of Roll-off','NumberTitle','off','Position',[100 50 900 600]);
alphas = [0.1, 0.35, 0.75, 1.0];
titles_a = {'\alpha = 0.1 (Narrow BW)', '\alpha = 0.35', '\alpha = 0.75', '\alpha = 1.0 (Wide BW)'};

for ai = 1:4
    rc = rcosdesign(alphas(ai), span, sps, 'sqrt');
    % Simulate full link: TX Filter -> RX Filter (Matched Filtering)
    xf = filter(rc, 1, x_up);
    xf = filter(rc, 1, xf); 
    xf = xf(2*delay+1: end);
    
    subplot(2,2, ai);
    % Plot a subset of traces for clarity
    for k = 1:min(n_traces, 100)
        seg = xf((k-1)*eye_len + 1 : k*eye_len);
        plot(t_eye, seg, 'Color', [0.2 0.2 0.2 0.2], 'LineWidth', 0.3);
        hold on;
    end
    xline(1, '--r', 'LineWidth', 1.2);
    title(titles_a{ai}, 'Interpreter', 'tex');
    xlabel('T'); ylabel('Amplitude'); grid on;
    ylim([-1.8 1.8]);
end

sgtitle(['Effect of Roll-off Factor (\alpha) on Eye Opening - ', 'Sugam Dev Pant'], ...
    'FontSize', 12, 'FontWeight', 'bold');