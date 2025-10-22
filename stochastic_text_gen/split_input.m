function tokens = split_input (filePath)
  fid = fopen(filePath, 'r');
  new_tokens = textscan(fid, '%s'){1,1};
  tokens = {};
  for token_ind = 1:size(new_tokens)(1)
    token = new_tokens{token_ind};
    if size(token)(2) == 0
      continue
    endif
    if size(token)(2) == 1
      tokens{end+1} = token;
      continue
    endif
    if punctuation(token(1))
      tokens{end+1} = token(1:1);
      tokens{end+1} = token(2:end);
    elseif punctuation(token(end))
      tokens{end+1} = token(1:end-1);
      tokens{end+1} = token(end:end);
     else
      tokens{end+1} = token;
    endif
  endfor
  tokens = tokens';
endfunction
