%function [ output_args ] = main( input_args )
clear all,clc,close all
global PopSize
global fname
File_path.solution_path = 'solution_data';
File_path.case_path = 'case_data';
%添加路径：PF文件、运行后的结果文件夹
addpath(File_path.case_path,File_path.solution_path);
addpath('PPPA_Fast_HV');
%mex PPPA_Fast_HV\mexPPPA.cpp

NUMBER1 = 1;  
NUMBER2 = 30;
rangersPercent = 0.2;
pursuitAngleCoefficient = 2;
turingAngleCoefficient = 8;
initAngle = pi/4;
aCoefficient = 1;
bCoefficient = 1;
%                 1  2   3   4   5
maxIter = 100;  % 迭代次数
% 1:SCH;    2:FON   3:POL   4:KUR   5:ZDT1
%       1 2 3 4 5
flag = [1 1 1 ];
% =====================f2================================
if flag(2)==1
    PopSize = 40;
    lmaxCoefficient = 1;
    initAngle = pi/4;
    aCoefficient = 1;
    bCoefficient = 1;
    
    fname = 'function2';  % 函数入口
    fprintf('===============================FON===============================\n');
    NDim = 24;
    numObjec=3;
    initProducer=[];
    direcDul = 6;  NumCoeffi = 1;  tempFlag = 1;   c1 = 1; c2 = 1.0;   NumCoeffi = 0;  numShift1 = 1;
    if NDim > 6
        flagDirec = 1;      %1则用修改后的，0用原有的坐标转换方程
    else
        flagDirec = 0;      %1则用修改后的，0用原有的坐标转换方程
    end
    figure(2);
    [fvaluesNewIter,hv ] = GSOMP_4(fname,NDim,maxIter,flagDirec,numObjec,initProducer,rangersPercent,pursuitAngleCoefficient,turingAngleCoefficient,lmaxCoefficient,initAngle,aCoefficient,bCoefficient,direcDul,c1,c2,NumCoeffi,PopSize);
    
    fprintf('\n');

    %save result
%     save([File_path.solution_path,'/','fvaluesNewsConstraint2.mat'],...
%         [File_path.solution_path,'/','fbestvals'],...
%         [File_path.solution_path,'/','bestmembers'],...
%         [File_path.solution_path,'/','archiveNew'],...
%         [File_path.solution_path,'/','fvaluesNew'],...
%         [File_path.solution_path,'/','fvaluesAll'],...
%         [File_path.solution_path,'/','archiveAll'],...
%         [File_path.solution_path,'/','hv'],...
%         [File_path.solution_path,'/','t'])
    
    %先存一下原始数据方便操作
    f_save_Value = fvaluesNew;
    %画图：
    fvaluesNew(:,2) = -fvaluesNew(:,2);%画图前的处理，将裕度处理到正常值
    %min-max标准归一化
    f_size = size(fvaluesNew);
    f_min = repmat(min(fvaluesNew),f_size(1),1);
    fvaluesNew = (fvaluesNew - f_min)./(max(fvaluesNew)-min(fvaluesNew));
    fvaluesNew = fvaluesNew + 0.1;
    %1-2；1-3；1-4；1-5；2-3；2-4；2-5；3-4；3-5；4-5
     %暂时不进行数据的变化fvaluesNew(:,2)=fvaluesNew(:,2)*10000+1450;
     
    figure(1);
    plot( fvaluesNew(:,1), fvaluesNew(:,2), '.r' );    
    grid on;
    title('F1-F2');
    
    figure(2);
    plot( fvaluesNew(:,1), fvaluesNew(:,3), '.r' );    
    grid on;
    title('F1-F3');
    
    figure(3);
    plot( fvaluesNew(:,1), fvaluesNew(:,4), '.r' );    
    grid on;
    title('F1-F4');
    
    figure(4);
    plot( fvaluesNew(:,1), fvaluesNew(:,5), '.r' );    
    grid on;
    title('F1-F5');
    
    figure(5);
    plot( fvaluesNew(:,2), fvaluesNew(:,3), '.r' );    
    grid on;
    title('F2-F3');
    
    figure(6);
    plot( fvaluesNew(:,2), fvaluesNew(:,4), '.r' );    
    grid on;
    title('F2-F4');
    
    figure(7);
    plot( fvaluesNew(:,2), fvaluesNew(:,5), '.r' );    
    grid on;
    title('F2-F5');
    
    figure(8);
    plot( fvaluesNew(:,3), fvaluesNew(:,4), '.r' );    
    grid on;
    title('F3-F4');
    
    figure(9);
    plot( fvaluesNew(:,3), fvaluesNew(:,5), '.r' );    
    grid on;
    title('F3-F5');
    
    figure(10);
    plot( fvaluesNew(:,4), fvaluesNew(:,5), '.r' );    
    grid on;
    title('F4-F5');
        
end
hold on;
    
% 
%     [V,loss] = function3(cur,Slim_max,x);
%     figure(1)
%     plot(V,loss);
%    
    %figure(3)
    %plot(hv);
% =====================f3================================
% if flag(3)==1
%     lmaxCoefficient = [1];
%     initAngle = pi/4;
%     aCoefficient = 1;
%     bCoefficient = 1;
%     
%     tic
%     fname = 'POL';
%     fprintf('===============================POL===============================\n');
%     NDim = 2;
%     PopSize = 100;
%     numObjec=2;
%     initProducer=[];
%     direcDul = 6;  NumCoeffi = 1;  tempFlag = 1;   c1 = 1; c2 = 1.0;   NumCoeffi = 0;  numShift1 = 1;
%     if NDim > 6
%         flagDirec = 1;      %1则用修改后的，0用原有的坐标转换方程
%     else
%         flagDirec = 0;      %1则用修改后的，0用原有的坐标转换方程
%     end
%     [ fbestvals, bestmembers, archiveNew, fvaluesNew, fvaluesAll, archiveAll ] = GSOMP_2(fname,NDim,maxIterVector(2),flagDirec,numObjec,initProducer,rangersPercent,pursuitAngleCoefficient,turingAngleCoefficient,lmaxCoefficient,initAngle,aCoefficient,bCoefficient,direcDul,c1,c2,NumCoeffi,numShift1);
%     
%     fprintf('\n');
%     t = toc
%     save('fvaluesNewsPOL.mat','fbestvals','bestmembers','archiveNew','fvaluesNew','t');
%     
%     figure(3)
%     size(fvaluesNew)
%     plot( fvaluesNew(:,1), fvaluesNew(:,2), '.k' );
%     grid on
%     xlabel('f1');
%     ylabel('f2');
%     title('POL--Pareto Front Obtained by FGSOMP');
% end
% =====================f4================================
% if flag(4)==1
%     lmaxCoefficient = [1];
%     initAngle = pi/4;
%     aCoefficient = 1;
%     bCoefficient = 1;
% 
%     tic
%     fname = 'KUR';
%     fprintf('===============================KUR===============================\n');
%     NDim = 3;
%     PopSize = 100;
%     numObjec=2;
%     initProducer=[];
%     direcDul = 6;  NumCoeffi = 1;  tempFlag = 1;   c1 = 1; c2 = 1.0;   NumCoeffi = 0;  numShift1 = 1;
%     if NDim > 6
%         flagDirec = 1;      %1则用修改后的，0用原有的坐标转换方程
%     else
%         flagDirec = 0;      %1则用修改后的，0用原有的坐标转换方程
%     end
%     [ fbestvals, bestmembers, archiveNew, fvaluesNew, fvaluesAll, archiveAll ] = GSOMP_2(fname,NDim,maxIterVector(2),flagDirec,numObjec,initProducer,rangersPercent,pursuitAngleCoefficient,turingAngleCoefficient,lmaxCoefficient,initAngle,aCoefficient,bCoefficient,direcDul,c1,c2,NumCoeffi,numShift1);
%     
%     fprintf('\n');
%     t = toc
%     save('fvaluesNewsKUR.mat','fbestvals','bestmembers','archiveNew','fvaluesNew','t');
%     
%     figure(4)
%     size(fvaluesNew)
%     plot( fvaluesNew(:,1), fvaluesNew(:,2), '.k' );
%     grid on
%     xlabel('f1');
%     ylabel('f2');
%     title('KUR--Pareto Front Obtained by FGSOMP');
% end
% =====================f5================================
% if flag(5)==1
%      lmaxCoefficient = [1];
%     initAngle = pi/4;
%     aCoefficient = 1;
%     bCoefficient = 1;
% 
%     tic
%     fname = 'ZDT1';
%     fprintf('===============================ZDT1===============================\n');
%     NDim = 30;
%     PopSize = 100;
%     numObjec=2;
%     initProducer=[];
%     direcDul = 6;  NumCoeffi = 1;  tempFlag = 1;   c1 = 1; c2 = 1.0;   NumCoeffi = 0;  numShift1 = 1;
%     if NDim > 6
%         flagDirec = 1;      %1则用修改后的，0用原有的坐标转换方程
%     else
%         flagDirec = 0;      %1则用修改后的，0用原有的坐标转换方程
%     end
%     [ fbestvals, bestmembers, archiveNew, fvaluesNew, fvaluesAll, archiveAll ] = GSOMP_2(fname,NDim,maxIterVector(2),flagDirec,numObjec,initProducer,rangersPercent,pursuitAngleCoefficient,turingAngleCoefficient,lmaxCoefficient,initAngle,aCoefficient,bCoefficient,direcDul,c1,c2,NumCoeffi,numShift1);
%     
%     fprintf('\n');
%     t = toc
%     save('fvaluesNewsZDT1.mat','fbestvals','bestmembers','archiveNew','fvaluesNew','t');
% 
%     figure(5)
%     size(fvaluesNew)
%     plot( fvaluesNew(:,1), fvaluesNew(:,2), '.k' );
%     grid on
%     xlabel('f1');
%     ylabel('f2');
%     title('ZDT1--Pareto Front Obtained by FGSOMP');    
% end