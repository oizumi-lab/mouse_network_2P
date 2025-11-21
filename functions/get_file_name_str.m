function [roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i)
  if strcmpi(roi_ac_option, 'before')
    roi_ac_str = '_before';
    if apply_subsample == 1
      roi_ac_str = [roi_ac_str, '_subsamp'];
    end
  else
    roi_ac_str = '';
  end

  if weighted == 0
    if calc_all_density == 0
      weighted_str = '_density05';
    elseif calc_all_density == 1
      weighted_str = '_densityall';
    end
  elseif weighted == 1
    weighted_str = '_weighted';
  end

  if apply_coarse_graining == 1
    N_neighbors_list = [2, 5, 10, 20, 40, 80, 160];
    coarse_str = ['coarse', num2str(N_neighbors_list(nei_i)), '_'];
  elseif apply_coarse_graining == 0
    N_neighbors_list = [];
    coarse_str = '';
  end