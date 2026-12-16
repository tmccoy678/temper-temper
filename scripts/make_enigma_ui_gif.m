root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

packet = jsondecode(fileread(fullfile(root, 'challenges', 'temper-one.json')));
summary = jsondecode(fileread(fullfile(root, 'results', 'temper-one-summary.json')));
survivor = summary.survivors(1);
cfg = temper.makeConfig(survivor.rotorOrder(:).', summary.rings, ...
    survivor.start, string(summary.plugPairs));
[plaintext, ~, trace] = temper.transform(packet.ciphertext, cfg);

out = fullfile(root, 'results', 'bombet-enigma-i.gif');
fig = figure('Visible','off', 'Color',[0.08 0.065 0.045], ...
    'Position',[100 100 1080 900], 'Renderer','painters');
ax = axes(fig, 'Position',[0 0 1 1], 'XLim',[0 1], 'YLim',[0 1], ...
    'Color',[0.08 0.065 0.045], 'Visible','off');
hold(ax, 'on');

wood = [0.16 0.115 0.07];
metal = [0.20 0.21 0.20];
cream = [0.86 0.82 0.68];
amber = [1.00 0.69 0.16];
dimLamp = [0.25 0.23 0.17];
keyFace = [0.10 0.10 0.09];
ledger = [0.48 0.67 0.79];

rectangle(ax, 'Position',[0.025 0.025 0.95 0.95], 'Curvature',0.025, ...
    'FaceColor',wood, 'EdgeColor',[0.42 0.30 0.16], 'LineWidth',4);
rectangle(ax, 'Position',[0.06 0.10 0.88 0.82], 'Curvature',0.025, ...
    'FaceColor',metal, 'EdgeColor',[0.46 0.45 0.39], 'LineWidth',2);
text(ax, 0.50, 0.955, 'ENIGMA I', 'HorizontalAlignment','center', ...
    'Color',cream, 'FontName','Times', 'FontWeight','bold', 'FontSize',22);

% Rotor windows, left to right.
windowX = [0.39 0.50 0.61];
rotorLabels = {'II','III','I'};
windowText = gobjects(1,3);
rotorNameText = gobjects(1,3);
for j = 1:3
    rectangle(ax, 'Position',[windowX(j)-0.042 0.82 0.084 0.075], ...
        'Curvature',0.10, 'FaceColor',[0.035 0.035 0.03], ...
        'EdgeColor',[0.62 0.58 0.45], 'LineWidth',2);
    rotorNameText(j) = text(ax, windowX(j), 0.905, '?', 'HorizontalAlignment','center', ...
        'Color',[0.66 0.64 0.56], 'FontName','Menlo', 'FontSize',10);
    windowText(j) = text(ax, windowX(j), 0.856, '?', ...
        'HorizontalAlignment','center', 'VerticalAlignment','middle', ...
        'Color',cream, 'FontName','Menlo', 'FontSize',24, 'FontWeight','bold');
end

rows = {'QWERTZUIO','ASDFGHJK','PYXCVBNML'};
xStart = [0.19 0.235 0.19];
xStep = 0.078;
lampY = [0.70 0.625 0.55];
keyY = [0.395 0.32 0.245];
lampHandles = containers.Map('KeyType','char','ValueType','any');
keyHandles = containers.Map('KeyType','char','ValueType','any');

text(ax, 0.08, 0.755, 'LAMPBOARD', 'Color',[0.55 0.54 0.49], ...
    'FontName','Menlo', 'FontSize',10);
for r = 1:3
    for c = 1:numel(rows{r})
        letter = rows{r}(c);
        x = xStart(r) + (c-1)*xStep;
        lampHandles(letter) = rectangle(ax, 'Position',[x-0.026 lampY(r)-0.026 0.052 0.052], ...
            'Curvature',[1 1], 'FaceColor',dimLamp, 'EdgeColor',[0.50 0.48 0.39]);
        text(ax, x, lampY(r), letter, 'HorizontalAlignment','center', ...
            'VerticalAlignment','middle', 'Color',cream, 'FontName','Menlo', ...
            'FontSize',12, 'FontWeight','bold');
    end
end

text(ax, 0.08, 0.445, 'KEYBOARD', 'Color',[0.55 0.54 0.49], ...
    'FontName','Menlo', 'FontSize',10);
for r = 1:3
    for c = 1:numel(rows{r})
        letter = rows{r}(c);
        x = xStart(r) + (c-1)*xStep;
        keyHandles(letter) = rectangle(ax, 'Position',[x-0.027 keyY(r)-0.023 0.054 0.046], ...
            'Curvature',0.35, 'FaceColor',keyFace, 'EdgeColor',[0.55 0.53 0.46]);
        text(ax, x, keyY(r), letter, 'HorizontalAlignment','center', ...
            'VerticalAlignment','middle', 'Color',cream, 'FontName','Menlo', ...
            'FontSize',11, 'FontWeight','bold');
    end
end

% Empty plugboard sockets for this challenge.
text(ax, 0.08, 0.18, 'STECKERBRETT · UNPATCHED', 'Color',[0.55 0.54 0.49], ...
    'FontName','Menlo', 'FontSize',10);
for c = 1:13
    x = 0.13 + (c-1)*0.061;
    rectangle(ax, 'Position',[x-0.012 0.145 0.024 0.024], 'Curvature',[1 1], ...
        'FaceColor',[0.025 0.025 0.022], 'EdgeColor',[0.46 0.44 0.38]);
    rectangle(ax, 'Position',[x-0.012 0.112 0.024 0.024], 'Curvature',[1 1], ...
        'FaceColor',[0.025 0.025 0.022], 'EdgeColor',[0.46 0.44 0.38]);
end

progressText = text(ax, 0.50, 0.085, '', 'HorizontalAlignment','center', ...
    'Color',cream, 'FontName','Menlo', 'FontSize',9, 'Interpreter','none');
ledgerText = text(ax, 0.50, 0.060, '', 'HorizontalAlignment','center', ...
    'Color',ledger, 'FontName','Menlo', 'FontSize',9, 'Interpreter','none');
timeText = text(ax, 0.50, 0.038, sprintf( ...
    'MEASURED SEARCH %.3f s · FINAL 105,456 → 1', ...
    summary.elapsedSeconds), 'HorizontalAlignment','center', ...
    'Color',[0.63 0.62 0.55], 'FontName','Menlo', 'FontSize',8); %#ok<NASGU>

% Modern audit-band replay of the deterministic ledger. This is not a
% per-hypothesis wall-clock trace; the measured total is displayed separately.
searchSamples = unique(round(linspace(0, summary.hypothesisCount, 14)));
for si = 1:numel(searchSamples)
    tested = searchSamples(si);
    progressText.String = 'DETERMINISTIC HYPOTHESIS LEDGER REPLAY';
    if tested < summary.hypothesisCount
        ledgerText.String = sprintf('BOMBET TESTS %06d / %06d', ...
            tested, summary.hypothesisCount);
        delay = 0.08;
    else
        ledgerText.String = sprintf('BOMBET TESTS %06d / %06d · ONE SURVIVOR', ...
            tested, summary.hypothesisCount);
        delay = 0.55;
    end
    drawnow;
    rgb = print(fig, '-RGBImage', '-r105');
    [indexed, map] = rgb2ind(rgb, 256);
    if si == 1
        imwrite(indexed, map, out, 'gif', 'LoopCount', inf, 'DelayTime', delay);
    else
        imwrite(indexed, map, out, 'gif', 'WriteMode','append', 'DelayTime',delay);
    end
end

for j = 1:3
    rotorNameText(j).String = rotorLabels{j};
    windowText(j).String = survivor.start(j);
end

for k = 0:numel(plaintext)
    if k == 0
        progressText.String = repmat('·', 1, numel(plaintext));
        ledgerText.String = 'BOMBET ENTERS THE SURVIVING MACHINE STATE';
        delay = 0.9;
    else
        inputLetter = packet.ciphertext(k);
        outputLetter = plaintext(k);
        pressedKey = keyHandles(inputLetter);
        litLamp = lampHandles(outputLetter);
        pressedKey.FaceColor = [0.30 0.25 0.15];
        litLamp.FaceColor = amber;
        for j = 1:3, windowText(j).String = trace(k).stateAfter(j); end
        progressText.String = [plaintext(1:k) repmat('·', 1, numel(plaintext)-k)];
        if trace(k).moved(1)
            event = 'DOUBLE-STEP';
        elseif trace(k).moved(2)
            event = 'TURNOVER';
        else
            event = 'STEP';
        end
        ledgerText.String = sprintf('%02d/44  KEY %s  →  LAMP %s  ·  %s', ...
            k, inputLetter, outputLetter, event);
        delay = 0.12;
        if k == numel(plaintext)
            ledgerText.String = sprintf('%02d/44  KEY %s  →  LAMP %s  ·  RETURN COMPLETE', ...
                k, inputLetter, outputLetter);
            delay = 2.0;
        end
    end

    drawnow;
    rgb = print(fig, '-RGBImage', '-r105');
    [indexed, map] = rgb2ind(rgb, 256);
    imwrite(indexed, map, out, 'gif', 'WriteMode','append', 'DelayTime',delay);
    if k > 0
        pressedKey.FaceColor = keyFace;
        litLamp.FaceColor = dimLamp;
    end
end
close(fig);
fprintf('Bombet Enigma I GIF: %s (%d frames)\n', out, ...
    numel(searchSamples) + numel(plaintext) + 1);
