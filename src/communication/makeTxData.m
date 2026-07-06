function txData = makeTxData(cfg)

txData = cell(cfg.numUsers, 1);

for u = 1:cfg.numUsers
    symbolIndex = randi(4, cfg.numSymbols, cfg.NPerUser);
    txData{u} = exp(1j*cfg.qpskPhases(symbolIndex));
end
end
