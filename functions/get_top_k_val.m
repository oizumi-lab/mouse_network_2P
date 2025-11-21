function [top_k_val, top_k_ind] = get_top_k_val(input_vec, k)
  sorted_vec = sort(input_vec, 'descend');
  N = length(input_vec);
  top_k_val = sorted_vec(floor(N * k));
  top_k_ind = input_vec >= top_k_val;
end