function [a] = get_prediction_params_iterative(K, y, lambda)
    n = size(K, 1); % lungime k
    
    A = K + lambda * eye(n);
    x0 = zeros(n, 1);
    
    % Initializam toleranta
    tol = 1e-6;
    
    % Numarul maxim de iteratii
    max_iter = 1000;
    
    a = conjugate_gradient(A, y, x0, tol, max_iter);
end
