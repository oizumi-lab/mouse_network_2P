function [Q_all, moduSize_all, Ci_all] = repeat_modularity_analysis(corrMat, g_list, weighted, each_nTrials)
  nTrials = length(g_list) * each_nTrials;
  g_all = repelem(g_list, each_nTrials);
  seed_fixed = 12345;
  rng(seed_fixed);
  trialSeeds = randi(1e6, nTrials, 1);
  Q_all  = nan(nTrials, 1);
  moduSize_all = nan(nTrials, 1);
  Ci_all = nan(size(corrMat, 1), nTrials);
  parfor i = 1 : nTrials
    rng(trialSeeds(i));
    g = g_all(i);
    [Q, moduSize, Ci] = modularity_analysis(corrMat, g, weighted);
    Q_all(i) = Q;
    moduSize_all(i) = moduSize;
    Ci_all(:, i) = Ci;
  end
