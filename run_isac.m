clear; clc; close all;

root = fileparts(mfilename('fullpath'));
if isempty(root)
    root = pwd;
end

addpath(fullfile(root, 'config'));
addpath(genpath(fullfile(root, 'src')));

cfg = projectConfig();
rng(cfg.seed, 'twister');

setupFigures();

resultsFolder = fullfile(root, cfg.resultsFolder);
if ~exist(resultsFolder, 'dir')
    mkdir(resultsFolder);
end

txData = makeTxData(cfg);
[decodedData, rangeMatrix] = runIsac(cfg, txData);

comm = communicationMetrics(txData, decodedData, cfg);
radar = rangeDoppler(rangeMatrix, cfg);
cfar = osCfar(radar.profile, cfg);
detection = estimateDetections(cfar, radar, cfg);

printSummary(comm, detection, cfg);

plotCommunication(comm, cfg, resultsFolder);
plotRangeProcessing(rangeMatrix, radar, cfg, resultsFolder);
plotRangeDoppler(radar, detection, cfg, resultsFolder);
plotCfar(radar, cfar, detection, cfg, resultsFolder);
