function run_all()
%RUN_ALL Deterministic machine fixtures.

root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

s = temper.spec();
for k = 1:numel(s.rotors)
    assert(isequal(sort(s.rotors(k).forward), 0:25));
    assert(isequal(sort(s.rotors(k).inverse), 0:25));
end
assert(isequal(s.reflectorB(s.reflectorB + 1), 0:25));
assert(all(s.reflectorB ~= 0:25));

cfg = temper.makeConfig([1 2 3], 'AAA', 'AAA', strings(0,1));
[known, ~, trace1] = temper.transform('AAAAA', cfg);
assert(strcmp(known, 'BDZGO'), 'Known Enigma I vector failed.');

[cipher, ~, trace2] = temper.transform('HELLOWORLD', cfg);
assert(strcmp(cipher, 'ILBDAAMTAZ'), 'Published HELLOWORLD vector failed.');
plain = temper.transform(cipher, cfg);
assert(strcmp(plain, 'HELLOWORLD'), 'Round-trip failed.');
[cipherAgain, ~, trace3] = temper.transform('HELLOWORLD', cfg);
assert(strcmp(cipher, cipherAgain) && isequaln(trace2, trace3), ...
    'Repeated run was not byte-identical at the MATLAB value level.');

doubleCfg = temper.makeConfig([1 2 3], 'AAA', 'ADU', strings(0,1));
states = strings(1,3);
for k = 1:3
    [doubleCfg, ~] = temper.stepState(doubleCfg);
    states(k) = temper.stateString(doubleCfg);
end
assert(isequal(states, ["ADV","AEW","BFX"]), 'Double-step fixture failed.');

for p = [0 1 4 7 13 21 25]
    staticCfg = temper.makeConfig([1 2 3], 'AAA', char([p 2*p 3*p] - 26*floor([p 2*p 3*p]/26) + double('A')), strings(0,1));
    for x = 0:25
        y = temper.encipherIndex(x, staticCfg);
        assert(y ~= x, 'No-self-encipherment fixture failed.');
        z = temper.encipherIndex(y, staticCfg);
        assert(z == x, 'Static reciprocity fixture failed.');
    end
end

assert(numel(trace1) == 5 && strcmp(trace1(1).stateBefore, 'AAA') && ...
    strcmp(trace1(1).stateAfter, 'AAB'));

[packet, key] = temper.makeChallenge('TEMPER TEMPER KNOW EXACTLY HOW NARROW THE PULSES ARE', ...
    'TEMPER', 0, [2 3 1], 'AAA', 'BLU', strings(0,1));
assert(packet.searchSpace == 6 * 26^3);
assert(strcmp(key.plaintext, 'TEMPERTEMPERKNOWEXACTLYHOWNARROWTHEPULSESARE'));
assert(~isfield(packet, 'plaintext') && ~isfield(packet, 'start'));

fprintf('temper-temper tests: PASS\n');
end
