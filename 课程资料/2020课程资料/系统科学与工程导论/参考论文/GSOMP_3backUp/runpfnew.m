function [MVAbase, bus, gen, branch, success, et] = runpf(casename, mpopt, fname)
%RUNPF  Runs a power flow.
%
%   [baseMVA, bus, gen, branch, success, et] = runpf(casename, mpopt, fname)
%
%   Runs a full Newton's method power flow where casename is the name of
%   the m-file (without the .m extension) containing the power flow data,
%   and mpopt is a MATPOWER options vector (see 'help mpoption' for details).
%   Uses default options if 2nd parameter is not given, and 'case' if 1st
%   parameter is not given. The results may optionally be printed to a file
%   (appended if the file exists) whose name is given in fname (in addition
%   to printing to STDOUT). Optionally returns the final values of baseMVA,
%   bus, gen, branch, success, and et.

%   MATPOWER Version 2.0
%   by Ray Zimmerman, PSERC Cornell    12/24/97
%   Copyright (c) 1996, 1997 by Power System Engineering Research Center (PSERC)
%   See http://www.pserc.cornell.edu/ for more info.
tic;
%% define named indices into bus, gen, branch matrices
[PQ, PV, REF, NONE, BUS_I, BUS_TYPE, PD, QD, GS, BS, BUS_AREA, VM, ...
	VA, BASE_KV, ZONE, VMAX, VMIN, LAM_P, LAM_Q, MU_VMAX, MU_VMIN] = idx_bus;
[GEN_BUS, PG, QG, QMAX, QMIN, VG, MBASE, ...
	GEN_STATUS, PMAX, PMIN, MU_PMAX, MU_PMIN, MU_QMAX, MU_QMIN] = idx_gen;
[F_BUS, T_BUS, BR_R, BR_X, BR_B, RATE_A, RATE_B, ...
	RATE_C, TAP, SHIFT, BR_STATUS, PF, QF, PT, QT, MU_SF, MU_ST] = idx_brch;

%% default arguments
if nargin < 3
	fname = '';					%% don't print results to a file
	if nargin < 2
		mpopt = mpoption;		%% use default options
		if nargin < 1
			casename = 'case';	%% default data file is 'case.m'
		end
	end
end

%% options
alg = mpopt(1);

%% read data & convert to internal bus numbering
[baseMVA, bus, gen, branch, area, gencost] = feval(casename);
[i2e, bus, gen, branch] = ext2int(bus, gen, branch);

%% get bus index lists of each type of bus
[ref, pv, pq] = bustypes(bus, gen);

%% build admittance matrices
[Ybus, Yf, Yt] = makeYbus(baseMVA, bus, branch);

%% compute complex bus power injections (generation - load)
Sbus = makeSbus(baseMVA, bus, gen);

%% generator info
on = find(gen(:, GEN_STATUS));				%% which generators are on?

%% initialize V and Pg from data from case file
% V0	= ones(size(bus, 1), 1);		%% flat start
V0	= bus(:, VM) .* exp(sqrt(-1) * pi/180 * bus(:, VA));
V0(gen(on, GEN_BUS)) = gen(on, VG) ./ abs(V0(gen(on, GEN_BUS))).* V0(gen(on, GEN_BUS));

%% run the power flow
t0 = clock;
if alg == 1
	[V, success, iterations] = newtonpf(Ybus, Sbus, V0, ref, pv, pq, mpopt);
elseif alg == 2 | alg == 3
	[Bp, Bpp] = makeB(baseMVA, bus, branch, alg);
	[V, success, iterations] = fdpf(Ybus, Sbus, V0, Bp, Bpp, ref, pv, pq, mpopt);
else
	error('Only Newton''s method and fast-decoupled power flow algorithms currently implemented.');
end

%% compute flows etc.
[bus, gen, branch] = pfsoln(baseMVA, bus, gen, branch, Ybus, Yf, Yt, V, ref, pv, pq);
et = etime(clock, t0);

%% convert back to original bus numbering & print results
[bus, gen, branch] = int2ext(i2e, bus, gen, branch);
if fname
	[fd, msg] = fopen(fname, 'at');
	if fd == -1
		error(msg);
	else
		printpf(baseMVA, bus, gen, branch, [], success, et, fd, mpopt);
		fclose(fd);
	end
end
printpf(baseMVA, bus, gen, branch, [], success, et, 1, mpopt);

%[Ybus, Yf, Yt] = makeYbus(baseMVA, bus, branch);
nb = size(bus, 1); %% number of buses
ng =size(gen, 1);  %% number of generators

V = bus(:, VM) .* exp(sqrt(-1) * pi/180 * bus(:, VA));
Si=zeros(nb,1);  
Yjj=zeros(nb,1);
Sicorr=zeros(nb,1);
Zbus=Ybus^-1;



% find out loadbus indices
a=0;
for i = 1:nb
    if bus(i, BUS_TYPE)==1
        a=a+1;
	    LoadIndic(a,1)=i;
        %Ynewbus(a,a)=Ybus(i,i);        
    end
end


% construct YLL submatrix
YLLbus=zeros(a,a);
for i=1:a
    for j=1:a
        YLLbus(i,j)=Ybus(LoadIndic(i,1), LoadIndic(j,1));
    end
end


% find out generator indices

b=0;
for i = 1:nb
    if bus(i, BUS_TYPE)==2 | bus(i, BUS_TYPE)==3
        b=b+1;
        genbusnum(b,1)=i;        
    end
end

 % construct YLG submatrix
YLGbus=zeros(a,ng);
for i=1:a
    for j=1:b
        YLGbus(i,j)=Ybus(LoadIndic(i,1),genbusnum(j,1));
    end
end

% construct submatrix F of hybird matrix H
Fbus=-YLLbus^-1*YLGbus;

% calculation of L-index
FtimesV=zeros(a,1);
for j=1:a   % j is the load bus
    for i=1:ng  % i is the generator bus
        FtimesV(j,1)=FtimesV(j,1)+Fbus(j,i)*V(genbusnum(i,1),1);
    end
    if bus(LoadIndic(j,1),PD)~=0 & bus(LoadIndic(j,1),PQ)~=0 
        Lindex(j,1)=abs(1-FtimesV(j,1)/V(LoadIndic(j,1),1)); 
    end

end

Lindex
Lmax=max(Lindex)

LoadBusV=bus(find(bus(:,BUS_TYPE)==1),VM);
Vmin=bus(find(bus(:,BUS_TYPE)==1),VMIN);
Vmax=bus(find(bus(:,BUS_TYPE)==1),VMAX);
Qmax=gen(:,QMAX);
Qmin=gen(:,QMIN);
%Qg=gen(:,QG)

SumVoltageDeviations=sum(abs(LoadBusV-1))
Vlim=(abs(LoadBusV)>Vmax).*(abs(LoadBusV)-Vmax).^2 + (abs(LoadBusV)<Vmin).*(abs(LoadBusV)-Vmin).^2
%abs(LoadBusV);
Qglim=(gen(:,QG)>Qmax).*(gen(:,QG)-Qmax).^2 + (gen(:,QG)<Qmin).*(gen(:,QG)-Qmin).^2

%totalcost = totcost(gencost, gen(:,PG))
TotalFuel = sum(totcost(gencost, gen(:,PG)))
        

        
        

%% this is just to prevent it from printing baseMVA
%% when called with no output arguments
if nargout, MVAbase = baseMVA; end

return;
