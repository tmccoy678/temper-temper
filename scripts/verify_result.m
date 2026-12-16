root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

packet = jsondecode(fileread(fullfile(root, 'challenges', 'temper-one.json')));
summary = jsondecode(fileread(fullfile(root, 'results', 'temper-one-summary.json')));
ledger = readtable(fullfile(root, 'results', 'temper-one-ledger.csv'));

assert(summary.hypothesisCount == 6 * 26^3);
assert(height(ledger) == summary.hypothesisCount);
assert(summary.survivorCount == 1);
assert(nnz(ledger.firstMismatch == 0) == 1);

survivor = summary.survivors(1);
cfg = temper.makeConfig(survivor.rotorOrder(:).', summary.rings, ...
    survivor.start, string(summary.plugPairs));
plaintext = temper.transform(packet.ciphertext, cfg);
reencryption = temper.transform(plaintext, cfg);

assert(strcmp(plaintext, survivor.plaintext));
assert(strcmp(reencryption, packet.ciphertext));
cribRange = packet.known.cribOffset + (1:numel(packet.known.crib));
assert(strcmp(plaintext(cribRange), packet.known.crib));

fprintf('Bombet public verification: PASS (%d hypothesis, %d survivor)\n', ...
    summary.hypothesisCount, summary.survivorCount);
