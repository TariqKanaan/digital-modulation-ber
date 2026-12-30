% Basic checks: run this file from the project root.
addpath('src');
mods = {'BPSK', 'QPSK', '16QAM'};
for m = 1:numel(mods)
    k = bits_per_symbol(mods{m});
    all_bits = (dec2bin(0:2^k-1, k) == '1')';
    s = modulate(all_bits, mods{m});
    assert(isequal(demodulate(s, mods{m}), all_bits), 'round trip failed');
    assert(abs(mean(abs(s).^2) - 1) < 1e-12, 'average energy is not 1');
    % Gray property: nearest neighbours differ in exactly one bit
    D = abs(bsxfun(@minus, s.', s));
    dmin = min(D(D > 1e-9));
    [a, b] = find(abs(D - dmin) < 1e-9);
    assert(all(sum(all_bits(:,a) ~= all_bits(:,b), 1) == 1), 'mapping is not Gray');
    fprintf('%-6s OK\n', mods{m});
end
p = simulate_ber('BPSK', 'awgn', 4, 2000, 1e7);
assert(abs(p / theory_ber('BPSK', 'awgn', 4) - 1) < 0.1, 'simulation far from theory');
disp('All tests passed.');
