function [X_train, y_train, X_pred, y_pred] = split_dataset (X, y, percentage)
    num_train_samples = round(size(X, 1) * percentage);
    
    X_train = X(1:num_train_samples, :);
    y_train = y(1:num_train_samples, :);
    X_pred = X(num_train_samples+1:end, :);
    y_pred = y(num_train_samples+1:end, :);
endfunction
