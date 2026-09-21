function [X1,X2,BestF1,BestF2,Iters] = improvedhookejeeves(N, X1, X2,StepSize, MinStepSize, Eps_Fx, MaxIter1,indexs)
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
bGoOn3 = true;
while bGoOn3 == true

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

      BestF = function3(Xnew,indexs);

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

    end



%GETPRODUCERS===================================
bestmembers=[X1,X2];
%                Bests(iteration,:)=[BestF1,BestF2];
population(:,indexs(1,1))=X1;
population(:,indexs(1,2))=X2;
[fvalue1, fvalue2] = eval(exexutefunction);     %fvalue = eval(exexutefunction);
fvalMulti = [fvalue1; fvalue2];
[ archiveNew, fvaluesNew, fvaluesAll, archiveAll, fbestvals(1,1:numObjec),indexs(1,1:numObjec) ] = ...
     getArchiveProducer( fvalMulti', population, fvaluesOld, archiveOld, fvaluesAll, archiveAll, numObjec );
Bests(iteration,:) = fbestvals(1,1:numObjec);
hv(iteration,:) = -hvolume2d(fvaluesNew,P);
