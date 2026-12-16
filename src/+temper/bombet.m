function result = bombet(ciphertext, crib, cribOffset, rings, plugPairs)
%BOMBET Exhaust rotor order and starting displays for one fixed crib.
% Records the first mismatch for every rejected hypothesis.

if nargin < 3 || isempty(cribOffset), cribOffset = 0; end
if nargin < 4 || isempty(rings), rings = 'AAA'; end
if nargin < 5, plugPairs = strings(0,1); end

ciphertext = temper.normalizeText(ciphertext);
crib = temper.normalizeText(crib);
assert(cribOffset >= 0 && cribOffset + numel(crib) <= numel(ciphertext), ...
    'temper:solver:cribRange', 'Crib interval is outside the ciphertext.');

orders = perms(1:3);
hypothesisCount = size(orders,1) * 26^3;
orderLog = zeros(hypothesisCount, 3, 'uint8');
startLog = zeros(hypothesisCount, 3, 'uint8');
firstMismatch = zeros(hypothesisCount, 1, 'uint16');
survivorRows = zeros(0,1);

row = 0;
prefixEnd = cribOffset + numel(crib);
for oi = 1:size(orders,1)
    order = orders(oi,:);
    for left = 0:25
        for middle = 0:25
            for right = 0:25
                row = row + 1;
                start = [left middle right];
                orderLog(row,:) = uint8(order);
                startLog(row,:) = uint8(start);
                cfg = temper.makeConfig(order, rings, char(start + double('A')), plugPairs);
                mismatch = uint16(0);
                for k = 1:prefixEnd
                    [cfg, ~] = temper.stepState(cfg);
                    x = double(ciphertext(k)) - double('A');
                    y = temper.encipherIndex(x, cfg);
                    if k > cribOffset
                        cribIndex = k - cribOffset;
                        if y ~= double(crib(cribIndex)) - double('A')
                            mismatch = uint16(cribIndex);
                            break
                        end
                    end
                end
                firstMismatch(row) = mismatch;
                if mismatch == 0
                    survivorRows(end+1,1) = row; %#ok<AGROW>
                end
            end
        end
    end
end

ledger = table((1:hypothesisCount).', orderLog(:,1), orderLog(:,2), orderLog(:,3), ...
    startLog(:,1), startLog(:,2), startLog(:,3), firstMismatch, ...
    'VariableNames', {'hypothesis','rotorLeft','rotorMiddle','rotorRight', ...
    'startLeft','startMiddle','startRight','firstMismatch'});

survivors = repmat(struct('hypothesis',0,'rotorOrder',[],'rotorNames',strings(1,3), ...
    'start','','plaintext','','reencryption',''), 1, numel(survivorRows));
for k = 1:numel(survivorRows)
    r = survivorRows(k);
    order = double(orderLog(r,:));
    start = char(double(startLog(r,:)) + double('A'));
    cfg = temper.makeConfig(order, rings, start, plugPairs);
    plaintext = temper.transform(ciphertext, cfg);
    reencryption = temper.transform(plaintext, cfg);
    survivors(k).hypothesis = r;
    survivors(k).rotorOrder = order;
    survivors(k).rotorNames = temper.orderNames(order);
    survivors(k).start = start;
    survivors(k).plaintext = plaintext;
    survivors(k).reencryption = reencryption;
end

result = struct();
result.model = 'Enigma I';
result.rings = rings;
result.plugPairs = string(plugPairs);
result.crib = crib;
result.cribOffset = cribOffset;
result.hypothesisCount = hypothesisCount;
result.ledger = ledger;
result.survivors = survivors;
end
