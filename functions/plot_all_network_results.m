function t = plot_all_network_results(Q, density_vec, mouse_list_new, measure_name, mouse_order, sleep_or_ane, parameter_label)
  if nargin < 7
    parameter_label = 'Connection density';
  end
  figure('Position', [100 100 1500 800]);
  count = 1;
  if strcmpi(sleep_or_ane, 'sleep')
    t = tiledlayout(2,3);
    c_map2 = [1 0 0];
  elseif strcmpi(sleep_or_ane, 'ane')
    t = tiledlayout(2,2);
    c_map2 = [0.7 0.7 0];
  end
  density_num = length(density_vec);
  for mouse_i = mouse_order
    nexttile;
    h1 = plot(density_vec, mean(Q{1}{mouse_i}(:, 1:density_num),1), '-', 'color', 'b', 'linewidth', 3);
    hold on;
    h2 = plot(density_vec, mean(Q{2}{mouse_i}(:, 1:density_num),1), '-', 'color', c_map2, 'linewidth', 3);
    h3 = plot(density_vec, Q{1}{mouse_i}(:, 1:density_num)', 'markersize', 10, 'MarkerFaceColor', [0 0 1], 'MarkerEdgeColor', [0 0 1], 'Marker', "x", 'LineStyle',"none");
    h4 = plot(density_vec, Q{2}{mouse_i}(:, 1:density_num)','markersize', 5, 'MarkerFaceColor', c_map2, 'MarkerEdgeColor', [0 0 0], 'Marker', "o", 'LineStyle',"none");
    %xticks([0.01 0.05:0.05:0.5])
    set(gca, 'fontsize', 25)
    box off;
    title(['Mouse ', mouse_list_new{mouse_i}], 'fontsize', 30);
    xlabel(t, parameter_label, 'fontsize', 30);
    ylabel(t, measure_name, 'fontsize', 30);
    count = count + 1;
    set(gca, 'Color', 'none');
    set(gcf, 'Color', 'none');
    set(gcf, 'InvertHardcopy', 'off');
  end
