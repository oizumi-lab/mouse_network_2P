function [aw_mean, nr_mean] = plot_state_comparison(sleep_or_ane, aw_vec, nr_vec, x_a_new, x_n_new, aw_mean, nr_mean)
  if size(aw_vec,1) == 1
    aw_vec = aw_vec';
  end
  if size(nr_vec,1) == 1
    nr_vec = nr_vec';
  end
  if strcmpi(sleep_or_ane, 'sleep')
    c_map2 = [1 0 0];
  elseif strcmpi(sleep_or_ane, 'ane')
    c_map2 = [1 1 0];
  end

  if nargin < 6
    for i = 1:max(x_a_new)
      aw_mean(i,1) = mean(aw_vec(x_a_new == i), 1);
      nr_mean(i,1) = mean(nr_vec(x_n_new == i), 1);
    end
  end
  n_mouse = length(aw_mean);
  figure('Position', [100 100 1500 900]);
  plot([x_a_new ones(1,n_mouse)*(max(x_a_new)+1)]'-0.1, [aw_vec; aw_mean], 'markersize', 20, 'MarkerFaceColor', [0 0 1], 'MarkerEdgeColor', [0 0 0], 'Marker', "o", 'LineStyle',"none")
  hold on;
  plot([x_n_new ones(1,n_mouse)*(max(x_a_new)+1)]'+0.1, [nr_vec; nr_mean], 'markersize', 20, 'MarkerFaceColor', c_map2, 'MarkerEdgeColor', [0 0 0], 'Marker', "o", 'LineStyle',"none")

  plot([max(x_a_new)+0.9 max(x_a_new)+1.1], [aw_mean nr_mean]', 'color', [0 0 0], 'linewidth',2)
  set(gca, 'fontsize', 30);
  l = num2cell([1:n_mouse]);
  l{n_mouse+1} = 'average';
  xticklabels(l);
  xlabel('Mouse ID');
%{
  violinplot([nr_vec; nr_mean], [x_n_new ones(1,n_mouse)*(max(x_a_new)+1)]', 'ViolinColor', [1 0 0], 'HalfViolin','right', 'MedianColor', [1 0 0]);
  hold on;
  violinplot([aw_vec; aw_mean], [x_a_new ones(1,n_mouse)*(max(x_a_new)+1)]', 'ViolinColor', [0 0 1], 'HalfViolin','left', 'MedianColor', [0 0 1]);
%}

