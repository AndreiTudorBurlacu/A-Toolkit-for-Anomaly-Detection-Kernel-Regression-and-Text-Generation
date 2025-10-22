function [P] = get_lower_inverse(L)

    n = size(L, 1); % lungimea liniei
    P = zeros(n);

    % parcurg L pe linii
    for i = 1:n

        P(i, i) = 1 / L(i, i); 		% elementul diagonal

        for j = i+1:n		% se aplicca pe fiecare coloana formula
            P(j, i) = -L(j, i:j-1) * P(i:j-1, i) / L(j, j);
        end
    end
endfunction
