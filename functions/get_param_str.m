function [param_vec, param_str] = get_param_str(calc_all_density, apply_coarse_graining, param_i)
  if calc_all_density == 1
    param_vec = get_density_vec(apply_coarse_graining);
    param_str = ['_density_', num2str(param_vec(param_i))];
  elseif calc_all_density == 0
    param_vec = [0.5, 1.0, 1.5, 2.0];
    param_str = ['_g_', num2str(param_vec(param_i))];
  end