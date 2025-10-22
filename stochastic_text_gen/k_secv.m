function B = k_secv (A, k)
  n = numel(A) - k + 1;

  B = cell(0, 0);
  
  % Parcurgem elementele vectorului A pana la n
  for i = 1:n
    secventa = A(i:i+k-1);		% secventa de lungime k care incepe de la i
    lungime_secventa = strjoin(secventa, ' ');	% concatenez
    B{i, 1} = lungime_secventa;
  endfor
  B(end) = [];
endfunction