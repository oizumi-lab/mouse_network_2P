function f = choosePC(PC)
%%the size of PC must be 1*(K^2)
  N = sqrt(size(PC,2));
  pairs = nchoosek([1:N],2);
  S = size(pairs,1);
  f = zeros(1,S);
  for z = 1:S
    i = pairs(z,1);
    j = pairs(z,2);
    f(z) = PC(N * (j-1) + i);
  end
