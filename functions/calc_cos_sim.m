function cos_sim = calc_cos_sim(A)
% Calculate cosine similarity between each pair of rows in matrix A
% A: matrix where each row is a vector
% cos_sim: matrix of cosine similarities

    % Normalize each row of A
    norms = sqrt(sum(A.^2, 1));
    A_normalized = A ./ norms;

    % Calculate cosine similarity
    cos_sim = A_normalized' * A_normalized;
    
    % Ensure the diagonal is 1 (self-similarity)
    cos_sim(1:size(cos_sim, 1) + 1:end) = 1;
end