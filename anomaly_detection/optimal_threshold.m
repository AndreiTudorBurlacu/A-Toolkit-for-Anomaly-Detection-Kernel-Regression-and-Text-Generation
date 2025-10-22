% Finds the best threshold to use for selecting outliers.
function [best_epsilon, best_F1, associated_precision, associated_recall] = optimal_threshold(truths, probabilities)
    % Initializez valorile
    best_epsilon = 0;
    best_F1 = 0;
    associated_precision = 0;
    associated_recall = 0;

    % Calculez dimensiunea unui pas
    lungime = (max(probabilities) - min(probabilities)) / 1000;

    for epsilon = min(probabilities):lungime:max(probabilities)
        predictions = (probabilities < epsilon); 		% predictions este un vector de predictii pentru fiecare epsilon
        [false_positives, false_negatives, true_positives] = check_predictions(predictions, truths); 	% calculez numarul de false positives, false negatives si true positives

        precision = true_positives / (true_positives + false_positives);
        recall = true_positives / (true_positives + false_negatives);

        F1 = 2 * (precision * recall) / (precision + recall);

        % gasesc cel mai bun epsilon in functie de F1
        if F1 > best_F1
            best_F1 = F1;
            best_epsilon = epsilon;
            associated_precision = precision;
            associated_recall = recall;
        end
    end
endfunction

