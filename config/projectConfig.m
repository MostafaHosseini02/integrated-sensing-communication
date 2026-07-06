function cfg = projectConfig(varargin)

cfg.seed = 2026;
cfg.saveFigures = true;
cfg.resultsFolder = 'results';

cfg.Fs = 2e9;
cfg.M = 2048;
cfg.N_CP = 1024;
cfg.n0 = 200;
cfg.numSymbols = 512;

cfg.SNR_dB = 0;
cfg.SNR_radar_dB = 10;

cfg.numUsers = 10;
cfg.NPerUser = 10;
cfg.HSize = 128;
cfg.H = hadamard(cfg.HSize) / sqrt(cfg.HSize);
cfg.qpskPhases = [0 pi/2 pi 3*pi/2];

cfg.userRows = zeros(cfg.numUsers, cfg.NPerUser);
for u = 1:cfg.numUsers
    cfg.userRows(u, :) = (u-1)*cfg.NPerUser + 1 : u*cfg.NPerUser;
end

cfg.c = 3e8;
cfg.fc = 5.8e9;

% [delay samples, velocity m/s, amplitude]
cfg.targets = [
    250,  180, 1.00;
    430,   90, 0.70;
    680,  -60, 0.45;
    900,   25, 0.88
];

cfg.maxDelay = max(cfg.targets(:,1));
cfg.rangeMargin = 250;
cfg.Tsym = (cfg.M + cfg.N_CP) / cfg.Fs;
cfg.phaseNoiseStd = 1 / sqrt(10^(cfg.SNR_radar_dB/10));

cfg.NfftCorr = 2^nextpow2(2*(cfg.M + cfg.N_CP) - 1);
cfg.NfftDoppler = 2^nextpow2(2*cfg.numSymbols);

cfg.NTrain = 40;
cfg.NGuard = 10;
cfg.rankFraction = 0.75;
cfg.thresholdScale = 3.5;
cfg.ampGate = 0.035;
cfg.minSepBins = 25;

cfg.figureFiles = {
    '01_cdma_qpsk_recovery.png'
    '02_matched_filter_range_response.png'
    '03_range_doppler_map.png'
    '04_os_cfar_detection.png'
};
end
