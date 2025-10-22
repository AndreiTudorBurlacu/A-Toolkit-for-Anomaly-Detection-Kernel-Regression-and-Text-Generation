% This function estimates the parameters of a Gaussian distribution using the data in X.
function [mean_values, variances] = estimate_gaussian(X)
    % Initializez matricea si valorile
	[m n] = size(X);
    mean_values = zeros(1, n);
    variances = zeros(1, n);

    mean_values = sum(X) / m;
    variances = (transpose(X - mean_values) * (X-mean_values)) / m;
    
endfunction
