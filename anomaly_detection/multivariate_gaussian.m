% Computes the probability density function of the multivariate gaussian distribution.
function probability = multivariate_gaussian(X, mean_values, variances)
    % Initializez valorile
    [m n] = size(X);
    probability = zeros(m, 1);
    
    % Calculez valoarea constantei din formula
    constant = 1 / sqrt((2 * pi)^n * det(variances));

    for i = 1:size(X, 1)
        x = X(i, :);
        normalization_factor = -0.5 * (x - mean_values) * inv(variances) * transpose(x - mean_values);
        probability(i) = constant * exp(normalization_factor);
    end
endfunction