// StoreSimDlg.cpp : 实现文件
//

#include "stdafx.h"
#include "StoreSim.h"
#include "StoreSimDlg.h"
#include "cmath"
#ifdef _DEBUG
#define new DEBUG_NEW
#endif


// 用于应用程序“关于”菜单项的 CAboutDlg 对话框

class CAboutDlg : public CDialog
{
public:
	CAboutDlg();

// 对话框数据
	enum { IDD = IDD_ABOUTBOX };

	protected:
	virtual void DoDataExchange(CDataExchange* pDX);    // DDX/DDV 支持

// 实现
protected:
	DECLARE_MESSAGE_MAP()
};

CAboutDlg::CAboutDlg() : CDialog(CAboutDlg::IDD)
{
}

void CAboutDlg::DoDataExchange(CDataExchange* pDX)
{
	CDialog::DoDataExchange(pDX);
}

BEGIN_MESSAGE_MAP(CAboutDlg, CDialog)
END_MESSAGE_MAP()


// CStoreSimDlg 对话框




CStoreSimDlg::CStoreSimDlg(CWnd* pParent /*=NULL*/)
	: CDialog(CStoreSimDlg::IDD, pParent)
	, str_starttime(_T(""))
	, str_endtime(_T(""))
	, str_curtime(_T(""))
	, _quenum(0)
	, _linenum(0)
	, str_details(_T(""))
	, _isbusy(FALSE)
	//, _statdetail(_T(""))
	, _isEventOnly(TRUE)
{
	m_hIcon = AfxGetApp()->LoadIcon(IDR_MAINFRAME);
}

void CStoreSimDlg::DoDataExchange(CDataExchange* pDX)
{
	CDialog::DoDataExchange(pDX);
	DDX_Text(pDX, IDC_EDIT5, str_starttime);
	DDX_Text(pDX, IDC_EDIT6, str_endtime);
	DDX_Text(pDX, IDC_EDIT7, str_curtime);
	DDX_Text(pDX, IDC_EDIT1, _quenum);
	DDX_Text(pDX, IDC_EDIT2, _linenum);
	DDX_Text(pDX, IDC_EDIT3, str_details);
	DDX_Check(pDX, IDC_CHECK1, _isbusy);
	//DDX_Text(pDX, IDC_EDIT4, _statdetail);
	DDX_Check(pDX, IDC_CHECK2, _isEventOnly);
}

BEGIN_MESSAGE_MAP(CStoreSimDlg, CDialog)
	ON_WM_SYSCOMMAND()
	ON_WM_PAINT()
	ON_WM_QUERYDRAGICON()
	//}}AFX_MSG_MAP
	ON_WM_TIMER()
	ON_BN_CLICKED(IDOK3, &CStoreSimDlg::OnBnClickedOk3)
	ON_BN_CLICKED(IDC_BUTTON1, &CStoreSimDlg::OnBnClickedButton1)
	ON_BN_CLICKED(IDC_BUTTON2, &CStoreSimDlg::OnBnClickedButton2)
	ON_BN_CLICKED(IDOK5, &CStoreSimDlg::OnBnClickedOk5)
	ON_BN_CLICKED(IDC_BUTTON3, &CStoreSimDlg::OnBnClickedButton3)
	ON_BN_CLICKED(IDC_BUTTON4, &CStoreSimDlg::OnBnClickedButton4)
	ON_BN_CLICKED(IDC_BUTTON5, &CStoreSimDlg::OnBnClickedButton5)
END_MESSAGE_MAP()


// CStoreSimDlg 消息处理程序

BOOL CStoreSimDlg::OnInitDialog()
{
	CDialog::OnInitDialog();

	// 将“关于...”菜单项添加到系统菜单中。

	// IDM_ABOUTBOX 必须在系统命令范围内。
	ASSERT((IDM_ABOUTBOX & 0xFFF0) == IDM_ABOUTBOX);
	ASSERT(IDM_ABOUTBOX < 0xF000);

	CMenu* pSysMenu = GetSystemMenu(FALSE);
	if (pSysMenu != NULL)
	{
		CString strAboutMenu;
		strAboutMenu.LoadString(IDS_ABOUTBOX);
		if (!strAboutMenu.IsEmpty())
		{
			pSysMenu->AppendMenu(MF_SEPARATOR);
			pSysMenu->AppendMenu(MF_STRING, IDM_ABOUTBOX, strAboutMenu);
		}
	}

	// 设置此对话框的图标。当应用程序主窗口不是对话框时，框架将自动
	//  执行此操作
	SetIcon(m_hIcon, TRUE);			// 设置大图标
	SetIcon(m_hIcon, FALSE);		// 设置小图标

	// TODO: 在此添加额外的初始化代码
	GetDlgItem(IDC_EDIT5)->SetWindowText(_T("14:00"));
	GetDlgItem(IDC_EDIT6)->SetWindowText(_T("16:00"));
	GetDlgItem(IDC_EDIT7)->SetWindowText(_T("14:00"));
	SetTimer(SIM_EVENT, 1000, 0);
	_isready=false;
	_skipspeed=1;
	return TRUE;  // 除非将焦点设置到控件，否则返回 TRUE
}

void CStoreSimDlg::OnSysCommand(UINT nID, LPARAM lParam)
{
	if ((nID & 0xFFF0) == IDM_ABOUTBOX)
	{
		CAboutDlg dlgAbout;
		dlgAbout.DoModal();
	}
	else
	{
		CDialog::OnSysCommand(nID, lParam);
	}
}

// 如果向对话框添加最小化按钮，则需要下面的代码
//  来绘制该图标。对于使用文档/视图模型的 MFC 应用程序，
//  这将由框架自动完成。

void CStoreSimDlg::OnPaint()
{
	if (IsIconic())
	{
		CPaintDC dc(this); // 用于绘制的设备上下文

		SendMessage(WM_ICONERASEBKGND, reinterpret_cast<WPARAM>(dc.GetSafeHdc()), 0);

		// 使图标在工作矩形中居中
		int cxIcon = GetSystemMetrics(SM_CXICON);
		int cyIcon = GetSystemMetrics(SM_CYICON);
		CRect rect;
		GetClientRect(&rect);
		int x = (rect.Width() - cxIcon + 1) / 2;
		int y = (rect.Height() - cyIcon + 1) / 2;

		// 绘制图标
		dc.DrawIcon(x, y, m_hIcon);
	}
	else
	{
		CDialog::OnPaint();
	}
}

//当用户拖动最小化窗口时系统调用此函数取得光标显示。
//
HCURSOR CStoreSimDlg::OnQueryDragIcon()
{
	return static_cast<HCURSOR>(m_hIcon);
}


void CStoreSimDlg::OnTimer(UINT_PTR nIDEvent)
{
	// TODO: 在此添加消息处理程序代码和/或调用默认值
	
	if (nIDEvent==SIM_EVENT&&_isready)
	{
		if (_curtime>=_endtime)
		{
			_isready=false;
		}
		if (_isEventOnly)
		{
			if (emulator._eventlist.empty())
			{
				return;
			}
			Event e=emulator._eventlist.front();
			RunEvent(e);
			emulator._eventlist.pop_front();
			if (_linenum>0)
			{
				_isbusy=TRUE;
			}
			else
			{
				_isbusy=false;
			}
			_curtime=e._happentime;
			str_curtime.Format("%0d:%0d",_curtime.GetHour(),_curtime.GetMinute());
			UpdateData(false);
			::SendMessage(GetDlgItem(IDC_EDIT3)->GetSafeHwnd(),EM_LINESCROLL,0,::SendMessage(GetDlgItem(IDC_EDIT3)->GetSafeHwnd(),EM_GETLINECOUNT,0,0));
			CDialog::OnTimer(nIDEvent);
			return;
		}
		_curtime+=CTimeSpan(0,0,_skipspeed,0);
		str_curtime.Format("%0d:%0d",_curtime.GetHour(),_curtime.GetMinute());
		if (emulator._eventlist.empty())
		{
			//_isready=false;
			return;
		}
		Event e=emulator._eventlist.front();
		if (_curtime>=e._happentime)
		{
			do 
			{
				RunEvent(e);
				emulator._eventlist.pop_front();
				if (emulator._eventlist.empty())
				{
					//_isready=false;
					break;
				}
				e=emulator._eventlist.front();
				if (_linenum>0)
				{
					_isbusy=TRUE;
				}
				else
				{
					_isbusy=false;
				}
			} while(_curtime>=e._happentime);
			
		}
		
		UpdateData(false);
		::SendMessage(GetDlgItem(IDC_EDIT3)->GetSafeHwnd(),EM_LINESCROLL,0,::SendMessage(GetDlgItem(IDC_EDIT3)->GetSafeHwnd(),EM_GETLINECOUNT,0,0));
		CDialog::OnTimer(nIDEvent);
	}
	
}

void CStoreSimDlg::OnBnClickedOk3()
{
	
}

void CStoreSimDlg::RunEvent(Event& e)
{
	CString str;
	switch(e._type)
	{
	case Arrive:
		_quenum++;
		str.Format("顾客%d来到购物区--------",e._customerid);
		str=str+e._happentime.Format("%H:%M:%S \r\n");
		str_details.Append(str);
		break;
	case Queue:
		_quenum--;
		_linenum++;
		str.Format("顾客%d来到排队区--------",e._customerid);
		str=str+e._happentime.Format("%H:%M:%S \r\n");
		str_details.Append(str);
		break;
	case Serve:
		_linenum--;
		str.Format("顾客%d来到服务区--------",e._customerid);
		str=str+e._happentime.Format("%H:%M:%S \r\n");
		str_details.Append(str);
		break;
	case Leave:
		str.Format("顾客%d离开杂货店--------",e._customerid);
		str=str+e._happentime.Format("%H:%M:%S \r\n");
		str_details.Append(str);
		break;
	}
	
}
void CStoreSimDlg::OnBnClickedButton1()
{
	// TODO: 在此添加控件通知处理程序代码
	_skipspeed=5;
	((CButton*)GetDlgItem(IDC_BUTTON1))->SetState(TRUE);
	((CButton*)GetDlgItem(IDC_BUTTON2))->SetState(FALSE);
	((CButton*)GetDlgItem(IDC_BUTTON3))->SetState(FALSE);
}

void CStoreSimDlg::OnBnClickedButton2()
{
	// TODO: 在此添加控件通知处理程序代码
	_skipspeed=10;
	((CButton*)GetDlgItem(IDC_BUTTON1))->SetState(FALSE);
	((CButton*)GetDlgItem(IDC_BUTTON2))->SetState(TRUE);
	((CButton*)GetDlgItem(IDC_BUTTON3))->SetState(FALSE);
}

void CStoreSimDlg::OnBnClickedOk5()
{
	UpdateData();
	_linenum=0;
	_quenum=0;
	str_details.Empty();
	StaVal val;
	val.arriveD=180.0;
	val.arriveE=240.0;
	val.queueD=540.0;
	val.queueE=900.0;
	val.serveD=60.0;
	val.serveE=60.0;
	int hour;
	int min;
	int curpos=0;
	try
	{
		hour=atoi(str_starttime.Tokenize(":",curpos));
		min=atoi(str_starttime.Tokenize(":",curpos));
		val.start=CTime(2008,12,25,hour,min,0);
		curpos=0;
		hour=atoi(str_endtime.Tokenize(":",curpos));
		min=atoi(str_endtime.Tokenize(":",curpos));
		val.end=CTime(2008,12,25,hour,min,0);
		str_curtime=str_starttime;
		CTimeSpan span=val.end-val.start;
		val.simrange=span.GetHours()*3600+span.GetMinutes()*60+span.GetSeconds();

	}
	catch (CException* e)
	{
		MessageBox("输入格式错误");
	}
	emulator.LoadFromStaVal(val);
	UpdateData(false);
	_isready=true;
	_curtime=val.start;
	_endtime=val.end;
	_statdetail=GenStatDetail(emulator.queuelist);
}

void CStoreSimDlg::OnBnClickedButton3()
{
	 _skipspeed=1;
	 ((CButton*)GetDlgItem(IDC_BUTTON1))->SetState(FALSE);
	 ((CButton*)GetDlgItem(IDC_BUTTON2))->SetState(FALSE);
	 ((CButton*)GetDlgItem(IDC_BUTTON3))->SetState(TRUE);
}

CString CStoreSimDlg::GenStatDetail(list<Customer> li)
{
	list<Customer>::iterator it;
	Customer::SetCompareTime(Leave);
	li.sort();
	CString detail;
	CTimeSpan totalstaytime(0);
	CTimeSpan totalservetime(0);
	int count=0;
	CString str;
	for (it=li.begin();it!=li.end();it++)
	{
		CTimeSpan staytime=it->_leavetime-it->_arrivetime;
		CTimeSpan servetime=it->_leavetime-it->_servetime;
		int staymin=staytime.GetMinutes();
		int staysecond=staytime.GetSeconds();
		int servemin=servetime.GetMinutes();
		int sersecond=servetime.GetSeconds();
		if (staymin<0||servemin<0)
		{
			str.Format("顾客%d在仿真时间内未完成服务",it->_id);
		}
		else
		{
			totalstaytime+=staytime;
			totalservetime+=servetime;
			count++;
			str.Format("顾客%d逗留时间%d分钟%d秒，服务时间%d分钟%d秒",it->_id,staymin,staysecond,servemin,sersecond);
		}
		detail.Append(str+"\r\n");
	}
	totalstaytime=CTimeSpan(totalstaytime.GetTotalSeconds()/count);
	totalservetime=CTimeSpan(totalservetime.GetTotalSeconds()/count);
	str.Format("平均逗留时间%d分钟%d秒，平均服务时间%d分钟%d秒\r\n",totalstaytime.GetMinutes(),totalstaytime.GetSeconds(),totalservetime.GetMinutes(),totalservetime.GetSeconds());
	detail.Append(str);
	
	
	//str.Format("平均逗留时间方差%d分钟%d秒，平均服务时间方差%d分钟%d秒\r\n",staytimeds.GetMinutes(),staytimeds.GetSeconds(),servetimeds.GetMinutes(),servetimeds.GetSeconds());
	return detail;
} 


void CStoreSimDlg::OnBnClickedButton4()
{
	// TODO: 在此添加控件通知处理程序代码
	GetDlgItem(IDC_EDIT4)->SetWindowText("");
	GetDlgItem(IDC_EDIT4)->SetWindowText(_statdetail);
}

void CStoreSimDlg::OnBnClickedButton5()
{
	AfxMessageBox("1 最小推进时间分钟，未实现秒\r\n2 未提供暂停仿真和恢复仿真功能\r\n3 默认为按事件点仿真，只按事件发生时间推进，取消即可\r\n");
}
