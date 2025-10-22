function retval = stochastic_matrix(k_secv_corpus, corpus_words, words_set, k_secv_set, k)
    num_k_seq = numel(k_secv_set);
    num_words = numel(words_set);

    retval = sparse(num_k_seq, num_words);
    for i = 1 : (numel(corpus_words) - k)
        secventa = k_secv_corpus{i};


        if (i + k) <= numel(corpus_words)		% verific sa nu ies din limitele lui corpus_words
            words = corpus_words{i + k};
            k_seq_idx = find(strcmp(k_secv_set, secventa), 1);
            word_idx = find(strcmp(words_set, words), 1);

            if k_seq_idx && word_idx
                retval(k_seq_idx, word_idx) = retval(k_seq_idx, word_idx) + 1;
            endif
        endif
    endfor
endfunction