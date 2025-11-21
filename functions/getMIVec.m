function [aw_aw, aw_nr, nr_nr] = getMIVec(ami_res_mat, aw_size_i)
  aw_aw = ami_res_mat(1:aw_size_i, 1:aw_size_i);
  aw_aw = aw_aw(triu(true(size(aw_aw)), 1));
  aw_nr = ami_res_mat(1:aw_size_i, aw_size_i+1:end);
  aw_nr = aw_nr(:);
  nr_nr = ami_res_mat(aw_size_i+1:end, aw_size_i+1:end);
  nr_nr = nr_nr(triu(true(size(nr_nr)), 1));
end