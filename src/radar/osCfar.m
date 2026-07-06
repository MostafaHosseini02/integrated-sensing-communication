function cfar = osCfar(profile, cfg)

n = numel(profile);
cfar.threshold = nan(n,1);
cfar.noise = nan(n,1);
cfar.raw = false(n,1);

for cut = 1:n
    left = cut-cfg.NGuard-cfg.NTrain : cut-cfg.NGuard-1;
    right = cut+cfg.NGuard+1 : cut+cfg.NGuard+cfg.NTrain;

    left = left(left >= 1 & left <= n);
    right = right(right >= 1 & right <= n);

    train = [profile(left); profile(right)];

    if numel(train) < 10
        continue;
    end

    train = sort(train);
    rankIndex = round(cfg.rankFraction*numel(train));
    rankIndex = max(1, min(rankIndex, numel(train)));

    cfar.noise(cut) = train(rankIndex);
    cfar.threshold(cut) = cfg.thresholdScale*cfar.noise(cut);

    cfar.raw(cut) = profile(cut) > cfar.threshold(cut) ...
        && profile(cut) > cfg.ampGate;
end

rawBins = find(cfar.raw);
cfar.bins = [];

if isempty(rawBins)
    return;
end

group = rawBins(1);

for k = 2:numel(rawBins)
    if rawBins(k) - group(end) <= cfg.minSepBins
        group(end+1) = rawBins(k); %#ok<AGROW>
    else
        [~, idx] = max(profile(group));
        cfar.bins(end+1) = group(idx); %#ok<AGROW>
        group = rawBins(k);
    end
end

[~, idx] = max(profile(group));
cfar.bins(end+1) = group(idx);
end
