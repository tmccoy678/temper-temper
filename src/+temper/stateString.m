function state = stateString(cfg)
%STATESTRING Return left-to-right display letters.
state = char(mod(cfg.position, 26) + double('A'));
end
