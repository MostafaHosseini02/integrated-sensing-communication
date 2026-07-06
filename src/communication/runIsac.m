function [decodedData, rangeMatrix] = runIsac(cfg, txData)

decodedData = cell(cfg.numUsers, 1);
for u = 1:cfg.numUsers
    decodedData{u} = zeros(cfg.numSymbols, cfg.NPerUser);
end

rangeMatrix = zeros(cfg.NfftCorr, cfg.numSymbols);

targetVelocity = cfg.targets(:,2);
dopplerHz = 2*targetVelocity*cfg.fc/cfg.c;
phaseStep = 2*pi*dopplerHz*cfg.Tsym;

for k = 1:cfg.numSymbols
    Xshared = zeros(1, cfg.HSize);

    for u = 1:cfg.numUsers
        codeBlock = cfg.H(cfg.userRows(u,:), :);
        Xshared = Xshared + txData{u}(k,:) * codeBlock;
    end

    Xfreq = zeros(1, cfg.M);
    Xfreq(cfg.n0 + 1 : cfg.n0 + cfg.HSize) = Xshared;

    xTx = real(ifft(Xfreq));
    xTxCp = [xTx(end-cfg.N_CP+1:end), xTx];

    signalPower = mean(xTxCp.^2);
    noisePower = signalPower / 10^(cfg.SNR_dB/10);
    xRxCp = xTxCp + sqrt(noisePower)*randn(size(xTxCp));

    Y = fft(hilbert(xRxCp(cfg.N_CP+1:end)));
    Yshared = Y(cfg.n0 + 1 : cfg.n0 + cfg.HSize);

    for u = 1:cfg.numUsers
        codeBlock = cfg.H(cfg.userRows(u,:), :);
        decodedData{u}(k,:) = Yshared * codeBlock.';
    end

    radarReference = xTxCp;
    radarPower = mean(abs(radarReference).^2);
    radarNoise = radarPower / 10^(cfg.SNR_radar_dB/10);

    xRadar = sqrt(radarNoise/2) * ...
        (randn(size(radarReference)) + 1j*randn(size(radarReference)));

    for t = 1:size(cfg.targets,1)
        delay = cfg.targets(t,1);
        amp = cfg.targets(t,3);
        phase = exp(1j*(phaseStep(t)*(k-1) + cfg.phaseNoiseStd*randn()));

        delayed = [zeros(1, delay), radarReference(1:end-delay)];
        xRadar = xRadar + amp*delayed*phase;
    end

    RX = fft(xRadar, cfg.NfftCorr);
    REF = fft(radarReference, cfg.NfftCorr);
    rangeMatrix(:,k) = ifft(RX.*conj(REF));
end
end
