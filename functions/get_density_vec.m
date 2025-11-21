function density_vec = get_density_vec(apply_coarse_graining)
  if apply_coarse_graining == 0
    density_vec = [0.008 0.01:0.01:0.1 0.15:0.05:0.3];
  elseif apply_coarse_graining == 1
    density_vec = 0.05:0.05:0.3;
  end