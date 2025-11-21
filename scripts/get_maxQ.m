% Get max-Q partitions
% Before running this script, calculate modularity by running calc_modularity.m

sleep_or_ane = 'ane';
% 'sleep' or 'ane'

weighted = 0;
% weighted = 0: binary networks
% weighted = 1: weighted networks

calc_all_density = 1;
% calc_all_density = 1: calculating modularity of binary networks at different connection densities
% calc_all_density = 0: calculating modularity of binary networks (K = 0.05) or weighted networks at different resolution parameters

apply_coarse_graining = 1;
% apply_coarse_graining = 0: modularity of single-cell resolution networks
% apply_coarse_graining = 1: modularity of coarse-grained networks

nei_i = 1;
% nei_i = []:  single-cell resolution networks
% nei_i = 1-7: coarse-grained networks (with # of neighbors 2, 5, 10, 20, 40, 80, 160, respectively)

% Set the parameters above

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));
kernel_size_str = num2str(15);
each_nTrials = 200;
roi_ac_option = 'default';
apply_subsample  = 0;

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);

diff_g_condition = (weighted == 1 || (weighted == 0 && calc_all_density == 0));
if diff_g_condition
  loaded_file_name = append('../mouse_data/modularity_res/', coarse_str, 'sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, '.mat');
  load(loaded_file_name, 'Q_all', 'moduSize_all', 'Ci_all', 'g_list');
end

if strcmpi(sleep_or_ane, 'sleep')
  mouse_num = 5;
  fr_size   = [6, 3];
elseif strcmpi(sleep_or_ane, 'ane')
  mouse_num = 2;
  fr_size   = [5, 1];
end

total_time = 0;
for s_i = 1:2
  for j = 1:fr_size(s_i)
    if weighted == 0 && calc_all_density == 1
      folder_name_pre = '../mouse_data/modularity_res/';
      loaded_file_name = [folder_name_pre, coarse_str, 'sp_res_', sleep_or_ane, '_density_all_', num2str(each_nTrials), roi_ac_str, '_', num2str(mouse_num), '_', num2str(s_i), '_', num2str(j), '.mat'];
      load(loaded_file_name, 'Q_each', 'Ci_each');
    else
      Q_each  = Q_all{s_i}{mouse_num}(:, j);
      Ci_each = Ci_all{s_i}{mouse_num}{j};
    end
    N       = size(Ci_each, 1);
    n_param = size(Ci_each, 2) / each_nTrials;
    Ci_tmp  = nan(N, n_param);
    tic;
    for param_i = 1:n_param
      tr_set = (param_i-1)*each_nTrials+1 : param_i*each_nTrials;
      max_ind_list = find(Q_each(tr_set, 1) == max(Q_each(tr_set, 1)));
      max_ind = (param_i-1)*each_nTrials + max_ind_list(1);        
      Q{s_i}{mouse_num}(j, param_i)        = Q_each(max_ind, 1);
      Ci{s_i}{mouse_num}{param_i}(:, j)    = Ci_each(:, max_ind);
      moduSize{s_i}{mouse_num}(j, param_i) = length(unique(Ci{s_i}{mouse_num}{param_i}(:, j)));
    end
    time = toc;
    disp(['s_i = ', num2str(s_i), ', mouse_num = ', num2str(mouse_num), ', j = ', num2str(j), ', time = ', num2str(time)]);
    total_time = total_time + time;
  end
end
fprintf('total_time = %f\n', total_time);