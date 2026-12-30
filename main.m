% Bit error rate of BPSK, QPSK and 16-QAM over AWGN and flat Rayleigh fading.
% Run from the project root (MATLAB or GNU Octave, no toolboxes).
clear; close all; clc;
addpath('src');
if exist('rng') > 0, rng(1); else, rand('state', 1); randn('state', 1); end
if ~exist('figures', 'dir'), mkdir('figures'); end
if ~exist('results', 'dir'), mkdir('results'); end

mods     = {'BPSK', 'QPSK', '16QAM'};
channels = {'awgn', 'rayleigh'};
ranges   = {0:2:10, 0:5:30};     % Eb/N0 (dB) for each channel
minErrors = 500;                 % stop a point after this many bit errors ...
maxBits   = 2e7;                 % ... or after this many bits
marks = {'o', 's', '^'};
cols  = {[0 0.45 0.74], [0.85 0.33 0.1], [0.47 0.67 0.19]};

fid = fopen(fullfile('results', 'ber_results.csv'), 'w');
fprintf(fid, 'channel,modulation,ebn0_db,simulated,theory,errors,bits\n');

for c = 1:numel(channels)
    ebn0 = ranges{c};
    f = figure('visible', 'off');
    h = zeros(1, numel(mods));
    for m = 1:numel(mods)
        ber = zeros(size(ebn0));
        for k = 1:numel(ebn0)
            [ber(k), nErr, nBits] = simulate_ber(mods{m}, channels{c}, ebn0(k), minErrors, maxBits);
            th = theory_ber(mods{m}, channels{c}, ebn0(k));
            fprintf('%-8s %-6s %2d dB  sim %.3e  theory %.3e  (%d errors)\n', ...
                    channels{c}, mods{m}, ebn0(k), ber(k), th, nErr);
            fprintf(fid, '%s,%s,%d,%.4e,%.4e,%d,%d\n', ...
                    channels{c}, mods{m}, ebn0(k), ber(k), th, nErr, nBits);
        end
        x = linspace(ebn0(1), ebn0(end), 200);
        semilogy(x, theory_ber(mods{m}, channels{c}, x), '-', 'color', cols{m}); hold on;
        h(m) = semilogy(ebn0, ber, marks{m}, 'color', cols{m});
    end
    grid on; xlabel('E_b/N_0 (dB)'); ylabel('Bit error rate');
    title(['BER over ' upper(channels{c}) ' (lines: theory, markers: simulation)']);
    legend(h, mods, 'location', 'southwest');
    save_figure(f, sprintf('%d_ber_%s', c + 1, channels{c}), [800 600]);
end
fclose(fid);

%% Received constellations at Eb/N0 = 14 dB (AWGN)
f = figure('visible', 'off');
for m = 1:numel(mods)
    k = bits_per_symbol(mods{m});
    s = modulate(rand(k, 1500) > 0.5, mods{m});
    N0 = 1 / (k * 10^(14/10));
    r = s + sqrt(N0/2) * (randn(size(s)) + 1i * randn(size(s)));
    subplot(1, 3, m); plot(real(r), imag(r), '.');
    axis([-1.6 1.6 -1.6 1.6]); axis square; grid on; title(mods{m});
end
save_figure(f, '1_constellations', [1100 400]);
