%% Line Coding Schemes
% Name: Sugam Dev Pant
% Roll No: HCE079BEI016

clc; clear; close all;

%% ---- Input data bits ----
data = [1 0 1 1 0 0 1 0]; % Binary data sequence
N = length(data);          % Number of bits
Tb = 1;                    % Bit duration (seconds)
fs = 100;                  % Samples per bit
t = 0 : 1/fs : N*Tb - 1/fs; % Time vector

%% ---- NRZ-L (Non-Return to Zero Level) ----
nrzl = zeros(1, N*fs);
for k = 1:N
    if data(k) == 1
        nrzl((k-1)*fs+1 : k*fs) = 1;
    else
        nrzl((k-1)*fs+1 : k*fs) = -1;
    end
end

%% ---- NRZ-I (Non-Return to Zero Inverted) ----
nrzi = zeros(1, N*fs);
level = -1; % Initial reference level
for k = 1:N
    if data(k) == 1
        level = -level; % Transition on '1'
    end
    nrzi((k-1)*fs+1 : k*fs) = level;
end

%% ---- RZ (Return to Zero) ----
rz = zeros(1, N*fs);
for k = 1:N
    if data(k) == 1
        rz((k-1)*fs+1 : (k-1)*fs + fs/2) = 1;
    else
        rz((k-1)*fs+1 : (k-1)*fs + fs/2) = -1;
    end
    % Second half is already zero from initialization
end

%% ---- Manchester ----
man = zeros(1, N*fs);
for k = 1:N
    if data(k) == 1
        man((k-1)*fs+1 : (k-1)*fs + fs/2) = -1;
        man((k-1)*fs + fs/2 + 1 : k*fs) = 1;
    else
        man((k-1)*fs+1 : (k-1)*fs + fs/2) = 1;
        man((k-1)*fs + fs/2 + 1 : k*fs) = -1;
    end
end

%% ---- Differential Manchester ----
dman = zeros(1, N*fs);
level = 1;
for k = 1:N
    if data(k) == 0
        level = -level; % Transition at start for '0'
    end
    dman((k-1)*fs+1 : (k-1)*fs + fs/2) = level;
    dman((k-1)*fs + fs/2 + 1 : k*fs) = -level;
    level = -level; % Mid-bit transition updates current level
end

%% ---- Plot all waveforms ----
figure('Name','Line Codes','NumberTitle','off','Position',[100 50 900 750]);

titles = {'NRZ-L', 'NRZ-I', 'RZ', 'Manchester', 'Diff. Manchester'};
signals = {nrzl, nrzi, rz, man, dman};

for i = 1:5
    subplot(5, 1, i);
    stairs(t, signals{i}, 'b', 'LineWidth', 1.5);
    ylim([-1.5 1.5]);
    xlim([0 N*Tb]);
    ylabel('Amplitude');
    title(titles{i});
    grid on;
    
    % Draw vertical dotted lines at bit boundaries
    for k = 1:N-1
        xline(k*Tb, '--r', 'LineWidth', 0.8);
    end
end

xlabel('Time (s)');
sgtitle(['Line Coding Schemes - ', 'Sugam Dev Pant (HCE079BEI016)'], ...
    'FontSize', 13, 'FontWeight', 'bold');