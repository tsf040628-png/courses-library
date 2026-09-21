function [ archiveNew, fvaluesNew, fbests, indexs ] = getArchiveProducer( ...
    fvalues, population, fvaluesOld, archiveOld,numObjec )
%GETARCHIVE_PRODUCER Summary of this function goes here
%从SampleValue中获得最佳个体-->producer
%   Input:
%       fvalues   	-	n*objectNum;   列数为目标个数,n is a certain number
%       population	-   NDim*?1;       与fvalues相对应的个体
%   Output:
%       archiveNew  -   NDim*n          非占优解集，n is a certain number
%       fvaluesNew  -   n*objectNum     n is a certain number

global fname

if isempty(archiveOld)
    exexutefunction=strcat(fname,'(population)');
    [fvaluesOld1, fvaluesOld2, fvaluesOld3]=eval(exexutefunction);
    fvaluesOld = [fvaluesOld1; fvaluesOld2; fvaluesOld3];
    fvaluesOld = fvaluesOld';
end
%GET PRODUCERS
fvalMulti = fvalues';
for i = 1:numObjec
    [fbests(1, i), indexs(1, i)] = min(fvalMulti(i, :));
end

if size(archiveOld,2)<1     %第一次
    front = paretofront(fvalues);   %列向量
else    %非第一次，将原有的pareto解包含进来，以免遗漏pareto解
    fvalues = [fvaluesOld;fvalues];
    population = [archiveOld population];
    front = paretofront(fvalues);    %列向量
end

archiveNew = population(:, front==1);
fvaluesNew = fvalues(front==1,:);