#include "StdAfx.h"
#include "Emluator.h"

Emluator::Emluator(void)
{
}

Emluator::~Emluator(void)
{
}

Emluator::Emluator(StaVal val):arriveGen(val.arriveE,val.arriveD,val.simrange),
queueGen(val.queueE,val.queueD,val.simrange),
serveGen(val.serveE,val.serveD,val.simrange),
starttime(val.start),endtime(val.end),queuenum(0),linenum(0),isBusy(false)
{
	Run();
}

void Emluator::LoadFromStaVal(StaVal& val)
{
	arriveGen=CRand(val.arriveE,val.arriveD,val.simrange);
	queueGen=CRand(val.queueE,val.queueD,val.simrange);
	serveGen=CRand(val.serveE,val.serveD,val.simrange);
	starttime=val.start;
	endtime=val.end;
	Run();
}


void Emluator::Run()
{
	srand( (unsigned)time( NULL ) );
	int i=0;
	_curArriveTime=starttime;
	_curQueueTime=starttime;
	_curLeaveTime=starttime;
	queuelist.clear();
	_eventlist.clear();
	while (_curArriveTime<=endtime)
	{
		Customer cust(i);
		CTimeSpan span=arriveGen.GetNormolTimeSpan();
		CTime avtime=_curArriveTime+span;
		cust.SetArriveTime(avtime);
		span=queueGen.GetNormolTimeSpan();
		cust.SetQueueTime(avtime+span);
		queuelist.push_back(cust);
		_curArriveTime=avtime;
		if (avtime>=endtime)
		{
			break;
		}

		_eventlist.push_back(Event(i,Arrive,avtime));
		if (avtime+span>=endtime)
		{
			break;
		}
		_eventlist.push_back(Event(i,Queue,avtime+span));
		i++;
	}
	Customer::SetCompareTime(Queue);
	queuelist.sort() ;
	
	list<Customer>::iterator it;
	it=queuelist.begin();
	while (_curQueueTime<=endtime)
	{
		/*if (queuelist.empty())
		{
			break;
		}
		Customer& _curServCust=queuelist.front();*/
		if (it==queuelist.end())
		{
			break;
		}
		
		
		_curQueueTime=(*it)._queuetime;
		CTimeSpan span=serveGen.GetNormolTimeSpan();
		
		if (_curQueueTime>_curLeaveTime)
		{
			if (_curQueueTime>=endtime)
			{
				break;
			}

			_curLeaveTime=_curQueueTime+span;
			_eventlist.push_back(Event((*it)._id,Serve,_curQueueTime));
			it->SetServeTime(_curQueueTime);
			if (_curLeaveTime>=endtime)
			{
				break;
			}
			_eventlist.push_back(Event((*it)._id,Leave,_curLeaveTime));
			it->SetLeaveTime(_curLeaveTime);
		}
		else
		{
			if (_curLeaveTime>=endtime)
			{
				break;
			}
			_eventlist.push_back(Event((*it)._id,Serve,_curLeaveTime));
			it->SetServeTime(_curLeaveTime);
			if ((_curLeaveTime+span)>=endtime)
			{
				break;
			}
			_eventlist.push_back(Event((*it)._id,Leave,_curLeaveTime+span));
			_curLeaveTime=_curLeaveTime+span;
			it->SetLeaveTime(_curLeaveTime);
		}
		
		//queuelist.pop_front();
		it++;
	
	}

	_eventlist.sort();


}
