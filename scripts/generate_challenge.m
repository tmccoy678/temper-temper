root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

plaintext = 'TEMPER TEMPER KNOW EXACTLY HOW NARROW THE PULSES ARE';
crib = 'TEMPER';
cribOffset = 0;
rotorOrder = [2 3 1];
rings = 'AAA';
start = 'BLU';

[packet, key] = temper.makeChallenge(plaintext, crib, cribOffset, ...
    rotorOrder, rings, start, strings(0,1));
temper.writeJSON(fullfile(root, 'challenges', 'temper-one.json'), packet);

privateDir = fullfile(root, 'results', 'private');
if ~isfolder(privateDir), mkdir(privateDir); end
temper.writeJSON(fullfile(privateDir, 'temper-one-answer.json'), key);

fprintf('challenge generated: %d letters, %d hypotheses\n', ...
    numel(packet.ciphertext), packet.searchSpace);
