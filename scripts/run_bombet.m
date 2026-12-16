root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

packet = jsondecode(fileread(fullfile(root, 'challenges', 'temper-one.json')));
tic;
result = temper.bombet(packet.ciphertext, packet.known.crib, ...
    packet.known.cribOffset, packet.known.rings, string(packet.known.plugPairs));
elapsedSeconds = toc;

writetable(result.ledger, fullfile(root, 'results', 'temper-one-ledger.csv'));
summary = rmfield(result, 'ledger');
summary.survivorCount = numel(result.survivors);
summary.survivors = num2cell(result.survivors);
summary.elapsedSeconds = elapsedSeconds;
temper.writeJSON(fullfile(root, 'results', 'temper-one-summary.json'), summary);

if numel(result.survivors) == 1
    survivor = result.survivors(1);
    cfg = temper.makeConfig(survivor.rotorOrder, result.rings, survivor.start, result.plugPairs);
    [~, ~, trace] = temper.transform(packet.ciphertext, cfg);
    traceTable = struct2table(trace);
    traceTable.stages = cellfun(@(x) strjoin(string(x), ' '), ...
        num2cell(traceTable.stages, 2), UniformOutput=false);
    writetable(traceTable, fullfile(root, 'results', 'temper-one-trace.csv'));
end

fprintf('Bombet tested %d hypotheses in %.3f s; survivors: %d\n', ...
    result.hypothesisCount, elapsedSeconds, numel(result.survivors));
for k = 1:numel(result.survivors)
    s = result.survivors(k);
    fprintf('  %s / %s -> %s\n', strjoin(s.rotorNames, '-'), s.start, s.plaintext);
end
