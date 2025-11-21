% Plot Fig. 3c, d, e, f
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script.

sleep_or_ane = 'sleep';

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));
weighted = 0;
kernel_size_str = num2str(15);
each_nTrials = 200;
roi_ac_option = 'default';
apply_subsample = 0;
calc_all_density = 1;
maxQ_str = '_maxQ';
apply_coarse_graining = 0;
nei_i = [];

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
file_info_str = ['_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str];
loaded_file_path = '../mouse_data/results/';
loaded_file_name = [loaded_file_path, coarse_str, 'consensus_sp_res', file_info_str, '.mat'];

if calc_all_density == 1
  parameter_label = 'Connection density';
elseif calc_all_density == 0
  parameter_label = 'Resolution parameter';
end

if strcmpi(sleep_or_ane, 'sleep')
  mouse_order = [1:4 6 5];
  special_case = 1;
elseif strcmpi(sleep_or_ane, 'ane')
  mouse_order = 1:4;
  special_case = 0;
end

sp_ori = load(loaded_file_name);
load([loaded_file_path, 'basic_info_', sleep_or_ane, '.mat']);
if apply_coarse_graining == 0
  sp_ori.state_label = state_label;
  diff_label = [state_label{1}, ' - ', state_label{2}];
elseif apply_coarse_graining == 1
  if strcmpi(sleep_or_ane, 'sleep')
    diff_label = 'Aw - NR';
  elseif strcmpi(sleep_or_ane, 'ane')
    diff_label = 'Aw - Ane';
  end
end
if weighted == 1 || (calc_all_density == 0 && weighted == 0)
  param_vec = [0.5, 1.0, 1.5, 2.0];
elseif apply_coarse_graining == 0
  param_vec = [0.008 0.01:0.01:0.1 0.15:0.05:0.3];
elseif apply_coarse_graining == 1
  param_vec = 0.05:0.05:0.3;
end

x_a6 = get_x_sleep(sp_ori.Q, 1, special_case);
x_n6 = get_x_sleep(sp_ori.Q, 2, special_case);
measure_all = {sp_ori.Q, sp_ori.moduSize, sp_ori.thresh, sp_ori.Q_same_size};
measure_name = {'Modularity', '# of modules', 'Threshold', 'Modularity (same # of modules)'};

for measure_i = 1:length(measure_all)
  for s_i = 1:2
    measure_mat{measure_i}{s_i} = cell2mat(measure_all{measure_i}{s_i}');
  end
end

for measure_i = 1%:length(measure_all) % if you want to plot the number of modules, threshold, or modularity with the same number of modules, uncomment this line 
  plot_all_network_results(measure_all{measure_i}, param_vec, mouse_list_new, measure_name{measure_i}, mouse_order, sleep_or_ane, parameter_label);
  close;
  for density_i = 1:length(param_vec)
    aw_all = measure_mat{measure_i}{1}(:,density_i);
    nr_all = measure_mat{measure_i}{2}(:,density_i);
    [aw_mean, nr_mean] = plot_state_comparison(sleep_or_ane, aw_all, nr_all, x_a6, x_n6); close;
    res_mean_all{measure_i}{1}(:,density_i) = aw_mean;
    res_mean_all{measure_i}{2}(:,density_i) = nr_mean;
    diff_res{measure_i}(:,density_i) = aw_mean - nr_mean;
    [h{measure_i}(density_i),p(measure_i,density_i),ci{measure_i}(:,density_i),stats] = ttest(aw_mean - nr_mean);
    tstat(measure_i, density_i) = stats.tstat;
    stats_df(measure_i, density_i) = stats.df;
    stats_sd(measure_i, density_i) = stats.sd;
  end

  if apply_coarse_graining == 0
    plot_network_result_mean(res_mean_all{measure_i}, param_vec, sleep_or_ane);
    if length(measure_name{measure_i}) > 20
      ylabel(measure_name{measure_i}, 'fontsize', 15);
    else
      ylabel(measure_name{measure_i});
    end
  elseif apply_coarse_graining == 1
    fig_pos = [100 100 130 100];
    [~, ~, h3, ~] = plot_network_result_mean(res_mean_all{measure_i}, param_vec, sleep_or_ane, fig_pos);
    set(h3, 'MarkerSize', 5)
    ylabel(measure_name{measure_i}, 'fontsize', 10, 'fontname', 'Arial');
    title(['n_{nei} = ', num2str(N_neighbors_list(nei_i))]);
    set(gca, 'fontsize', 10, 'fontname', 'Arial');
    xlim([0 0.35])
    xticks([0:0.1:0.3])
  end
  xlabel(parameter_label);

  if apply_coarse_graining == 0
    figure('Position', [100 100 350 300])
    m_size = 5;
  elseif apply_coarse_graining == 1
    figure('Position', fig_pos)
    m_size = 3;
  end
  fill([param_vec fliplr(param_vec)], [ci{measure_i}(1,:) fliplr(ci{measure_i}(2,:))],[0.9 0.9 0.9], 'EdgeColor', 'none');
  hold on;plot(param_vec, mean(diff_res{measure_i}),'-','color',[0 0 0], 'linewidth', 3); hold on;plot(param_vec, diff_res{measure_i}','o','color',[0 0 0], 'markersize', m_size);
  if calc_all_density == 1
    plot([0 0.3],[0 0], 'Color', [0.5 0.5 0.5])
  elseif calc_all_density == 0
    plot([0.5 2],[0 0], 'Color', [0.5 0.5 0.5])
  end
  xlabel(parameter_label); ylabel(diff_label);
  ylabel(diff_label);
  %xticks([0.01 0.05:0.05:0.5])
  if apply_coarse_graining == 0
    set(gca, 'fontsize', 20)
  elseif apply_coarse_graining == 1
    title(['n_{nei} = ', num2str(N_neighbors_list(nei_i))]);
    set(gca, 'fontsize', 10, 'fontname', 'Arial')
    xlim([0 0.35])
    xticks([0:0.1:0.3])
  end
  box off;
  %fig=gcf; fig.Color='none'; fig.InvertHardcopy = 'off';
end