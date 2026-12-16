function [cfg, moved] = stepState(cfg)
%STEPSTATE Apply historically pre-encipherment Enigma double stepping.

s = temper.spec();
middle = s.rotors(cfg.rotorOrder(2));
right = s.rotors(cfg.rotorOrder(3));

% The notch is carried by the alphabet ring: historical turnover letters in
% the window remain Q/E/V while Ringstellung shifts the electrical wiring.
middleAtNotch = cfg.position(2) == middle.notch;
rightAtNotch = cfg.position(3) == right.notch;

moved = [middleAtNotch, middleAtNotch || rightAtNotch, true];
cfg.position = mod(cfg.position + double(moved), 26);
end
