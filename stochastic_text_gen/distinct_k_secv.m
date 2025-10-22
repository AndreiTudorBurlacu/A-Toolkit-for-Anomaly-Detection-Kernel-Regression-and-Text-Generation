function unique_cell_array = distinct_k_secv (cell_array)
  u_cell_array = unique(cell_array);

  sorted_cell_array = sort(u_cell_array);
  
  unique_cell_array = sorted_cell_array;
endfunction
