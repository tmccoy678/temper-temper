function [y, stages] = encipherIndex(x, cfg)
%ENCIPHERINDEX Pass one 0-based letter through a static stepped state.

s = temper.spec();
assert(isscalar(x) && x >= 0 && x < 26 && x == floor(x), ...
    'temper:signal:letter', 'Letter index must be an integer in 0..25.');

stages = zeros(1, 9);
y = cfg.plugboard(x + 1);
stages(1) = y;

q = 2;
for slot = 3:-1:1
    rotor = s.rotors(cfg.rotorOrder(slot));
    offset = cfg.position(slot) - cfg.ring(slot);
    y = mod(rotor.forward(mod(y + offset, 26) + 1) - offset, 26);
    stages(q) = y;
    q = q + 1;
end

y = s.reflectorB(y + 1);
stages(5) = y;

q = 6;
for slot = 1:3
    rotor = s.rotors(cfg.rotorOrder(slot));
    offset = cfg.position(slot) - cfg.ring(slot);
    y = mod(rotor.inverse(mod(y + offset, 26) + 1) - offset, 26);
    stages(q) = y;
    q = q + 1;
end

y = cfg.plugboard(y + 1);
stages(9) = y;
end
