function retval = k_secv_idx (distinct_k_sec)
    k_secv_map = containers.Map(distinct_k_sec, 1:length(distinct_k_sec)); % pun cheile intr un container nou
     retval = k_secv_map;
endfunction
