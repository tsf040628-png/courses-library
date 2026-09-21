function [X1,X2,X3,X4,X5,Iters] = hookejeeves(N, X1, X2,X3,X4,X5,StepSize, MinStepSize, Eps_Fx, MaxIter1,indexs)
% Function HOOKEJEEVS performs multivariate optimization using the
% Hooke-Jeeves search method.
%
% Input
%
% N - number of variables
% X - array of initial guesses
% StepSize - array of search step sizes
% MinStepSize - array of minimum step sizes
% Eps_Fx - tolerance for difference in successive function values
% MaxIter - maximum number of iterations
% myFx - name of the optimized function
%
% Output
%
% X - array of optimized variables
% BestF - function value at optimum
% Iters - number of iterations
%


%====================BestF1=====================================
Xnew = X1;
BestF1 = function3(Xnew,indexs);
LastBestF1 = 100 * BestF1 + 100;

bGoOn = true;
Iters = 0;

while bGoOn

  Iters = Iters + 1;
  if Iters > MaxIter1
    break;
  end

  X = Xnew;

  for i=1:N
    bMoved(i) = 0;
    bGoOn2 = true;
    while bGoOn2
      xx = Xnew(i);
      Xnew(i) = xx + StepSize(i);
      F = function3(Xnew,indexs);
      if F < BestF1
        BestF1 = F;
        bMoved(i) = 1;
      else
        Xnew(i) = xx - StepSize(i);
        F = function3(Xnew,indexs);
        if F < BestF1
          BestF1 = F;
          bMoved(i) = 1;
        else
          Xnew(i) = xx;
          bGoOn2 = false;
        end
      end
    end
  end

  bMadeAnyMove = sum(bMoved);

  if bMadeAnyMove > 0
    DeltaX = Xnew - X;
    lambda = 1.1;
%     lambda = linsearch(X, N, lambda, DeltaX, myFx);
    Xnew = X + lambda * DeltaX;
  end

  BestF1 = function3(Xnew,indexs);

  % reduce the step size for the dimensions that had no moves
  for i=1:N
    if bMoved(i) == 0
      StepSize(i) = StepSize(i) / 2;
    end
  end

  if abs(BestF1 - LastBestF1) < Eps_Fx
    break
  end

  LastBestF1 = BestF1;
  bStop = true;
  for i=1:N
    if StepSize(i) >= MinStepSize(i)
      bStop = false;
    end
  end

  bGoOn = ~bStop;
  X1 = Xnew;
end

%=================================BestF2===============================
Xnew = X2;
BestF2 = function4(Xnew,indexs);
LastBestF2 = 100 * BestF2 + 100;

bGoOn = true;
Iters = 0;

while bGoOn

  Iters = Iters + 1;
  if Iters > MaxIter1
    break;
  end

  X = Xnew;

  for i=1:N
    bMoved(i) = 0;
    bGoOn2 = true;
    while bGoOn2
      xx = Xnew(i);
      Xnew(i) = xx + StepSize(i);
      F = function4(Xnew,indexs);
      if F < BestF2
        BestF2 = F;
        bMoved(i) = 1;
      else
        Xnew(i) = xx - StepSize(i);
        F = function4(Xnew,indexs);
        if F < BestF2
          BestF2 = F;
          bMoved(i) = 1;
        else
          Xnew(i) = xx;
          bGoOn2 = false;
        end
      end
    end
  end

  bMadeAnyMove = sum(bMoved);

  if bMadeAnyMove > 0
    DeltaX = Xnew - X;
    lambda = 1.1;
%     lambda = linsearch(X, N, lambda, DeltaX, myFx);
    Xnew = X + lambda * DeltaX;
  end

  BestF2 = function4(Xnew,indexs);

  % reduce the step size for the dimensions that had no moves
  for i=1:N
    if bMoved(i) == 0
      StepSize(i) = StepSize(i) / 2;
    end
  end

  if abs(BestF2 - LastBestF2) < Eps_Fx
    break
  end

  LastBestF2 = BestF2;
  bStop = true;
  for i=1:N
    if StepSize(i) >= MinStepSize(i)
      bStop = false;
    end
  end

  bGoOn = ~bStop;
  X2 = Xnew;
end

%====================BestF3=====================================
Xnew = X3;
BestF3 = function5(Xnew,indexs);
LastBestF3 = 100 * BestF3 + 100;

bGoOn = true;
Iters = 0;

while bGoOn

  Iters = Iters + 1;
  if Iters > MaxIter1
    break;
  end

  X = Xnew;

  for i=1:N
    bMoved(i) = 0;
    bGoOn2 = true;
    while bGoOn2
      xx = Xnew(i);
      Xnew(i) = xx + StepSize(i);
      F = function5(Xnew,indexs);
      if F < BestF3
        BestF3 = F;
        bMoved(i) = 1;
      else
        Xnew(i) = xx - StepSize(i);
        F = function5(Xnew,indexs);
        if F < BestF3
          BestF3 = F;
          bMoved(i) = 1;
        else
          Xnew(i) = xx;
          bGoOn2 = false;
        end
      end
    end
  end

  bMadeAnyMove = sum(bMoved);

  if bMadeAnyMove > 0
    DeltaX = Xnew - X;
    lambda = 1.1;
%     lambda = linsearch(X, N, lambda, DeltaX, myFx);
    Xnew = X + lambda * DeltaX;
  end

  BestF3 = function5(Xnew,indexs);

  % reduce the step size for the dimensions that had no moves
  for i=1:N
    if bMoved(i) == 0
      StepSize(i) = StepSize(i) / 2;
    end
  end

  if abs(BestF3 - LastBestF3) < Eps_Fx
    break
  end

  LastBestF3 = BestF3;
  bStop = true;
  for i=1:N
    if StepSize(i) >= MinStepSize(i)
      bStop = false;
    end
  end

  bGoOn = ~bStop;
  X3 = Xnew;
end

%=================================BestF4===============================
Xnew = X4;
BestF4 = function6(Xnew,indexs);
LastBestF4 = 100 * BestF4 + 100;

bGoOn = true;
Iters = 0;

while bGoOn

  Iters = Iters + 1;
  if Iters > MaxIter1
    break;
  end

  X = Xnew;

  for i=1:N
    bMoved(i) = 0;
    bGoOn2 = true;
    while bGoOn2
      xx = Xnew(i);
      Xnew(i) = xx + StepSize(i);
      F = function6(Xnew,indexs);
      if F < BestF4
        BestF4 = F;
        bMoved(i) = 1;
      else
        Xnew(i) = xx - StepSize(i);
        F = function6(Xnew,indexs);
        if F < BestF4
          BestF4 = F;
          bMoved(i) = 1;
        else
          Xnew(i) = xx;
          bGoOn2 = false;
        end
      end
    end
  end

  bMadeAnyMove = sum(bMoved);

  if bMadeAnyMove > 0
    DeltaX = Xnew - X;
    lambda = 1.1;
%     lambda = linsearch(X, N, lambda, DeltaX, myFx);
    Xnew = X + lambda * DeltaX;
  end

  BestF4 = function6(Xnew,indexs);

  % reduce the step size for the dimensions that had no moves
  for i=1:N
    if bMoved(i) == 0
      StepSize(i) = StepSize(i) / 2;
    end
  end

  if abs(BestF4 - LastBestF4) < Eps_Fx
    break
  end

  LastBestF4 = BestF4;
  bStop = true;
  for i=1:N
    if StepSize(i) >= MinStepSize(i)
      bStop = false;
    end
  end

  bGoOn = ~bStop;
  X4 = Xnew;
end

%=================================BestF5===============================
Xnew = X5;
BestF5 = function7(Xnew,indexs);
LastBestF5 = 100 * BestF5 + 100;

bGoOn = true;
Iters = 0;

while bGoOn

  Iters = Iters + 1;
  if Iters > MaxIter1
    break;
  end

  X = Xnew;

  for i=1:N
    bMoved(i) = 0;
    bGoOn2 = true;
    while bGoOn2
      xx = Xnew(i);
      Xnew(i) = xx + StepSize(i);
      F = function7(Xnew,indexs);
      if F < BestF5
        BestF5 = F;
        bMoved(i) = 1;
      else
        Xnew(i) = xx - StepSize(i);
        F = function7(Xnew,indexs);
        if F < BestF5
          BestF5 = F;
          bMoved(i) = 1;
        else
          Xnew(i) = xx;
          bGoOn2 = false;
        end
      end
    end
  end

  bMadeAnyMove = sum(bMoved);

  if bMadeAnyMove > 0
    DeltaX = Xnew - X;
    lambda = 1.1;
%     lambda = linsearch(X, N, lambda, DeltaX, myFx);
    Xnew = X + lambda * DeltaX;
  end

  BestF5 = function7(Xnew,indexs);

  % reduce the step size for the dimensions that had no moves
  for i=1:N
    if bMoved(i) == 0
      StepSize(i) = StepSize(i) / 2;
    end
  end

  if abs(BestF5 - LastBestF5) < Eps_Fx
    break
  end

  LastBestF5 = BestF5;
  bStop = true;
  for i=1:N
    if StepSize(i) >= MinStepSize(i)
      bStop = false;
    end
  end

  bGoOn = ~bStop;
  X5 = Xnew;
end



% function y = myFxEx(N, X, DeltaX, lambda, myFx)
% 
%   X = X + lambda * DeltaX;
%   y = feval(myFx, X, N);
% 
% % end
% 
% function lambda = linsearch(X, N, lambda, D, myFx)
% 
%   MaxIt = 100;
%   Toler = 0.000001;
% 
%   iter = 0;
%   bGoOn = true;
%   while bGoOn
%     iter = iter + 1;
%     if iter > MaxIt
%       lambda = 0;
%       break
%     end
% 
%     h = 0.01 * (1 + abs(lambda));
%     f0 = myFxEx(N, X, D, lambda, myFx);
%     fp = myFxEx(N, X, D, lambda+h, myFx);
%     fm = myFxEx(N, X, D, lambda-h, myFx);
%     deriv1 = (fp - fm) / 2 / h;
%     deriv2 = (fp - 2 * f0 + fm) / h ^ 2;
%     diff = deriv1 / deriv2;
%     lambda = lambda - diff;
%     if abs(diff) < Toler
%       bGoOn = false;
%     end
%   end