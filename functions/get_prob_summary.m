function prob_summary = get_prob_summary(prob_mod, sleep_or_ane)
  if strcmpi(sleep_or_ane, 'sleep')
    num_of_mice = 5;
  elseif strcmpi(sleep_or_ane, 'ane')
    num_of_mice = 4;
  end
  for s_i = 1:2
    mouse_count = 1;
    for mouse_num = 1:num_of_mice
      if strcmpi(sleep_or_ane, 'sleep') && mouse_num == 4
        prob_mean   = mean([prob_mod{mouse_num}{s_i};   prob_mod{6}{s_i}],  1);
      else
        prob_mean   = mean(prob_mod{mouse_num}{s_i},  1);
      end
      prob_summary{s_i}(mouse_count, :)  = prob_mean;
      mouse_count = mouse_count + 1;
    end
  end