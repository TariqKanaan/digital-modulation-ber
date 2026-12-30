function [ber, nErr, nBits] = simulate_ber(name, channel, ebn0dB, minErrors, maxBits)
% Monte Carlo estimate of the bit error rate. The receiver knows the fading gain.
    k = bits_per_symbol(name);
    N0 = 1 / (k * 10^(ebn0dB/10));       % symbol energy is 1
    block = 1e5;                         % symbols per iteration
    nErr = 0; nBits = 0;
    while nErr < minErrors && nBits < maxBits
        bits = rand(k, block) > 0.5;
        s = modulate(bits, name);
        n = sqrt(N0/2) * (randn(1, block) + 1i*randn(1, block));
        if strcmp(channel, 'rayleigh')
            g = (randn(1, block) + 1i*randn(1, block)) / sqrt(2);
            r = (g .* s + n) ./ g;       % zero-forcing with perfect channel knowledge
        else
            r = s + n;
        end
        nErr = nErr + sum(sum(demodulate(r, name) ~= bits));
        nBits = nBits + numel(bits);
    end
    ber = nErr / nBits;
end
