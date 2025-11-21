function percentile_title_list = get_percentile_title(percentile_list)
  for list_i = 1:length(percentile_list)
    if list_i == 1
      percentile_title_list{list_i} = [num2str(percentile_list(list_i) * 100), '%'];
    else
      percentile_title_list{list_i} = [num2str(percentile_list(list_i - 1) * 100), '% - ', num2str(percentile_list(list_i) * 100), '%'];
    end
  end