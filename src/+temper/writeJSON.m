function writeJSON(path, value)
%WRITEJSON Write deterministic pretty JSON with a trailing newline.

text = jsonencode(value, PrettyPrint=true);
fid = fopen(path, 'w');
assert(fid >= 0, 'temper:io:open', 'Could not open %s for writing.', path);
cleaner = onCleanup(@() fclose(fid));
fprintf(fid, '%s\n', text);
end
