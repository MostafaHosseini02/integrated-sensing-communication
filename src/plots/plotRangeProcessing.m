function plotRangeProcessing(rangeMatrix, radar, cfg, resultsFolder)

blue = [0.00 0.4470 0.7410];
green = [0.4660 0.6740 0.1880];

response = mean(abs(rangeMatrix(radar.rangeShow,:)), 2);
response = response / max(response);
responseDb = 20*log10(response + eps);

slowTime = abs(rangeMatrix(radar.rangeShow,:));
slowTimeDb = 20*log10(slowTime/max(slowTime(:)) + eps);
slowTimeMs = (0:cfg.numSymbols-1)*cfg.Tsym*1e3;

fig = figure('Color', 'w', 'Position', [120 90 1180 690]);

subplot(2,1,1);
h1 = plot(radar.rangeAxis(radar.rangeShow), responseDb, 'Color', blue);
hold on;
h2 = [];

for t = 1:numel(radar.trueRange)
    if t == 1
        h2 = plot([radar.trueRange(t) radar.trueRange(t)], [-55 2], '--', ...
            'Color', green, 'LineWidth', 1.0);
    else
        plot([radar.trueRange(t) radar.trueRange(t)], [-55 2], '--', ...
            'Color', green, 'LineWidth', 1.0, 'HandleVisibility', 'off');
    end
end

grid on;
ylim([-55 2]);
xlabel('Range (m)');
ylabel('Magnitude (dB)');
title('FFT matched-filter range response');
legend([h1 h2], {'Matched-filter output', 'True range'}, ...
    'Location', 'southoutside');

subplot(2,1,2);
imagesc(slowTimeMs, radar.rangeAxis(radar.rangeShow), slowTimeDb);
axis xy;
colormap(gca, parula);
colorbar;
caxis([-45 0]);
hold on;

for t = 1:numel(radar.trueRange)
    plot([slowTimeMs(1) slowTimeMs(end)], ...
        [radar.trueRange(t) radar.trueRange(t)], '--w', 'LineWidth', 1.0);
end

xlabel('Slow time (ms)');
ylabel('Range (m)');
title('Range response over slow time');

savePng(fig, resultsFolder, '02_matched_filter_range_response.png', cfg.saveFigures);
end
