function moduSize_vec = get_each_moduSize(Ci, N)
  for i = 1:N
    moduSize_vec(i,1) = length(find(Ci == i));
  end
