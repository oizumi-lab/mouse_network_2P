% Plot Fig. 4a, b

addpath(genpath('../'));
sleep_or_ane_list = {'ane', 'sleep'};
loaded_file_path = '../mouse_data/results/';
for sleep_or_ane_cell = sleep_or_ane_list
  sleep_or_ane = sleep_or_ane_cell{1};
  if strcmpi(sleep_or_ane, 'sleep')
    used_mouse_num = 5;
  elseif strcmpi(sleep_or_ane, 'ane')
    used_mouse_num = 2;
  end
  kernel_size_str = num2str(15);
  each_nTrials = 200;
  roi_ac_option = 'default';
  weighted = 0;
  calc_all_density = 1;
  apply_subsample = 0;
  apply_coarse_graining = 0;
  coarse_str = '';
  maxQ_str = '_maxQ';
  nei_i = [];

  [roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
  loaded_file_name = [loaded_file_path, coarse_str, 'consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];
  load(loaded_file_name, 'Q_vec', 'density_vec');
  load([loaded_file_path, 'basic_info_', sleep_or_ane, '.mat'], 'mouse_list', 'mouse_list_new');
  for density_i = 6 %if you want to plot the results for other connection density, change this value
    LocalPlotRes(Q_vec, sleep_or_ane, mouse_list_new, density_i, density_vec);
  end
end


function t = LocalPlotRes(Q_vec, sleep_or_ane, mouse_list_new, density_i, density_vec)
  figure('Position', [100 100 800 800]);
  if strcmpi(sleep_or_ane, 'sleep')
    t = tiledlayout(2,3);
    c_map2 = [1 0 0];
    mouse_order = [1:4 6 5];
    used_bin_width = 1e-5;
  elseif strcmpi(sleep_or_ane, 'ane')
    t = tiledlayout(2,2);
    c_map2 = [1 1 0];
    mouse_order = 1:4;
    used_bin_width = 3e-5;
  end
  for mouse_num = mouse_order
    nexttile;
    for s_i = 1:2
      Q_tmp = Q_vec{s_i}{mouse_num}{density_i}(:);
      hold on;
      if s_i == 1
        if density_i == 6
          f_hist = histogram(Q_tmp, 'binWidth', used_bin_width, 'Normalization', 'probability', 'FaceColor', [0 0 1]);
        else
          f_hist = histogram(Q_tmp, 'Normalization', 'probability', 'FaceColor', [0 0 1]);
        end
      elseif density_i == 6
        histogram(Q_tmp, 'binWidth', used_bin_width, 'Normalization', 'probability', 'FaceColor', c_map2);
      else
        histogram(Q_tmp, 'binWidth', f_hist.BinWidth, 'Normalization', 'probability', 'FaceColor', c_map2);
      end
    end
    title(['Mouse ', mouse_list_new{mouse_num}])
    set(gca, 'FontSize', 20);
    %set(gca, 'Color', 'none');
    %set(gcf, 'Color', 'none');
    %set(gcf, 'InvertHardcopy', 'off');
  end
  xlabel(t, 'Q_i', 'fontsize', 20);
  ylabel(t, 'Probability', 'fontsize', 20);
  title(t, ['K = ', num2str(density_vec(density_i))], 'fontsize', 20);
end