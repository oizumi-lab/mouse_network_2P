% Calculate pair-matching rate of modules

% If calc_all_density = 0, param_i corresponds to resolution parameter.
% If calc_all_density = 1, param_i corresponds to connection density (param_i = 6 corresponds to K = 0.05).
param_i = 6;

sleep_or_ane = 'ane';
nei_i = [];
maxQ_str = '_maxQ';
each_nTrials = 200;
weighted = 0;
calc_all_density = 1;

roi_ac_option         = 'default';
apply_subsample       = 0;
apply_coarse_graining = 0;
kernel_size_str       = num2str(15);

loaded_file_path = '../mouse_data/results/';

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
[param_vec, param_str] = get_param_str(calc_all_density, apply_coarse_graining, param_i);

file_name_post   = [kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str];
loaded_file_name = [loaded_file_path, coarse_str, 'consensus_sp_res_', sleep_or_ane, file_name_post, '.mat'];

analyzed_data = load(loaded_file_name, 'Q', 'Ci');

[aw_size, nr_size, P_same_pair, P_same_pair_ave, P_same_pair_std] = calcStabilityAll(analyzed_data, param_i);

%save([loaded_file_path, sleep_or_ane, '_module_ami_', file_name_post, param_str, '.mat'], 'aw_size', 'nr_size', 'P_same_pair', 'P_same_pair_ave', 'P_same_pair_std');

function [aw_size, nr_size, P_same_pair, P_same_pair_ave, P_same_pair_std] = calcStabilityAll(sleep_Q, density_i)
  for mouse_i = 1:length(sleep_Q.Q{1})
    Ci_all = [sleep_Q.Ci{1}{mouse_i}{density_i}, sleep_Q.Ci{2}{mouse_i}{density_i}];
    fr_length(mouse_i) = size(Ci_all, 2);
    aw_size(mouse_i)   = size(sleep_Q.Ci{1}{mouse_i}{density_i}, 2);
    nr_size(mouse_i)   = fr_length(mouse_i) - aw_size(mouse_i);

    idx_pairs = nchoosek(1:fr_length(mouse_i), 2);
    N_pairs   = size(idx_pairs, 1);

    P_same_pair_tmp = zeros(N_pairs, 1);
    P_same_pair_ave_tmp = zeros(N_pairs, 1);
    P_same_pair_std_tmp = zeros(N_pairs, 1);
    tic;
    parfor idx = 1:N_pairs
      fr_i = idx_pairs(idx, 1);
      fr_j = idx_pairs(idx, 2);
      P_same_pair_tmp(idx) = same_pair_Ci(Ci_all(:, fr_i), Ci_all(:, fr_j));
      [P_same_pair_ave_tmp(idx), P_same_pair_std_tmp(idx)] = same_pair_Ci_ave(Ci_all(:, fr_i), Ci_all(:, fr_j));
    end
    time = toc;
    fprintf('Mouse %i N_pairs %i time %f\n', mouse_i, N_pairs, time);

    P_same_pair{mouse_i} = zeros(fr_length(mouse_i), fr_length(mouse_i));
    P_same_pair_ave{mouse_i} = zeros(fr_length(mouse_i), fr_length(mouse_i));
    P_same_pair_std{mouse_i} = zeros(fr_length(mouse_i), fr_length(mouse_i));
    for idx = 1:N_pairs
      fr_i = idx_pairs(idx, 1);
      fr_j = idx_pairs(idx, 2);
      P_same_pair{mouse_i}(fr_i, fr_j) = P_same_pair_tmp(idx);
      P_same_pair_ave{mouse_i}(fr_i, fr_j) = P_same_pair_ave_tmp(idx);
      P_same_pair_std{mouse_i}(fr_i, fr_j) = P_same_pair_std_tmp(idx);
    end
    P_same_pair{mouse_i} = P_same_pair{mouse_i} + P_same_pair{mouse_i}';
    P_same_pair_ave{mouse_i} = P_same_pair_ave{mouse_i} + P_same_pair_ave{mouse_i}';
    P_same_pair_std{mouse_i} = P_same_pair_std{mouse_i} + P_same_pair_std{mouse_i}';
  end
end

function [P_same_pair] = same_pair_Ci(CiA, CiB)
  if size(CiA, 1) == 1
    CiA = CiA';
  end
  if size(CiB, 1) == 1
    CiB = CiB';
  end
  CiA_mat = CiA == CiA';
  CiB_mat = CiB == CiB';
  CiA_vec = CiA_mat(triu(true(size(CiA_mat)), 1));
  CiB_vec = CiB_mat(triu(true(size(CiB_mat)), 1));
  N_all_pair = length(CiA_vec);
  N_same_pair = sum(CiA_vec == CiB_vec);
  P_same_pair = N_same_pair / N_all_pair;
end

function [P_same_pair_ave, P_same_pair_std] = same_pair_Ci_ave(CiA, CiB)
  for ii = 1:100
    CiB_shuffled = CiB(randperm(length(CiB)));
    P_same_pair(ii) = same_pair_Ci(CiA, CiB_shuffled);
  end
  P_same_pair_ave = mean(P_same_pair);
  P_same_pair_std = std(P_same_pair);
end