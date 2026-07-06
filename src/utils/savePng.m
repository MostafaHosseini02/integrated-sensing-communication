function savePng(fig, folder, fileName, saveFigures)

if saveFigures
    set(fig, 'PaperPositionMode', 'auto');
    print(fig, fullfile(folder, fileName), '-dpng', '-r300');
end
end
