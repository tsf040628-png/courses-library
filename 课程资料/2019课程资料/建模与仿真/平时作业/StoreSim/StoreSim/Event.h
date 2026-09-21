#pragma once

enum EventType
{
	Arrive,Queue,Serve,Leave
};

class Event
{
public:
	int _customerid;
	EventType _type;
	CTime _happentime;
public:
	Event(int cid,EventType type,CTime time):_customerid(cid),_type(type),_happentime(time)
	{

	}
	
	Event(const Event& e):_customerid(e._customerid),_type(e._type),_happentime(e._happentime)
	{

	}

	bool operator<(const Event& e)const
	{
		return _happentime<e._happentime;
	}
	Event(void){};
public:
	~Event(void){};
};
