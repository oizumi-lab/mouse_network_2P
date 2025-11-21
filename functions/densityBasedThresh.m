function [binaryMat, thresh] = densityBasedThresh(CorrMat, density, option)
%option.negative;      1 or 0
%option.abs;           1 or 0
%option.weighted;      1 or 0
%option.commonThresh;  Threshold value

  if nargin < 3
    option.negative = 0;
    option.weighted = 0;
  end
  if ~isfield(option,'negative')
    option.negative = 0;
  end
  if ~isfield(option,'weighted')
    option.weighted = 0;
  end

  CorrMat = CorrMat - diag(diag(CorrMat));
  N    = size(CorrMat, 1);
  deno = N*(N-1)/2;
  tmp = choosePC(CorrMat(:)');
  if ~option.negative
    if ~isfield(option,'commonThresh')
      tmp = sort(tmp, 'descend');
      tmp = tmp(~isnan(tmp));
      ind = floor(deno * density);
      thresh = tmp(ind);
    else
      thresh = option.commonThresh;
    end
    if thresh <= 0
      %fprintf('Threshold is negative or zero.\n')
    end

    if ~option.weighted
      binaryMat = (CorrMat >= thresh);
    else
      CorrMat(CorrMat < thresh) = 0;
      binaryMat = CorrMat;
    end

  else
    fprintf('negative value\n')
    if ~isfield(option,'commonThresh')
      tmp = sort(tmp, 'ascend');
      tmp = tmp(~isnan(tmp));
      ind = floor(deno * density);
      thresh = tmp(ind);
    else
      thresh = option.commonThresh;
    end
    if thresh >= 0
      fprintf('Threshold is positive or zero.\n')
    end
    binaryMat = (CorrMat <= thresh);
  end

  binaryMat = triu(binaryMat) + triu(binaryMat)';
  if ~option.weighted
    binaryMat = (binaryMat == 1);
  end

end
