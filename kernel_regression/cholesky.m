function L = Cholesky(A)
    n = size(A, 1);
    L = zeros(n);

    for i = 1:n
        for j = 1:i-1
            L(i,j) = (A(i,j) - L(i,1:j-1) * transpose(L(j,1:j-1))) / L(j,j);	% elementele care nu sunt pe diagonala principala
        end
        
        L(i,i) = sqrt(A(i,i) - L(i,1:i-1) * transpose(L(i,1:i-1)));			% elementele care nu sunt pe diagonala principala
    end
end
