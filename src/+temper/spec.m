function s = spec()
%SPEC Exact Enigma I component inventory used by temper-temper.

persistent cached
if ~isempty(cached)
    s = cached;
    return
end

alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
rotorNames = {'I','II','III'};
wiring = {
    'EKMFLGDQVZNTOWYHXUSPAIBRCJ'
    'AJDKSIRUXBLHWTMCQGZNPYFVOE'
    'BDFHJLCPRTXVZNYEIWGAKMUSQO'
};
notch = 'QEV';

rotors = repmat(struct('name','','forward',[],'inverse',[],'notch',0), 1, 3);
for k = 1:3
    forward = double(wiring{k}) - double('A');
    inverse = zeros(1, 26);
    for j = 0:25
        inverse(forward(j + 1) + 1) = j;
    end
    rotors(k).name = rotorNames{k};
    rotors(k).forward = forward;
    rotors(k).inverse = inverse;
    rotors(k).notch = double(notch(k)) - double('A');
end

reflectorWiring = 'YRUHQSLDPXNGOKMIEBFZCWVJAT';

s = struct();
s.model = 'Enigma I';
s.alphabet = alphabet;
s.rotors = rotors;
s.reflectorB = double(reflectorWiring) - double('A');
s.stepping = 'pre-encipherment double-step';
cached = s;
end
