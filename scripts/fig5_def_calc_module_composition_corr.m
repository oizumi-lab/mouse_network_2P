% Calculate cosine similarity between the entire FOV and partial FOVs.

% If calc_all_density = 0, param_i corresponds to resolution parameter.
% If calc_all_density = 1, param_i corresponds to connection density (param_i = 6 corresponds to K = 0.05).
param_i = 6;

sleep_or_ane = 'ane';
maxQ_str = '_maxQ';
each_nTrials = 200;
weighted = 0;
calc_all_density = 1;

addpath(genpath('../'));
kernel_size_str = num2str(15);
roi_ac_option = 'default';
apply_subsample = 0;
apply_coarse_graining = 0;

loaded_file_path = '../mouse_data/results/';

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, []);
[param_vec, param_str] = get_param_str(calc_all_density, apply_coarse_graining, param_i);

loaded_file_name = [loaded_file_path, 'consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];

load(loaded_file_name, 'Ci');
load([loaded_file_path, 'basic_info_', sleep_or_ane, '.mat'], 'partial_list', 'x_summary', 'y_summary', 'mouse_list');

mod_corr_all{1} = []; mod_corr_all{2} = [];
mod_cos_all{1}  = []; mod_cos_all{2}  = [];
for s_i = 1:2
  for mouse_num = 1:length(mouse_list)
    for fr_i = 1:size(Ci{s_i}{mouse_num}{param_i}, 2)
      mod_size_mat_tmp = [];
      mod_N = max(Ci{s_i}{mouse_num}{param_i}(:, fr_i));
      mod_size_mat_tmp(:,1) = get_each_moduSize(Ci{s_i}{mouse_num}{param_i}(:, fr_i), mod_N);
      for partial_i = 1:length(partial_list{mouse_num})
        mod_size_mat_tmp(:,1+partial_i) = get_each_moduSize(Ci{s_i}{mouse_num}{param_i}(partial_list{mouse_num}{partial_i}, fr_i), mod_N);
        % mod_size_mat_tmp: matrix of size [# of modules] x [# of subregions + 1 (entire FOV)], where each elements corresponds to the number of neurons belonging to each module
      end
      tmp_corr = corrcoef(mod_size_mat_tmp);
      tmp_cos  = calc_cos_sim(mod_size_mat_tmp);
      mod_corr_all{s_i} = [mod_corr_all{s_i} tmp_corr(1,2:end)];
      mod_cos_all{s_i}  = [mod_cos_all{s_i}  tmp_cos(1,2:end)];
    end
  end
end

%save([loaded_file_path, 'module_corr_with_partial_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, param_str, '.mat'], 'mod_corr_all', 'mod_cos_all');