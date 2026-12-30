function p = theory_ber(name, channel, ebn0dB)
% Closed-form bit error rate for Gray-coded constellations.
    g = 10.^(ebn0dB/10);
    if strcmp(channel, 'rayleigh')
        F = @(c) 0.5 * (1 - sqrt(c ./ (2 + c)));     % E{Q(sqrt(c |h|^2))}
    else
        F = @(c) 0.5 * erfc(sqrt(c / 2));            % Q(sqrt(c))
    end
    switch name
        case {'BPSK', 'QPSK'}
            p = F(2*g);
        case '16QAM'
            p = 0.75*F(0.8*g) + 0.5*F(7.2*g) - 0.25*F(20*g);
        otherwise
            error('Unknown modulation: %s', name);
    end
end
