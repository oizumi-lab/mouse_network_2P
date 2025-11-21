function x_res = get_x_sleep(Q, s_i, special_case)
  if nargin < 3
    special_case = 1;
  end
  num_of_mice = length(Q{s_i});
  x_res = [];
  for mouse_i = 1:num_of_mice    
    if special_case == 1 & mouse_i == 6
      x_res = [x_res, ones(1, size(Q{s_i}{mouse_i}, 1)) * 4];
    else
      x_res = [x_res, ones(1, size(Q{s_i}{mouse_i}, 1)) * mouse_i];
    end
  end