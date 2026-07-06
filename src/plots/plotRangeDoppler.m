function plotRangeDoppler(radar, detection, cfg, resultsFolder)

powerMap = radar.power(radar.rangeShow,:);
powerDb = 10*log10(powerMap/max(powerMap(:)) + eps);

velocityLimit = min(max(abs(radar.velocityAxis)), max(abs(radar.trueVelocity))+80);

fig = figure('Color', 'w', 'Position', [140 100 1100 610]);

imagesc(radar.velocityAxis, radar.rangeAxis(radar.rangeShow), powerDb);
axis xy;
colormap(gca, parula);
colorbar;
caxis([-45 0]);
hold on;

h1 = plot(radar.trueVelocity, radar.trueRange, 'w+', ...
    'MarkerSize', 12, 'LineWidth', 1.8);

h2 = [];
if ~isempty(detection.range)
    h2 = plot(detection.velocity, detection.range, 'ko', ...
        'MarkerSize', 8, 'LineWidth', 1.5, 'MarkerFaceColor', 'w');
end

for t = 1:numel(radar.trueRange)
    text(radar.trueVelocity(t)+7, radar.trueRange(t), sprintf('T%d', t), ...
        'Color', 'w', 'FontWeight', 'bold');
end

for d = 1:numel(detection.range)
    text(detection.velocity(d)+7, detection.range(d), sprintf('D%d', d), ...
        'Color', 'k', 'FontWeight', 'bold');
end

grid on;
xlim([-velocityLimit velocityLimit]);
xlabel('Radial velocity (m/s)');
ylabel('Range (m)');
title('Range-Doppler map');

if isempty(h2)
    legend(h1, {'True target'}, 'Location', 'southoutside');
else
    legend([h1 h2], {'True target', 'OS-CFAR estimate'}, ...
        'Location', 'southoutside');
end

savePng(fig, resultsFolder, '03_range_doppler_map.png', cfg.saveFigures);
end
