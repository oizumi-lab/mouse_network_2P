function Ci_modified = get_Ci_sorted(Ci)
  Ci_modified = Ci;
  mod_ind = unique(Ci);
  for ii = 1:length(mod_ind)
    mod_size(ii) = length(find(Ci == mod_ind(ii)));
  end
  [~,ind] = sort(mod_size, 'descend');

  for ii = 1:length(ind)
    Ci_modified(Ci == ind(ii)) = ii;
  end
