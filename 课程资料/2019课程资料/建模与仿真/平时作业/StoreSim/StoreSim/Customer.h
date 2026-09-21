#pragma once
#include "Event.h"

using namespace std;

class Customer
{
public:
	//¹Ë¿Í±àºÅ
	int _id;
    CTime _arrivetime;
	CTime _queuetime;
	CTime _servetime;
	CTime _leavetime;
	static EventType _comparetype;
public:
	Customer(int Id);
	Customer(void);
	void SetArriveTime(CTime time);
	void SetQueueTime(CTime time);
	void SetServeTime(CTime time);
	void SetLeaveTime(CTime time);
	static void SetCompareTime(EventType comparetype)
	{
		_comparetype=comparetype;
	};
	bool operator < (const Customer & cust) const
	{
		switch(cust._comparetype)
		{
			case Queue:
				return _queuetime< cust._queuetime;
			case Leave:
				return _leavetime<cust._leavetime;
		}
		
	};
public:
	~Customer(void);
};


