function retval = word_idx (distinct_wds)
    word_map = containers.Map; % pun cuvantul in map
    
    n = length(distinct_wds);
    for i = 1:n
        word_map(distinct_wds{i}) = i;
    endfor

    retval = word_map; % dictionrul updatat
endfunction
