% Plot Fig. 7f
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script

sleep_or_ane = 'sleep';

addpath(genpath('../'));
each_nTrials = 200;
kernel_size_str = num2str(15);
weighted = 0;
roi_ac_option = 'default';
calc_all_density = 1;
apply_subsample = 0;
maxQ_str = '_maxQ';
nei_i = 5;
param_i = 1;
apply_coarse_graining = 1;

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
loaded_file_path = '../mouse_data/results/';
loaded_file_name = [loaded_file_path, coarse_str, 'consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];

load(loaded_file_name, 'Ci');
load([loaded_file_path, 'basic_info_', sleep_or_ane, '.mat'], 'x_summary', 'y_summary', 'state_label');

if strcmpi(sleep_or_ane, 'sleep')
  mouse_num = 5;
  fr_i = 2;
elseif strcmpi(sleep_or_ane, 'ane')
  mouse_num = 2;
  fr_i = 1;
end
m_size = 20;

idx = get_close_clustering(x_summary{mouse_num}, y_summary{mouse_num}, N_neighbors_list(nei_i));
[~, x_coarse, y_coarse] = spatial_coarse_graining([], x_summary{mouse_num}, y_summary{mouse_num}, idx);

for s_i = 1:2
  Ci_modified = get_Ci_sorted(Ci{s_i}{mouse_num}{param_i}(:,fr_i));
  nModule = length(unique(Ci_modified));
  moduleClrCoding = hsv(nModule);
  figure('Position', [100 100 150 150]);
  plot_Module_MAP(x_coarse, y_coarse, Ci_modified, m_size, moduleClrCoding); axis equal;
  xticks([]); yticks([]); ax = gca; ax.XAxis.Visible = 'off'; ax.YAxis.Visible = 'off';
end