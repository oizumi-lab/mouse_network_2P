% Plot Fig. 5a, b, c
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script.

sleep_or_ane = 'ane'; % 'sleep' or 'ane'

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));
weighted = 0;
each_nTrials = 200;
roi_ac_option = 'default';
calc_all_density = 1;
apply_subsample = 0;
maxQ_str = '_maxQ';
kernel_size_str = num2str(15);
apply_coarse_graining = 0;
nei_i = [];

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);

use_gray     = 0;

if strcmpi(sleep_or_ane, 'sleep')
  fr = 1500;
  mouse_num = 5;
  fr_i = 2;
elseif strcmpi(sleep_or_ane, 'ane')
  fr = 2900;
  mouse_num = 2;
  fr_i = 1;
end
measures_file_name = ['consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str];

folder_path_pre = '../mouse_data/results/';
color_map_ki = [0.8 0.8 0.8;
0.9290 0.6940 0.1250;
0 0 1;
0 1 1;
1 0 1;
0.4660 0.6740 0.1880;
0 0.4470 0.7410;
0.8500 0.3250 0.0980;
0.4940 0.1840 0.5560;
0.3010 0.7450 0.9330;
0.6350 0.0780 0.1840];

load([folder_path_pre, 'basic_info_', sleep_or_ane, '.mat'], 'x_summary', 'y_summary', 'mouse_list', 'partial_list');

if weighted == 0
  load([folder_path_pre, measures_file_name, '.mat'], 'Ci', 'density_vec');
  param_vec = density_vec;
  param_i = 6; % if you want to plot the results for other connection density, change this value (param_i = 6 corresponds to K = 0.05)
elseif weighted == 1 || (weighted == 0 && calc_all_density == 0)
  load([folder_path_pre, measures_file_name, '.mat'], 'Ci');
  param_vec = [0.5, 1.0, 1.5, 2.0];
  param_i = 2; % if you want to plot the results for other resolution parameter, change this value (param_i = 2 corresponds to g = 1.0)
end

load_sleep_or_ane_data;

dataMat = smoothed_spike;

for s_i = 1:2 %s_i = 1 -> Awake, s_i = 2 -> NREM or Anesthesia
  sleep_ind = frame.used_frame{s_i}(1+fr*(fr_i-1):fr*fr_i);
  corrMat = corrcoef(dataMat(:, sleep_ind)');
  corrMat(isnan(corrMat)) = 0;
  corrMat = corrMat - diag(diag(corrMat));
  if weighted == 0
    binaryMat = densityBasedThresh(abs(corrMat), density_vec(param_i));
  elseif weighted == 1
    binaryMat = corrMat;
  end
  Ci_modified = get_Ci_sorted(Ci{s_i}{mouse_num}{param_i}(:,fr_i));
  [~,w_ind] = sort(Ci_modified);

  % Plot adjacency matrix and time series sorted by modules
  moduleClrCoding = plot_network_with_Ci_label(dataMat(w_ind, sleep_ind), binaryMat(w_ind, w_ind), Ci_modified(w_ind), use_gray);

  if strcmpi(sleep_or_ane, 'sleep')
    p_i = 4; 
  elseif strcmpi(sleep_or_ane, 'ane')
    p_i = 7;
  end
  
  % Plot module map
  figure('Position', [100 100 300 300]);
  plot_Module_MAP(x_summary{mouse_num}, y_summary{mouse_num}, Ci_modified, 5, moduleClrCoding); axis equal; xticks([]); yticks([]);
  ax = gca; ax.XAxis.Visible = 'off'; ax.YAxis.Visible = 'off';
  part_x = x_summary{mouse_num}(partial_list{mouse_num}{p_i});
  part_y = y_summary{mouse_num}(partial_list{mouse_num}{p_i});
  hold on; rectangle('position',[min(part_x) min(part_y) max(part_x)-min(part_x) max(part_y)-min(part_y)], 'edgecolor', [0 0 0], 'linewidth',3);

  % Get time series and adjacency matrix for a partial field of view
  partMat = dataMat(partial_list{mouse_num}{p_i}, sleep_ind);
  partCi  = Ci_modified(partial_list{mouse_num}{p_i});
  partbinaryMat = binaryMat(partial_list{mouse_num}{p_i}, partial_list{mouse_num}{p_i});
  [~,p_ind] = sort(partCi);

  % Plot time series and adjacency matrix for a part of the field of view
  moduleClrCoding = plot_network_with_Ci_label(partMat(p_ind, :), partbinaryMat(p_ind, p_ind), partCi(p_ind), use_gray);

  % Plot module map for a partial field of view
  figure('Position', [100 100 300 300]);
  plot_Module_MAP(part_x, part_y, partCi, 20, moduleClrCoding); axis equal; xticks([]); yticks([]); ax = gca; ax.XAxis.Visible = 'off'; ax.YAxis.Visible = 'off';
end