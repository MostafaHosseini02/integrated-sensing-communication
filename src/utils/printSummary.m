function printSummary(comm, detection, cfg)

fprintf('\nCommunication SNR: %.1f dB\n', cfg.SNR_dB);
fprintf('Mean SER: %.3e\n', comm.meanSer);
fprintf('RMS EVM: %.2f %%\n\n', comm.evmPct);

for u = 1:cfg.numUsers
    fprintf('User %d: %d errors / %d symbols, SER = %.3e\n', ...
        u, comm.errors(u), comm.totalSymbols, comm.ser(u));
end

fprintf('\nOS-CFAR: %d true positives, %d false alarms, %d misses\n', ...
    detection.truePositives, detection.falseAlarms, detection.misses);
end
