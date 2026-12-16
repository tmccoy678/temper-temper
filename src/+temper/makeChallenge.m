function [publicPacket, answerKey] = makeChallenge(plaintext, crib, cribOffset, rotorOrder, rings, start, plugPairs)
%MAKECHALLENGE Create a public packet and separate answer key.

if nargin < 7, plugPairs = strings(0,1); end
plaintext = temper.normalizeText(plaintext);
crib = temper.normalizeText(crib);
assert(cribOffset >= 0 && cribOffset + numel(crib) <= numel(plaintext), ...
    'temper:challenge:cribRange', 'Crib interval is outside the plaintext.');
assert(strcmp(plaintext(cribOffset + (1:numel(crib))), crib), ...
    'temper:challenge:cribMismatch', 'Declared crib does not match the plaintext.');

cfg = temper.makeConfig(rotorOrder, rings, start, plugPairs);
[ciphertext, finalCfg, trace] = temper.transform(plaintext, cfg);

publicPacket = struct();
publicPacket.schema = 1;
publicPacket.model = 'Enigma I';
publicPacket.ciphertext = ciphertext;
publicPacket.known = struct('rotorInventory', {{'I','II','III'}}, ...
    'reflector', 'B', 'rings', rings, 'plugPairs', string(plugPairs), ...
    'crib', crib, 'cribOffset', cribOffset, ...
    'unknown', {{'rotorOrder','startPositions'}});
publicPacket.searchSpace = 6 * 26^3;

answerKey = struct();
answerKey.schema = 1;
answerKey.plaintext = plaintext;
answerKey.rotorOrder = rotorOrder;
answerKey.rotorNames = temper.orderNames(rotorOrder);
answerKey.rings = rings;
answerKey.start = start;
answerKey.plugPairs = string(plugPairs);
answerKey.finalState = temper.stateString(finalCfg);
answerKey.trace = trace;
end
