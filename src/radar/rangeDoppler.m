function radar = rangeDoppler(rangeMatrix, cfg)

window = hamming(cfg.numSymbols).';
rangeMatrix = bsxfun(@times, rangeMatrix, window);

doppler = fft(rangeMatrix, cfg.NfftDoppler, 2);
radar.power = fftshift(abs(doppler).^2, 2);

radar.rangeAxis = (0:cfg.NfftCorr-1)*cfg.c/(2*cfg.Fs);

bins = -cfg.NfftDoppler/2 : cfg.NfftDoppler/2 - 1;
radar.velocityAxis = bins*cfg.c/(2*cfg.fc*cfg.NfftDoppler*cfg.Tsym);

radar.velocityBin = abs(radar.velocityAxis(2) - radar.velocityAxis(1));
radar.rangeShow = 1:min(cfg.maxDelay + cfg.rangeMargin + 1, cfg.NfftCorr);

region = radar.power(radar.rangeShow,:);
radar.profile = max(region, [], 2);
radar.profile = radar.profile / max(radar.profile);

radar.trueRange = cfg.targets(:,1)*cfg.c/(2*cfg.Fs);
radar.trueVelocity = cfg.targets(:,2);
radar.trueAmplitude = cfg.targets(:,3);
end
