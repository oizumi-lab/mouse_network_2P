% Plot Fig. 7b, c, d, e
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script

sleep_or_ane = 'ane'; % 'sleep' or 'ane'

addpath(genpath('../'));
each_nTrials = 200;
kernel_size_str = num2str(15);
weighted = 0;
roi_ac_option = 'default';
calc_all_density = 1;
apply_subsample = 0;
maxQ_str = '_maxQ';

loaded_file_path = '../mouse_data/results/';

% get data without coarse-graining
apply_coarse_graining = 0;
if calc_all_density == 1
  density_cell_i = 6; % connection density
elseif calc_all_density == 0
  density_cell_i = 2; % resolution parameter
end
[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, []);
loaded_file_name = [loaded_file_path, coarse_str, 'consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];
load(loaded_file_name, 'Q');
for s_i = 1:2
  for mouse_num = 1:size(Q{s_i}, 2)
    Q_diff_lv{s_i}{mouse_num} = Q{s_i}{mouse_num}(:, density_cell_i);
  end
end

% get data with different levels of coarse-graining
apply_coarse_graining = 1;
if calc_all_density == 1
  density_coarse_i = 1; % connection density
elseif calc_all_density == 0
  density_coarse_i = 2; % resolution parameter
end
for nei_i = 1:7
  [roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
  loaded_file_name = [loaded_file_path, coarse_str, 'consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];
  load(loaded_file_name, 'Q');
  for s_i = 1:2
    for mouse_num = 1:size(Q{s_i}, 2)
      Q_diff_lv{s_i}{mouse_num} = [Q_diff_lv{s_i}{mouse_num}, Q{s_i}{mouse_num}(:, density_coarse_i)];
    end
  end
end

N_neighbors_list_new = [1, N_neighbors_list];
nei_num = 1:length(N_neighbors_list_new);

x_a6 = get_x_sleep(Q_diff_lv, 1);
x_n6 = get_x_sleep(Q_diff_lv, 2);

for s_i = 1:2
  measure_mat{s_i} = cell2mat(Q_diff_lv{s_i}');
end

for nei_i = 1:length(N_neighbors_list_new)
  aw_all = measure_mat{1}(:,nei_i);
  nr_all = measure_mat{2}(:,nei_i);
  [aw_mean, nr_mean] = plot_state_comparison(sleep_or_ane, aw_all, nr_all, x_a6, x_n6); close;
  res_mean_all{1}(:,nei_i) = aw_mean;
  res_mean_all{2}(:,nei_i) = nr_mean;
  diff_res(:,nei_i) = aw_mean - nr_mean;
  [h(nei_i),p(nei_i),ci(:,nei_i),stats] = ttest(aw_mean - nr_mean);
end

[~, ~, h3, h4] = plot_network_result_mean(res_mean_all, nei_num, sleep_or_ane, [100 100 130 100]);
set(h3, 'MarkerSize', 5)
set(h4, 'MarkerSize', 3)
set(gca, 'fontsize', 8, 'fontname', 'Arial')
xticks(nei_num)
xlim([0 nei_num(end)+1])
xticklabels(N_neighbors_list_new)
xtickangle(0)

figure('Position', [100 100 130 100])
fill([nei_num fliplr(nei_num)], [ci(1,:) fliplr(ci(2,:))],[0.9 0.9 0.9], 'EdgeColor', 'none');
hold on;plot(nei_num, mean(diff_res),'-','color',[0 0 0], 'linewidth', 3); hold on;plot(nei_num, diff_res,'o','color',[0 0 0], 'markersize', 3); plot([0 nei_num(end)],[0 0], 'Color', [0.5 0.5 0.5])
set(gca, 'fontsize', 8, 'fontname', 'Arial')
xticks(nei_num)
xlim([0 nei_num(end)+1])
xticklabels(N_neighbors_list_new)
xtickangle(0)
box off;
