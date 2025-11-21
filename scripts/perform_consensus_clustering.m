% Perform consensus clustering
% Before running this script, calculate modularity by running calc_modularity.m

sleep_or_ane = 'ane';
weighted = 0;
calc_all_density = 1;

% Set the parameters above

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));
roi_ac_option = 'default';
kernel_size_str = num2str(15);
each_nTrials = 200;
apply_subsample  = 0;
apply_coarse_graining = 0;
nei_i = [];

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

tau = 0; reps = 1;
total_time = 0;
for s_i = 1:2
  for j = 1:fr_size(s_i, mouse_num)
    if weighted == 0 && calc_all_density == 1
      loaded_file_name = ['../mouse_data/modularity_res/', coarse_str, 'sp_res_', sleep_or_ane, '_density_all_', num2str(each_nTrials), roi_ac_str, '_', num2str(mouse_num), '_', num2str(s_i), '_', num2str(j), '.mat'];
      load(loaded_file_name, 'Ci_each');
    else
      Ci_each = Ci_all{s_i}{mouse_num}{j};
    end
    N = size(Ci_each, 1);
    n_param = size(Ci_each, 2) / each_nTrials;
    Ci_tmp = nan(N, n_param);
    for param_i = 1:n_param
      tic;
      rng(1);
      tr_set = (param_i-1)*each_nTrials+1 : param_i*each_nTrials;
      ag_mat_each = agreement(Ci_each(:, tr_set));
      ag_mat_each = ag_mat_each / each_nTrials;
      if param_i == 1 && diff_g_condition
      % When modularity is calculated with γ = 0.5, γ for consensus clustering is also set to 0.5 for convergence
        Ci_tmp(:, param_i) = consensus_und(ag_mat_each,tau,reps,g_list(param_i));
      else
        Ci_tmp(:, param_i) = consensus_und(ag_mat_each,tau,reps);
      end
      time = toc;
      total_time = total_time + time;
      disp(['s_i = ', num2str(s_i), ', mouse_num = ', num2str(mouse_num), ', j = ', num2str(j), ' param_i = ', num2str(param_i), ': time = ', num2str(time)]);
      fprintf('# of modules = %d\n', length(unique(Ci_tmp(:, param_i))));
    end
    for param_i = 1:n_param
      Ci{s_i}{mouse_num}{param_i}(:, j) = Ci_tmp(:, param_i);
      moduSize{s_i}{mouse_num}(j, param_i) = length(unique(Ci{s_i}{mouse_num}{param_i}(:, j)));
    end
  end
end
fprintf('total_time = %f\n', total_time);