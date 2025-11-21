% Plot Fig. 6
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script

sleep_or_ane = 'sleep';

addpath(genpath('../'));
param_i = 6;
nei_i = [];
maxQ_str = '_maxQ';
each_nTrials = 200;
kernel_size_str = num2str(15);
weighted = 0;
roi_ac_option    = 'default';
calc_all_density = 1;
apply_subsample  = 0;
apply_coarse_graining = 0;

loaded_file_path = '../mouse_data/results/';
[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
[param_vec, param_str] = get_param_str(calc_all_density, apply_coarse_graining, param_i);
file_name_post  = [kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, param_str];

load([loaded_file_path, sleep_or_ane, '_module_ami_', file_name_post, '.mat'], 'aw_size', 'P_same_pair', 'P_same_pair_ave', 'P_same_pair_std');
load([loaded_file_path, 'basic_info_', sleep_or_ane, '.mat'], 'mouse_list_new');

for mouse_num = 1:length(mouse_list_new)
  plotted_res = (P_same_pair{mouse_num} - P_same_pair_ave{mouse_num}) ./ P_same_pair_std{mouse_num};
  plotted_res(isnan(plotted_res)) = 0;
  [aw_aw_raw{mouse_num}, aw_nr_raw{mouse_num}, nr_nr_raw{mouse_num}] = getMIVec(P_same_pair{mouse_num}, aw_size(mouse_num));
  [aw_aw_diff{mouse_num}, aw_nr_diff{mouse_num}, nr_nr_diff{mouse_num}] = getMIVec(P_same_pair{mouse_num} - P_same_pair_ave{mouse_num}, aw_size(mouse_num));
  [aw_aw_zscore{mouse_num}, aw_nr_zscore{mouse_num}, nr_nr_zscore{mouse_num}] = getMIVec(plotted_res, aw_size(mouse_num));
end

LocalPlotResSummary(aw_aw_zscore, aw_nr_zscore, nr_nr_zscore, sleep_or_ane, true);
if strcmpi(maxQ_str, '_maxQ') && weighted == 0 && calc_all_density == 1
  ylim([-10 100])
end
ylabel('Pair-matching rate z-score');

LocalPlotResSummary(aw_aw_raw, aw_nr_raw, nr_nr_raw, sleep_or_ane);
if weighted == 0 && calc_all_density == 1
  ylim([0.5 1.0])
end
ylabel('Pair-matching rate');

LocalPlotResSummary(aw_aw_diff, aw_nr_diff, nr_nr_diff, sleep_or_ane);
ylim([0 0.2])
ylabel({'Observed pair-matching rate', '- that of null model'});

function LocalPlotResSummary(aw_aw, aw_nr, nr_nr, sleep_or_ane, plot_dashed_line)
  if nargin < 5
    plot_dashed_line = false;
  end
  %figure('Position', [100 100 380 400]);
  figure('Position', [100 100 200 200]);
  if strcmpi(sleep_or_ane, 'sleep')
    c_map2 = [0 0 1; 1 0 1; 1 0 0];
    state_label = {'Aw', 'Aw-NR', 'NR'};
    mouse_order = [1:5];
  elseif strcmpi(sleep_or_ane, 'ane')
    c_map2 = [0 0 1; 1 0 1; 0.7 0.7 0];
    state_label = {'Aw', 'Aw-Ane', 'Ane'};
    mouse_order = 1:4;
  end
  for mouse_num = mouse_order
    if mouse_num == 4 && strcmpi(sleep_or_ane, 'sleep')
      mean_val_tmp = [mean([aw_aw{mouse_num}; aw_aw{6}]), mean([aw_nr{mouse_num}; aw_nr{6}]), mean([nr_nr{mouse_num}; nr_nr{6}])];
    else
      mean_val_tmp = [mean(aw_aw{mouse_num}), mean(aw_nr{mouse_num}), mean(nr_nr{mouse_num})];
    end
    res_all{1} = cell2mat(aw_aw'); res_all{2} = cell2mat(aw_nr'); res_all{3} = cell2mat(nr_nr');
    hold on; plot([1:3], mean_val_tmp, 'Color', '[0.5 0.5 0.5]', 'LineWidth', 3);
    for ii = 1:3
      boxplot(res_all{ii}, 'positions', ii, 'colors', c_map2(ii,:), 'Widths', 0.3, 'Symbol', '+', 'OutlierSize', 10);
      plot(ii, mean_val_tmp(ii), 'markersize', 10, 'MarkerFaceColor', c_map2(ii,:), 'MarkerEdgeColor', [0 0 0], 'Marker', "o", 'LineStyle',"none");
    end

    if plot_dashed_line
      plot([0 4], [3 3], 'Color', '[0.5 0.5 0.5]', 'LineWidth', 3, 'LineStyle', '--');
    end
    xlim([0 4]); xticks(1:3);
    xticklabels('');
    xticklabels(state_label);
    %ylim([-10 60])
    %set(gca, 'fontsize', 20);
    set(gca, 'fontsize', 10);
    box off;
  end
end