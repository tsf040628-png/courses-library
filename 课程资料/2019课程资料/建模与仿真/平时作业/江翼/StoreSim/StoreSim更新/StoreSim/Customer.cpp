#include "StdAfx.h"
#include "Customer.h"

Customer::Customer(void)
{
}

Customer::~Customer(void)
{
}

Customer::Customer(int Id):_id(Id)
{

}

void Customer::SetArriveTime(CTime time)
{
	_arrivetime=time;
}

void Customer::SetQueueTime(CTime time)
{
	_queuetime=time;
}

void Customer::SetServeTime(CTime time)
{
	_servetime=time;
}

void Customer::SetLeaveTime(CTime time)
{
	_leavetime=time;
}
EventType Customer::_comparetype=Queue;
