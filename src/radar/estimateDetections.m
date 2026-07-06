function detection = estimateDetections(cfar, radar, cfg)

detection.range = radar.rangeAxis(radar.rangeShow(cfar.bins));
detection.velocity = zeros(size(cfar.bins));

for k = 1:numel(cfar.bins)
    globalBin = radar.rangeShow(cfar.bins(k));
    [~, velocityIndex] = max(radar.power(globalBin,:));
    detection.velocity(k) = radar.velocityAxis(velocityIndex);
end

nTargets = numel(radar.trueRange);
used = false(numel(cfar.bins), 1);
detection.match = nan(nTargets, 1);

rangeTolerance = max(1, 8*cfg.c/(2*cfg.Fs));
velocityTolerance = 2.5*radar.velocityBin;

for t = 1:nTargets
    available = find(~used);

    if isempty(available)
        continue;
    end

    [rangeError, localIndex] = min(abs(detection.range(available) - radar.trueRange(t)));
    d = available(localIndex);

    velocityError = abs(detection.velocity(d) - radar.trueVelocity(t));

    if rangeError <= rangeTolerance && velocityError <= velocityTolerance
        detection.match(t) = d;
        used(d) = true;
    end
end

detection.truePositives = sum(~isnan(detection.match));
detection.misses = nTargets - detection.truePositives;
detection.falseAlarms = sum(~used);

detection.estimatedRange = nan(nTargets,1);
detection.estimatedVelocity = nan(nTargets,1);

for t = 1:nTargets
    if ~isnan(detection.match(t))
        d = detection.match(t);
        detection.estimatedRange(t) = detection.range(d);
        detection.estimatedVelocity(t) = detection.velocity(d);
    end
end
end
