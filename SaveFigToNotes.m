function embedLine = SaveFigToNotes(name, fig)
% SaveFigToNotes  Save a figure as a dated PNG into the Obsidian vault and
%   return the line that embeds it in a note (also copied to the clipboard).
%
%   SaveFigToNotes('beta_sweep')          % current figure
%   SaveFigToNotes('heatmaps', fig)       % a specific figure
%
%   One-time setup on each computer (remembered across MATLAB sessions):
%     setpref('SaveFigToNotes', 'vaultDir', '/opt/obsidian-lab-logs');
%     setpref('SaveFigToNotes', 'figFolder', 'Figures');   % optional, default 'Figures'

if nargin < 2 || isempty(fig), fig = gcf; end

if ~ispref('SaveFigToNotes', 'vaultDir')
    error(['Vault location not set on this computer. Run once:\n' ...
           '  setpref(''SaveFigToNotes'', ''vaultDir'', ''/path/to/vault'')'], '');
end
vaultDir = getpref('SaveFigToNotes', 'vaultDir');
figFolder = 'Figures';
if ispref('SaveFigToNotes', 'figFolder')
    figFolder = getpref('SaveFigToNotes', 'figFolder');
end

outDir = fullfile(vaultDir, figFolder);
if ~exist(outDir, 'dir'), mkdir(outDir); end

fileName = sprintf('%s_%s.png', datestr(now, 'yyyy-mm-dd'), name);
exportgraphics(fig, fullfile(outDir, fileName), 'Resolution', 150);

embedLine = sprintf('![[%s]]', fileName);
try
    clipboard('copy', embedLine);
    fprintf('Saved %s  ->  %s (embed line copied to clipboard)\n', fileName, outDir);
catch
    fprintf('Saved %s  ->  %s\nEmbed with: %s\n', fileName, outDir, embedLine);
end
end
