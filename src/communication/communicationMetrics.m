function comm = communicationMetrics(txData, decodedData, cfg)

comm.errors = zeros(cfg.numUsers, 1);
comm.ser = zeros(cfg.numUsers, 1);
comm.accuracy = zeros(cfg.numUsers, 1);

totalSymbols = cfg.numSymbols * cfg.NPerUser;

for u = 1:cfg.numUsers
    txIndex = mod(round(angle(txData{u})/(pi/2)), 4);
    rxIndex = mod(round(angle(decodedData{u})/(pi/2)), 4);

    comm.errors(u) = sum(txIndex(:) ~= rxIndex(:));
    comm.ser(u) = comm.errors(u) / totalSymbols;
    comm.accuracy(u) = 100*(1 - comm.ser(u));
end

comm.totalSymbols = totalSymbols;
comm.meanSer = mean(comm.ser);

comm.txVector = vertcat(txData{:});
comm.txVector = comm.txVector(:);

comm.decodedVector = vertcat(decodedData{:});
comm.decodedVector = comm.decodedVector(:);

comm.evmPct = 100*sqrt(mean(abs(comm.decodedVector - comm.txVector).^2) ...
    / mean(abs(comm.txVector).^2));

comm.codeCorrelation = zeros(cfg.numUsers);

for u1 = 1:cfg.numUsers
    H1 = cfg.H(cfg.userRows(u1,:), :);

    for u2 = 1:cfg.numUsers
        H2 = cfg.H(cfg.userRows(u2,:), :);
        comm.codeCorrelation(u1,u2) = norm(H1*H2.', 'fro') / sqrt(cfg.NPerUser);
    end
end
end
