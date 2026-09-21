// StoreSimDlg.h : 头文件
//

#pragma once
#include "Emluator.h"

// CStoreSimDlg 对话框
class CStoreSimDlg : public CDialog
{
// 构造
public:
	CStoreSimDlg(CWnd* pParent = NULL);	// 标准构造函数

// 对话框数据
	enum { IDD = IDD_STORESIM_DIALOG };

	protected:
	virtual void DoDataExchange(CDataExchange* pDX);	// DDX/DDV 支持


// 实现
protected:
	HICON m_hIcon;

	// 生成的消息映射函数
	virtual BOOL OnInitDialog();
	afx_msg void OnSysCommand(UINT nID, LPARAM lParam);
	afx_msg void OnPaint();
	afx_msg HCURSOR OnQueryDragIcon();
	DECLARE_MESSAGE_MAP()
public:
	// 仿真开始时间
	CString str_starttime;
public:
	CString str_endtime;
public:
	CString str_curtime;
public:
	afx_msg void OnTimer(UINT_PTR nIDEvent);
public:
	int _quenum;
public:
	int _linenum;
public:
	CString str_details;
public:
	BOOL _isbusy;
	BOOL _isready;
	Emluator emulator;
	int _skipspeed;
	CTime _curtime;
	CTime _endtime;
public:
	afx_msg void OnBnClickedOk3();
	void RunEvent(Event& e);
public:
	afx_msg void OnBnClickedButton1();
public:
	afx_msg void OnBnClickedButton2();
public:
	afx_msg void OnBnClickedOk5();
public:
	afx_msg void OnBnClickedButton3();
	CString GenStatDetail(list<Customer> li);
public:
	CString _statdetail;
public:
	afx_msg void OnBnClickedButton4();
public:
	BOOL _isEventOnly;
public:
	afx_msg void OnBnClickedButton5();
};
