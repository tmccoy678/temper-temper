root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

packet = jsondecode(fileread(fullfile(root, 'challenges', 'temper-one.json')));
summary = jsondecode(fileread(fullfile(root, 'results', 'temper-one-summary.json')));
survivor = summary.survivors(1);
cfg = temper.makeConfig(survivor.rotorOrder(:).', summary.rings, ...
    survivor.start, string(summary.plugPairs));
[plaintext, ~, trace] = temper.transform(packet.ciphertext, cfg);

out = fullfile(root, 'results', 'bombet-temper-one.gif');
fig = figure('Visible','off', 'Color',[0.035 0.045 0.055], ...
    'Position',[100 100 1000 560], 'Renderer','painters');
ax = axes(fig, 'Position',[0 0 1 1], 'Color',[0.035 0.045 0.055], ...
    'XLim',[0 1], 'YLim',[0 1], 'Visible','off');
hold(ax, 'on');

gold = [0.96 0.70 0.25];
blue = [0.35 0.72 0.96];
ink = [0.92 0.94 0.95];
muted = [0.56 0.61 0.66];

text(ax, 0.06, 0.91, 'BOMBET · TEMPER ONE', ...
    'Color',gold, 'FontName','Menlo', 'FontSize',25, 'FontWeight','bold');
text(ax, 0.06, 0.84, '105,456 hypotheses · one survivor', ...
    'Color',muted, 'FontName','Menlo', 'FontSize',15);
rotorText = text(ax, 0.06, 0.68, '', 'Color',blue, ...
    'FontName','Menlo', 'FontSize',28, 'FontWeight','bold');
cipherText = text(ax, 0.06, 0.48, '', 'Color',muted, ...
    'FontName','Menlo', 'FontSize',15, 'Interpreter','none');
plainText = text(ax, 0.06, 0.37, '', 'Color',ink, ...
    'FontName','Menlo', 'FontSize',15, 'Interpreter','none');
stepText = text(ax, 0.06, 0.24, '', 'Color',gold, ...
    'FontName','Menlo', 'FontSize',13);
timeText = text(ax, 0.06, 0.18, sprintf('SEARCH %.3f s · 105,456 → 1', ...
    summary.elapsedSeconds), 'Color',blue, 'FontName','Menlo', 'FontSize',12); %#ok<NASGU>
text(ax, 0.06, 0.10, 'temper, temper · less than epoch-making', ...
    'Color',muted, 'FontName','Menlo', 'FontSize',13);

frameIndices = 0:numel(plaintext);
for fi = 1:numel(frameIndices)
    k = frameIndices(fi);
    if k == 0
        rotorText.String = sprintf('II – III – I     %s', survivor.start);
        cipherText.String = packet.ciphertext;
        plainText.String = repmat('·', 1, numel(plaintext));
        stepText.String = 'Bombet enters the declared search space.';
        delay = 0.8;
    else
        shown = [plaintext(1:k) repmat('·', 1, numel(plaintext)-k)];
        rotorText.String = sprintf('II – III – I     %s', trace(k).stateAfter);
        cipherText.String = packet.ciphertext;
        plainText.String = shown;
        if trace(k).moved(1)
            movement = ' · DOUBLE-STEP';
        elseif trace(k).moved(2)
            movement = ' · TURNOVER';
        else
            movement = '';
        end
        stepText.String = sprintf('%02d/%02d   %s → %s%s', k, numel(plaintext), ...
            trace(k).input, trace(k).output, movement);
        delay = 0.10;
        if k == numel(plaintext)
            stepText.String = sprintf('%02d/%02d   %s → %s · RETURN COMPLETE', ...
                k, numel(plaintext), trace(k).input, trace(k).output);
            delay = 1.8;
        end
    end

    drawnow;
    rgb = print(fig, '-RGBImage', '-r110');
    [indexed, map] = rgb2ind(rgb, 256);
    if fi == 1
        imwrite(indexed, map, out, 'gif', 'LoopCount', inf, 'DelayTime', delay);
    else
        imwrite(indexed, map, out, 'gif', 'WriteMode', 'append', 'DelayTime', delay);
    end
end
close(fig);
fprintf('Bombet GIF: %s (%d frames)\n', out, numel(frameIndices));
