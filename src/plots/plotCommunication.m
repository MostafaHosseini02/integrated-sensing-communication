function plotCommunication(comm, cfg, resultsFolder)

blue = [0.00 0.4470 0.7410];
gray = [0.25 0.25 0.25];

fig = figure('Color', 'w', 'Position', [100 100 1200 680]);

subplot(2,2,1);
imagesc(1:cfg.numUsers, 1:cfg.numUsers, comm.codeCorrelation);
axis image;
set(gca, 'YDir', 'normal');
colormap(gca, parula);
colorbar;
caxis([0 1]);
xlabel('User');
ylabel('User');
title('Hadamard code correlation');
set(gca, 'XTick', 1:cfg.numUsers, 'YTick', 1:cfg.numUsers);

subplot(2,2,2);
z = comm.decodedVector / sqrt(mean(abs(comm.decodedVector).^2));
plot(real(z), imag(z), '.', 'Color', blue, 'MarkerSize', 4);
hold on;
ideal = exp(1j*cfg.qpskPhases);
plot(real(ideal), imag(ideal), 'kx', 'MarkerSize', 10, 'LineWidth', 1.5);
grid on;
axis equal;
xlim([-1.5 1.5]);
ylim([-1.5 1.5]);
xlabel('In-phase');
ylabel('Quadrature');
title(sprintf('Recovered QPSK (EVM = %.2f%%)', comm.evmPct));
legend('Decoded', 'Ideal', 'Location', 'southoutside');

subplot(2,2,[3 4]);
bar(1:cfg.numUsers, comm.accuracy, 0.7, 'FaceColor', blue, 'EdgeColor', 'none');
grid on;
xlabel('User');
ylabel('Correct symbols (%)');
title(sprintf('Per-user recovery at %.1f dB SNR', cfg.SNR_dB));
set(gca, 'XTick', 1:cfg.numUsers);
ylim([max(0, min(comm.accuracy)-0.2) 100.35]);

for u = 1:cfg.numUsers
    label = sprintf('%d errors\nSER %.1e', comm.errors(u), comm.ser(u));
    text(u, comm.accuracy(u)+0.05, label, 'HorizontalAlignment', 'center', ...
        'VerticalAlignment', 'bottom', 'FontSize', 8, 'Color', gray);
end

annotation(fig, 'textbox', [0.2 0.955 0.6 0.03], ...
    'String', sprintf('10-user Hadamard CDMA | Mean SER = %.2e', comm.meanSer), ...
    'EdgeColor', 'none', 'HorizontalAlignment', 'center', ...
    'FontWeight', 'bold', 'FontSize', 13);

savePng(fig, resultsFolder, '01_cdma_qpsk_recovery.png', cfg.saveFigures);
end
