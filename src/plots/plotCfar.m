function plotCfar(radar, cfar, detection, cfg, resultsFolder)

blue = [0.00 0.4470 0.7410];
red = [0.8500 0.3250 0.0980];
green = [0.4660 0.6740 0.1880];
purple = [0.4940 0.1840 0.5560];

profileDb = 10*log10(radar.profile + eps);
thresholdDb = 10*log10(cfar.threshold + eps);
gateDb = 10*log10(cfg.ampGate);

fig = figure('Color', 'w', 'Position', [160 100 1180 680]);

subplot(2,1,1);
h1 = plot(radar.rangeAxis(radar.rangeShow), profileDb, 'Color', blue);
hold on;
h2 = plot(radar.rangeAxis(radar.rangeShow), thresholdDb, '--', 'Color', red);
h3 = plot([radar.rangeAxis(radar.rangeShow(1)) radar.rangeAxis(radar.rangeShow(end))], ...
    [gateDb gateDb], '-.', 'Color', purple);
h4 = [];

for t = 1:numel(radar.trueRange)
    if t == 1
        h4 = plot([radar.trueRange(t) radar.trueRange(t)], [-55 2], '--', ...
            'Color', green, 'LineWidth', 1.0);
    else
        plot([radar.trueRange(t) radar.trueRange(t)], [-55 2], '--', ...
            'Color', green, 'LineWidth', 1.0, 'HandleVisibility', 'off');
    end
end

h5 = [];
if ~isempty(cfar.bins)
    h5 = plot(detection.range, profileDb(cfar.bins), 'v', ...
        'Color', red, 'MarkerFaceColor', red, 'MarkerSize', 7);
end

grid on;
ylim([-55 2]);
xlabel('Range (m)');
ylabel('Power (dB)');
title(sprintf('OS-CFAR | training = %d, guard = %d', cfg.NTrain, cfg.NGuard));

if isempty(h5)
    legend([h1 h2 h3 h4], {'Range profile', 'CFAR threshold', ...
        'Amplitude gate', 'True range'}, 'Location', 'southoutside');
else
    legend([h1 h2 h3 h4 h5], {'Range profile', 'CFAR threshold', ...
        'Amplitude gate', 'True range', 'Detection'}, 'Location', 'southoutside');
end

summary = sprintf('%d/%d targets detected | %d false alarms | %d misses', ...
    detection.truePositives, numel(radar.trueRange), ...
    detection.falseAlarms, detection.misses);

text(0.02, 0.08, summary, 'Units', 'normalized', ...
    'BackgroundColor', 'w', 'EdgeColor', [0.7 0.7 0.7], ...
    'Margin', 6, 'FontWeight', 'bold');

subplot(2,1,2);
counts = [detection.truePositives detection.falseAlarms detection.misses];
bar(1:3, counts, 0.55, 'FaceColor', blue, 'EdgeColor', 'none');
grid on;
set(gca, 'XTick', 1:3, ...
    'XTickLabel', {'True positives', 'False alarms', 'Misses'});
ylabel('Count');
title('Detection summary');
ylim([0 max([numel(radar.trueRange) counts])+1]);

for k = 1:3
    text(k, counts(k)+0.1, num2str(counts(k)), ...
        'HorizontalAlignment', 'center', 'FontWeight', 'bold');
end

savePng(fig, resultsFolder, '04_os_cfar_detection.png', cfg.saveFigures);
end
