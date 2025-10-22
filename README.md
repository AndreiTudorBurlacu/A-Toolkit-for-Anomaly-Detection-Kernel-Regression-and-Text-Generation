 1. Detecția anomaliilor

 Functiile primesc primesc o serie de vectori x(i) aflati intr un spatiu de dimensiune n. Functiile calculeaza media datelor de intare, 
 matricea de varianta cat si densitatea de probabilitate pentru fiecare set de date.

 - function [mean_values, variances] = estimate_gaussian(X)  - determina media si varianta pentru un set de date

 - function probability = gaussian_distribution(X, mean_value, variance)   - determina densitatea de probabilitate pen tru un set de date
 folosind distributia gaussiana cu o medie si varianta primite ca parametru in fucntie

 - function [false_positives, false_negatives, true_positives] = check_predictions(predictions, truths)   - determina poztiile false pozitive 
 si negative si pe cele adevarate pozitive si negative intr un set de predictii

 - function [best_epsilon, best_F1, associated_precision, associated_recall] = optimal_threshold(truths, probabilities) - determina cel mai bun factor
 pentru determinarea outlierelor intr un set de date, bazandu se pe best_F1, associated_precision si associated_recall.

   
 2. Kernel Regression

 - function retval = linear_kernel (x, y, other) - implementeaza kernelul liniar
 - function retval = polynomial_kernel (x, y, d) - implementeaza kernelul plinomial
 - function retval = gaussian_kernel (x, y, sigma) - implementeaza kernelul gaussian
 - function [X_train, y_train, X_pred, y_pred] = split_dataset (X, y, percentage) - imparte setul de date intr un set de antrenament si unul de test
 - function [K] = build_kernel (X, f, f_param) - construieste matricea de kernel pe baza unei functii date
 - function [L] = cholesky (A) - implementeaza Cholesky pentru descompunerea LU a unei matrice pozitv definite
 - function [P] = get_lower_inverse (L) - folosind eliminarea gasussiana inverseaza o matrice inferior triunghiulara
 - function [x] = conjugate_gradient (A, b, x0, tol, max_iter) - implementeaza algoritmul pentru metoda gradientului conjugat, rezolvand un sistem
 de ecuatii liniare
 - function [a] = get_prediction_params (K, y, lambda) - estimeaza folosind Cholesky parametrii folositi la evaluare pe baza
 matricii de kernel, a valorilor evaluate si a indicelui de regularizare
 - function [a] = get_prediction_params_iterative (K, y, lambda) - estimeaza aceeasi parametrii ca si functia de mai sus, dar folosind metoda 
 gradientului conjugat
 - function pred = eval_value(x, X, f, f_param, a) - calculeaza estimarea produsa de model pe baza datelor de intrare, a functiei de kernel si a 
 estimarilor parametriilor


 3. Generare de text

 Generarea de text este folosita pentru analizarea si prelucrarea datelor. Atfel datele sunt transformate intr o forma care poate fi ulterior
 prelucrata de diferiti algoritmi de invatare artificiala.

 - function is_punc = punctuation (input) - verifica daca un caracter e semn de punctuatie
 - function retval = distinct_words (tokens) - returneaza tokenurile sortate si unice dintr un set de cuvinte
 - function B = k_secv (A, k) - returneaza un sir de date k-secvente pentru un sir de date unidimensional
 - function unique_cell_array = distinct_k_secv (cell_array) - returneaza secventele sortate si unice
 - function retval = word_idx (distinct_wds) - returneaza un dictionar cu indecsii fiecarui label primit ca parametru
 - function retval = k_secv_idx (distinct_k_sec) - eturneaza un dictionar cu indecsii fiecarei k-secvente primite ca parametru
 - function probs = stochastic_matrix (k_secv_corpus, corpus_words, words_idx, k_secv_idx, k) - creeaza matricea stochastica folosind codificari
 k-secvente orimite ca paramtru
 - function probs = sample_next_word (text, words_idx, k_secv_idx, k, stoch) - returneaza probabilitatiile ultimei k-secvente din text
 - function retval = sample_n_words (text, word_set, kscv_set, k, stoch, word_set, n) - genereaza n cuvinte pornind de la textul dat ca parametru
















