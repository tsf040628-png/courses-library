#pragma once
#include <list>
#include "Customer.h"
#include "Event.h"
#include "Rand.h"
#include <algorithm>

using namespace std;

struct  StaVal
{
	double arriveE;
	double arriveD;
	double queueE;
	double queueD;
	double serveE;
	double serveD;
	double simrange;
	CTime start;
	CTime end;
};

class Emluator
{
public:
	list<Event> _eventlist;
	list<Customer> queuelist;
	list<Customer> servelist;
	bool isBusy;
	CRand arriveGen;
	CRand queueGen;
	CRand serveGen;
	CTime starttime;
	CTime endtime;
	int queuenum;
	int linenum;
	CTime _curArriveTime;
	CTime _curQueueTime;
	CTime _curLeaveTime;
	Emluator(StaVal val);
	Emluator(void);
	void LoadFromStaVal(StaVal& val);
	void Run();
public:
	~Emluator(void);
};
