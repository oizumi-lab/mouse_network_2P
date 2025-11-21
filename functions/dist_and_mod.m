function [prob_mod, num_of_D] = dist_and_mod(D_bin, whole_Ci_vec, bin_num)
  if nargin < 3
    bin_num = max(D_bin);
  end
  for bin_num = 1:bin_num
    bin_ind = find(D_bin == bin_num);
    num_of_D(bin_num) = length(bin_ind);
    prob_mod(bin_num) = sum(whole_Ci_vec(bin_ind)) / num_of_D(bin_num);
  end