% Plot Fig. 5g, h, 7g, h
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script.

sleep_or_ane = 'sleep'; % 'sleep' or 'ane'


addpath(genpath('../'));

% Fig. 5g, h
param_i = 6;
apply_coarse_graining = 0;
nei_i = [];

% Fig. 7g, h
% If you want to plot these figures, uncomment the following lines and comment out the parameters for Fig. 5g, h
%param_i = 1;
%apply_coarse_graining = 1;
%nei_i = 5;


maxQ_str = '_maxQ';
each_nTrials = 200;
kernel_size_str = num2str(15);
weighted = 0;
roi_ac_option    = 'default';
calc_all_density = 1;
apply_subsample  = 0;
fine_bin_str = '';

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
[param_vec, param_str] = get_param_str(calc_all_density, apply_coarse_graining, param_i);

loaded_file_path = '../mouse_data/results/';
file_name_post   = [kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, param_str, fine_bin_str];

load([loaded_file_path, 'dist_and_module_res_', coarse_str, sleep_or_ane, '_', file_name_post, '.mat'])

prob_summary     = get_prob_summary(prob_mod, sleep_or_ane);

plot_dist_and_module_pair(prob_summary, sleep_or_ane);
ylim([0 1.1])
set(gca, 'fontname', 'Arial');
set(gca, 'fontsize', 15);
xtickangle(45);
if apply_coarse_graining == 1
  set(gcf, 'Position', [100 100 120 240]);
end
if weighted == 1 && apply_coarse_graining == 0
  set(gcf, 'Position', [100 100 120 200]);
  title('');
  xlabel('');
  ylabel('');
elseif apply_coarse_graining == 1
  set(gcf, 'Position', [100 100 180 300]);
  xtickangle(90);
  ylabel(['Proportion of neuron pairs', char(10), 'belonging to the same module']);
  set(gca, 'fontsize', 12);
end