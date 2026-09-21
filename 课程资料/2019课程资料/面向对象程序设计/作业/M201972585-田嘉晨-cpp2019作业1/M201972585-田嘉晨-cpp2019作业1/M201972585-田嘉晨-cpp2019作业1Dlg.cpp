
// M201972585-田嘉晨-cpp2019作业1Dlg.cpp : 实现文件
//

#include "stdafx.h"
#include "M201972585-田嘉晨-cpp2019作业1.h"
#include "M201972585-田嘉晨-cpp2019作业1Dlg.h"
#include "afxdialogex.h"
#include "opencv2/opencv.hpp"
#include "opencv2/highgui/highgui.hpp"
#include "opencv2/imgproc/imgproc.hpp"
using namespace cv;
#ifdef _DEBUG
#define new DEBUG_NEW
#endif


// 用于应用程序“关于”菜单项的 CAboutDlg 对话框

class CAboutDlg : public CDialogEx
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

CAboutDlg::CAboutDlg() : CDialogEx(CAboutDlg::IDD)
{
}

void CAboutDlg::DoDataExchange(CDataExchange* pDX)
{
	CDialogEx::DoDataExchange(pDX);
}

BEGIN_MESSAGE_MAP(CAboutDlg, CDialogEx)
END_MESSAGE_MAP()


// CM201972585田嘉晨cpp2019作业1Dlg 对话框




CM201972585田嘉晨cpp2019作业1Dlg::CM201972585田嘉晨cpp2019作业1Dlg(CWnd* pParent /*=NULL*/)
	: CDialogEx(CM201972585田嘉晨cpp2019作业1Dlg::IDD, pParent)
{
	m_hIcon = AfxGetApp()->LoadIcon(IDR_MAINFRAME);
}

void CM201972585田嘉晨cpp2019作业1Dlg::DoDataExchange(CDataExchange* pDX)
{
	CDialogEx::DoDataExchange(pDX);
}

BEGIN_MESSAGE_MAP(CM201972585田嘉晨cpp2019作业1Dlg, CDialogEx)
	ON_WM_SYSCOMMAND()
	ON_WM_PAINT()
	ON_WM_QUERYDRAGICON()
	ON_STN_CLICKED(IDC_STATIC1, &CM201972585田嘉晨cpp2019作业1Dlg::OnStnClickedStatic1)
	ON_STN_CLICKED(IDC_STATIC2, &CM201972585田嘉晨cpp2019作业1Dlg::OnStnClickedStatic2)
	ON_BN_CLICKED(IDC_BUTTON1, &CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedButton1)
	ON_BN_CLICKED(IDC_BUTTON3, &CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedButton3)
	ON_BN_CLICKED(IDC_BUTTON2, &CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedButton2)
	ON_BN_CLICKED(IDOK, &CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedOk)
END_MESSAGE_MAP()


// CM201972585田嘉晨cpp2019作业1Dlg 消息处理程序
Mat Src_Img=imread("1.png");
int i;
const char *name1="处理前";
const char *name2="处理后";
BOOL CM201972585田嘉晨cpp2019作业1Dlg::OnInitDialog()
{
	CRect rect1;
    GetDlgItem(IDC_STATIC1)->GetClientRect(rect1); 
    namedWindow(name1,CV_WINDOW_NORMAL);
    resizeWindow(name1,rect1.Width(),rect1.Height());
    HWND hWnd1 = (HWND) cvGetWindowHandle(name1);
    HWND hParent1 = ::GetParent(hWnd1);
    ::SetParent(hWnd1, GetDlgItem(IDC_STATIC1)->m_hWnd);
    ::ShowWindow(hParent1, SW_HIDE);
	CDialogEx::OnInitDialog();
	CRect rect2;
    GetDlgItem(IDC_STATIC2)->GetClientRect(rect2); 
    namedWindow(name2,CV_WINDOW_NORMAL);
    resizeWindow(name2,rect2.Width(),rect2.Height());
    HWND hWnd2 = (HWND) cvGetWindowHandle(name2);
    HWND hParent2 = ::GetParent(hWnd2);
    ::SetParent(hWnd2, GetDlgItem(IDC_STATIC2)->m_hWnd);
    ::ShowWindow(hParent2, SW_HIDE);
	CDialogEx::OnInitDialog();

	// 将“关于...”菜单项添加到系统菜单中。

	// IDM_ABOUTBOX 必须在系统命令范围内。
	ASSERT((IDM_ABOUTBOX & 0xFFF0) == IDM_ABOUTBOX);
	ASSERT(IDM_ABOUTBOX < 0xF000);

	CMenu* pSysMenu = GetSystemMenu(FALSE);
	if (pSysMenu != NULL)
	{
		BOOL bNameValid;
		CString strAboutMenu;
		bNameValid = strAboutMenu.LoadString(IDS_ABOUTBOX);
		ASSERT(bNameValid);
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

	return TRUE;  // 除非将焦点设置到控件，否则返回 TRUE
}

void CM201972585田嘉晨cpp2019作业1Dlg::OnSysCommand(UINT nID, LPARAM lParam)
{
	if ((nID & 0xFFF0) == IDM_ABOUTBOX)
	{
		CAboutDlg dlgAbout;
		dlgAbout.DoModal();
	}
	else
	{
		CDialogEx::OnSysCommand(nID, lParam);
	}
}

// 如果向对话框添加最小化按钮，则需要下面的代码
//  来绘制该图标。对于使用文档/视图模型的 MFC 应用程序，
//  这将由框架自动完成。

void CM201972585田嘉晨cpp2019作业1Dlg::OnPaint()
{
	if (IsIconic())
	{
		CPaintDC dc(this); // 用于绘制的设备上下文

		SendMessage(WM_ICONERASEBKGND, reinterpret_cast<WPARAM>(dc.GetSafeHdc()), 0);

		// 使图标在工作区矩形中居中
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
		CDialogEx::OnPaint();
	}
}

//当用户拖动最小化窗口时系统调用此函数取得光标
//显示。
HCURSOR CM201972585田嘉晨cpp2019作业1Dlg::OnQueryDragIcon()
{
	return static_cast<HCURSOR>(m_hIcon);
}



void CM201972585田嘉晨cpp2019作业1Dlg::OnStnClickedStatic1()
{
	// TODO: 在此添加控件通知处理程序代码
}


void CM201972585田嘉晨cpp2019作业1Dlg::OnStnClickedStatic2()
{
	// TODO: 在此添加控件通知处理程序代码
}


void CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedButton1()
{
	// TODO: 在此添加控件通知处理程序代码
	i=1;
	imshow(name1,Src_Img);
}


void CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedButton3()
{
	// TODO: 在此添加控件通知处理程序代码
	i=1;
	Mat Gray_Img, Gauss_Img, Canny_Img;
    cvtColor(Src_Img, Gray_Img, CV_BGR2GRAY);//颜色空间转换，把RGB图像转化成GRAY图像
    GaussianBlur(Gray_Img, Gauss_Img, Size(3, 3), 0, 0);//使用滤波预处理图片，该程序使用的是高斯滤波
    Canny(Gauss_Img, Canny_Img, 30, 100);//使用Canny算子进行边缘检测
	imshow(name2,Canny_Img);
}


void CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedButton2()
{
	// TODO: 在此添加控件通知处理程序代码
	i=0;
    VideoCapture cap;//生成VideoCapture
    cap.open(0);//打开摄像头

    //判断摄像头是否完成打开
    if (!cap.isOpened())
    return;

    //单纯用一个变量会报错，需要用两个变量，即输入和输入不能同时命名使用
    Mat Video_Frame, Gray_Img, Gauss_Img, Canny_Img;
while (1)
{
	cap >> Video_Frame;//相当于cap.read(frame);
	cvtColor(Video_Frame, Gray_Img, CV_BGR2GRAY);//BGR空间转成灰度空间
	GaussianBlur(Gray_Img, Gauss_Img, Size(3, 3), 0, 0);
	Canny(Gauss_Img, Canny_Img, 30, 100);//Canny算子边缘检测
	imshow(name1,Video_Frame);
	imshow(name2,Canny_Img);
	waitKey(30);
	if (i==1)
		break;
}
}


void CM201972585田嘉晨cpp2019作业1Dlg::OnBnClickedOk()
{
	// TODO: 在此添加控件通知处理程序代码
	i=1;
	CDialogEx::OnOK();
}
