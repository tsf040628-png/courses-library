
// M201972585-田嘉晨-cpp2019作业1.h : PROJECT_NAME 应用程序的主头文件
//

#pragma once

#ifndef __AFXWIN_H__
	#error "在包含此文件之前包含“stdafx.h”以生成 PCH 文件"
#endif

#include "resource.h"		// 主符号


// CM201972585田嘉晨cpp2019作业1App:
// 有关此类的实现，请参阅 M201972585-田嘉晨-cpp2019作业1.cpp
//

class CM201972585田嘉晨cpp2019作业1App : public CWinApp
{
public:
	CM201972585田嘉晨cpp2019作业1App();

// 重写
public:
	virtual BOOL InitInstance();

// 实现

	DECLARE_MESSAGE_MAP()
};

extern CM201972585田嘉晨cpp2019作业1App theApp;