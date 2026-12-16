function text = normalizeText(text)
%NORMALIZETEXT Uppercase and retain A-Z only.

text = upper(char(text));
text = regexprep(text, '[^A-Z]', '');
end
