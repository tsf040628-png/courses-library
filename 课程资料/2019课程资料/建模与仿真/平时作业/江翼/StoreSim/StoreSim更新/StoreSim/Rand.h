#pragma once
#define _USE_MATH_DEFINES

#include <time.h>
#include <cmath>



class CRand
{
private:
	double _expect;
	double _squarediff;
	double _range;
	double MAX;
	double GetDoubleRand()
	{
		return (double)rand()/RAND_MAX;
	}
	
	double Func_Normol(double x)
	{
		double y=x-_expect;
		y=y*y;
		double dx=_squarediff*_squarediff;
		return pow(M_E,0-y/(2*dx))/((sqrt(2*M_PI)*_squarediff));
	}


public:
	CRand(void){}
	CRand(double ex,double ds,double range)
	{
		_expect=ex;
		_squarediff=ds;
		_range=range;
		MAX=Func_Normol(0.0);
	}

	double GetNormolSchoolNum()
	{
		while (1)
		{
			double r1=GetDoubleRand();
			double r2=GetDoubleRand();
			double x=r1*_range;
			if ((MAX*r2<=Func_Normol(x)))
			{
				return x;
			}
		}
	}

	CTimeSpan GetNormolTimeSpan()
	{
		int sec=(int)GetNormolSchoolNum();
		return CTimeSpan(sec);
	}
public:
	~CRand(void){}
};
