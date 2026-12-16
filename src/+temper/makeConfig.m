function cfg = makeConfig(rotorOrder, rings, positions, plugPairs)
%MAKECONFIG Build an explicit Enigma I configuration.
% Rotor order and state are left-to-right as seen through the windows.

if nargin < 1 || isempty(rotorOrder), rotorOrder = [1 2 3]; end
if nargin < 2 || isempty(rings), rings = 'AAA'; end
if nargin < 3 || isempty(positions), positions = 'AAA'; end
if nargin < 4, plugPairs = strings(0,1); end

s = temper.spec();

if iscell(rotorOrder) || isstring(rotorOrder)
    names = cellstr(rotorOrder);
    order = zeros(1, numel(names));
    for k = 1:numel(names)
        order(k) = find(strcmp(names{k}, {s.rotors.name}), 1);
    end
    rotorOrder = order;
end

rings = upper(char(rings));
positions = upper(char(positions));
assert(isequal(sort(rotorOrder), [1 2 3]), 'temper:config:rotorOrder', ...
    'Rotor order must be one permutation of I, II, III.');
assert(numel(rings) == 3 && all(rings >= 'A' & rings <= 'Z'), ...
    'temper:config:rings', 'Rings must be three letters A-Z.');
assert(numel(positions) == 3 && all(positions >= 'A' & positions <= 'Z'), ...
    'temper:config:positions', 'Positions must be three letters A-Z.');

plugboard = 0:25;
used = false(1, 26);
plugPairs = string(plugPairs);
for k = 1:numel(plugPairs)
    pair = upper(char(plugPairs(k)));
    assert(numel(pair) == 2 && all(pair >= 'A' & pair <= 'Z') && pair(1) ~= pair(2), ...
        'temper:config:plugPair', 'Each plug pair must contain two distinct letters.');
    a = double(pair(1)) - double('A');
    b = double(pair(2)) - double('A');
    assert(~used(a+1) && ~used(b+1), 'temper:config:plugReuse', ...
        'A plugboard letter may occur in only one pair.');
    used([a b] + 1) = true;
    plugboard([a b] + 1) = [b a];
end

cfg = struct();
cfg.model = s.model;
cfg.rotorOrder = double(rotorOrder(:).');
cfg.ring = double(rings) - double('A');
cfg.position = double(positions) - double('A');
cfg.reflector = 'B';
cfg.plugPairs = plugPairs(:).';
cfg.plugboard = plugboard;
end
