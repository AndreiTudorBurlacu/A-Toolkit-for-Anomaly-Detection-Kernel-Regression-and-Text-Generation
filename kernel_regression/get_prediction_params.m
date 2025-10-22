function [a] = get_prediction_params(K, y, lambda)
    n = size(K, 1); % lungimea lui k

    K_reg = K + lambda * eye(n); % adaug lui k lambda * I(n)

    % Aplic descompunerea Cholesky
    L = cholesky(K_reg);

    % Rezolv ecuatia L * z = y
    z = zeros(n, 1);
    for i = 1:n
        suma = 0;
        for j = 1:i-1
            suma += L(i,j) * z(j);
        endfor
        z(i) = (y(i) - suma) / L(i,i);
    endfor

    % Rezolvam L^T * a = z pentru a gasi a
    a = zeros(n, 1);
    for i = n:-1:1
        sum = 0;
        for j = i+1:n
            sum += L(j,i) * a(j);
        endfor
        a(i) = (z(i) - sum) / L(i,i);
    endfor
endfunction
