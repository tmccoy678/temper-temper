function [output, finalCfg, trace] = transform(input, cfg)
%TRANSFORM Encipher or decipher a message under one explicit initialization.

input = temper.normalizeText(input);
n = numel(input);
output = repmat('A', 1, n);
trace = repmat(struct( ...
    'index', 0, 'input', '', 'stateBefore', '', 'stateAfter', '', ...
    'moved', false(1,3), 'stages', zeros(1,9), 'output', ''), 1, n);

for k = 1:n
    before = temper.stateString(cfg);
    [cfg, moved] = temper.stepState(cfg);
    after = temper.stateString(cfg);
    x = double(input(k)) - double('A');
    [y, stages] = temper.encipherIndex(x, cfg);
    output(k) = char(y + double('A'));
    trace(k).index = k;
    trace(k).input = input(k);
    trace(k).stateBefore = before;
    trace(k).stateAfter = after;
    trace(k).moved = moved;
    trace(k).stages = stages;
    trace(k).output = output(k);
end

finalCfg = cfg;
end
