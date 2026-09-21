using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace 建模作业3杂货店模型
{
    public partial class Form1 : Form
    {
        public static int a=34;
        public static int M=65534;
        public static int Seed = 465;
        public double TimeFlag = 0; //定义时标
        public int QueryLength = 0;   //定义队列长度
        public int Number = 0;  //定义曾经加入到队列中的人数
        public int Service_Count = 1;
       
        public double CreatRandom(int pa1, int pa2)// 定义期望与标准差
        {
            double x1, x2, x3;           
            //用线性同余法产生两个服从-1均匀分布的随机数
            Seed = a * Seed %M;
            x1 = ((double)Seed) /M;
            Seed = a * Seed % M;
            x2 = ((double)Seed) / M;
            // listBox1 .Items .Add(x1 + x2);
            //产生服从满足参数的正态分布数字
            x3 = Math.Sqrt((-2) * Math.Log(x1)) * Math.Cos(2 * Math.PI * x2);
            return pa2 * x3 + pa1;
        }

        public class customer
        {
            private double EnterTime;//定义顾客进入时间
            private double RemainTime;//定义顾客在购物区的停留时间
            private double ServiceTime;//定义顾客在柜台的结帐时间
            private double QuitTime;//定义顾客离开柜台的时间
            private int State;//定义顾客的状态，状态0:还未进入;状态为1:在购物区域，状态为2:在排队中;状态3为:在接受结帐服务;状态为4:已经离开柜台
            private int Ranking;// 定义顾客在队列中的位置，为加入队列时，设置为
            public customer()
            {

            }
            //读取和设置在顾客的状态
            public void set_State(int x)
            {
                State = x;
            }
            public int get_State()
            {
                return State;
            }
            //设置读取顾客在队列中的顺序
            public void set_line_oder(int x)
            {
                Ranking = x;
            }
            public int get_Ranking()
            {
                return Ranking;
            }
            //读取和设置顾客的进入时间
            public void set_EnterTime(double t)
            {
                EnterTime = t;
            }
            public double get_EnterTime()
            {
                return EnterTime;
            }
            //读取和设置顾客在购物区时间
            public void set_RemainTime(double t)
            {
                RemainTime = t;
            }
            public double get_RemainTime()
            {
                return RemainTime;
            }
            //读取和设置顾客接受服务时间
            public void set_ServiceTime(double t)
            {
                ServiceTime = t;
            }
            public double get_ServiceTime()
            {
                return ServiceTime;
            }
            //读取和设置顾客的离开时间
            public void set_QuitTime(double t)
            {
                QuitTime = t;
            }
            public double get_QuitTime()
            {
                return QuitTime;
            }
        }
        public Form1()
        {
            InitializeComponent();
            mydsxsd.Clear();
        }

        public void Events()
        {
            Service_Count = 1;
            Seed = 677;
            TimeFlag = 0; //定义时标
            QueryLength = 0;   //定义队列长度
            Number = 0;  //定义曾经加入到队列中的人数
            mydsxsd.Clear();
       
            //由于顾客服从均值为分钟的正态分布，大概有个顾客进入杂货店，定义个顾客做待用处理
           customer[] Custm = new customer[60];
            for (int i = 0; i < 50; i++)
            {
                Custm[i] = new customer();
            }

            //0时刻，让第一位顾客进入购物区域
            Custm[1].set_EnterTime(0);
            Custm[1].set_State(1);
            Custm[1].set_line_oder(0);
            double sx = CreatRandom(15, 9);
            Custm[1].set_RemainTime(sx);
            Custm[2].set_EnterTime(CreatRandom(4, 3));
            Number = 1;
            {             
                DataRow MyRow = mydsxsd.MyTable.NewRow();
                MyRow[0] = "进入超市";
                MyRow[1] = Number;
                MyRow[2] = TimeFlag;
                MyRow[3] = 1;
                MyRow[4] = QueryLength;
                mydsxsd.MyTable.Rows.Add(MyRow);
            }         
            //不断扫描同时对状态进行更改，时标进行推进 
            for (int df = 0; df < 500; )
            { //扫描下一位顾客的加入时间，购物区各位顾客购物剩下时间，柜台的服务剩余时间，找出最小值
                double Time_Min;  //用来存放时间的最小值
                double Min_a = 400, Min_b = 400, Min_c = 400;//用来存放分别扫描出的最小时间
                int c_State_a, c_State_b; //用来保存检测出来顾客的状态
                int c_Number = 0, a_Number = 0, b_Number = 0;//用来存放检测出来的顾客号
            
                //下一个进入时间
                try
                {
                    Min_a = Custm[Number + 1].get_EnterTime();
                }
                catch
                {
 
                }
                for (int i = 1; i <= Number; i++)
                {
                    if (Custm[i].get_State() == 1)
                    {
                        if (Custm[i].get_RemainTime() < Min_b)
                        {
                            Min_b = Custm[i].get_RemainTime();   //保存顾客呆在购物区最小时间
                            c_State_a = Custm[i].get_State();
                            a_Number = i;
                        }
                    }
                    if (Custm[i].get_State() == 3)
                    {
                        if (Custm[i].get_ServiceTime() < Min_c)
                        {
                            Min_c = Custm[i].get_ServiceTime();
                            c_State_b = Custm[i].get_State();  //保留在服务区的最小时间
                            b_Number = i;
                        }
                    }

                }
                if ((Min_a < Min_b) && (Min_a < Min_c))
                {
                    if (TimeFlag <= 150)
                    {
                        Time_Min = Min_a;
                        c_Number = Number + 1;
                        TimeFlag = TimeFlag + Time_Min;  //时标变量的推进
                        Service_Count++;
                          
                        //  listBox1.Items.Add("进入超市   " + "            顾客" + c_Number + "            " + (float)TimeFlag + "                    " + count + "                     " + QueryLength);
                        DataRow MyRow = mydsxsd.MyTable.NewRow();
                        MyRow[0] = "进入超市";
                        MyRow[1] = c_Number;
                        MyRow[2] = TimeFlag;
                        MyRow[3] = Service_Count;
                        MyRow[4] = QueryLength;
                        mydsxsd.MyTable.Rows.Add(MyRow);
                        //状态的改变
                        for (int i = 1; i <= Number; i++)
                        {
                            if (Custm[i].get_State() == 1)
                            {
                                Custm[i].set_RemainTime(Custm[i].get_RemainTime() - Time_Min);
                            }
                            if (Custm[i].get_State() == 3)
                            {
                                Custm[i].set_ServiceTime(Custm[i].get_ServiceTime() - Time_Min);
                            }
                        }
                       Number = Number + 1; 
                        Custm[Number].set_State(1);
                        double xs = CreatRandom(15, 9);
                       // MessageBox.Show(xs.ToString());
                        Custm[Number].set_RemainTime(xs);//设置进入顾客的购物时间
                            //在购物区或者曾到过购物区的人数增加
                        
                            Custm[Number + 1].set_EnterTime(CreatRandom(4, 3));//设置下一个顾客将进入购物区域的剩余时间
                  }
                    else Custm[Number + 1].set_EnterTime(2000);//设置顾客下一位顾客将过很长时间才进入
 }
                if (Min_b < Min_c && Min_b < Min_a)
                {   //下一次事件将是顾客加入队列事件
                    //  listBox1 .Items .Add(Min_b);
                    //  listBox1 .Items .Add("下一次事件为顾客加入队列事件");
                    Time_Min = Min_b; 
                    c_Number = a_Number;
                    TimeFlag += Time_Min;


                    Service_Count = Service_Count-1;
                     
                    QueryLength += 1;
                    // listBox1.Items.Add("加入队列   " + "            顾客" + c_Number + "            " + (float)TimeFlag + "                    " + count + "                     " + QueryLength);
                    DataRow MyRow = mydsxsd.MyTable.NewRow();
                    MyRow[0] = "加入队列";
                    MyRow[1] = c_Number;
                    MyRow[2] = TimeFlag;
                    MyRow[3] = Service_Count;
                    MyRow[4] = QueryLength;
                    mydsxsd.MyTable.Rows.Add(MyRow);
                    Custm[c_Number].set_line_oder(QueryLength); //设置在队列中的序号
                    //当队列为空时马上进入服务状态
                    Custm[c_Number].set_RemainTime(10000);//设置一个比较大的数字，保证该顾客不可能第次加入队列
                    //以下为各种递减时标变量的变化
                   
                        for (int i = 1; i <= Number; i++)
                    {
                        if (Custm[i].get_State() == 1) //购物区递减时标变量的变化
                        {
                            Custm[i].set_RemainTime(Custm[i].get_RemainTime() - Time_Min);
                        }
                        if (Custm[i].get_State() == 3)
                        {
                            Custm[i].set_ServiceTime(Custm[i].get_ServiceTime() - Time_Min);
                        }


                    }
                    if (QueryLength == 1)
                    {
                        Custm[c_Number].set_State(3);//进入到队列状态
                        Custm[c_Number].set_ServiceTime(CreatRandom(2, 1));
                    }
                    else
                    {
                        Custm[c_Number].set_State(2);

                    }
                    
                        Custm[Number + 1].set_EnterTime(Custm[Number + 1].get_EnterTime() - Min_b);
                  
                    //找出队列中排在最前面的人，开始接受服务
                    for (int i = 1; i < Number; i++)
                    {
                        if (Custm[i].get_State() == 2 && Custm[i].get_Ranking() == 1)
                        {
                            Custm[i].set_ServiceTime(CreatRandom(2, 1));//设置排在最前面的服务时间

                        }


                    }


                }

                if (Min_c < Min_a && Min_c < Min_b)
                {
                    //下一次事件将是顾客结帐离开事件
                    //  listBox1 .Items .Add("下一次事件为顾客结帐离 开");
                    QueryLength -= 1;
                    Time_Min = Min_c;
                    c_Number = b_Number;
                    Custm[c_Number].set_ServiceTime(20000);
                    Custm[c_Number].set_State(4);
                    TimeFlag += Time_Min;
                   
                    
                    // listBox1.Items.Add("离开超市   " + "            顾客" + c_Number + "               " + (float)TimeFlag + "                     " + count + "                          " + QueryLength);
                    DataRow MyRow = mydsxsd.MyTable.NewRow();
                    MyRow[0] = "离开超市";
                    MyRow[1] = c_Number;
                    MyRow[2] = TimeFlag;
                    MyRow[3] = Service_Count;
                    MyRow[4] = QueryLength;
                    mydsxsd.MyTable.Rows.Add(MyRow);
                    //递减时标变量的改变
                    Custm[Number + 1].set_EnterTime(Custm[Number + 1].get_EnterTime() - Time_Min);
                    for (int i = 1; i <= Number; i++)
                    {
                        if (Custm[i].get_State() == 1) //购物区递减时标变量的变化
                        {
                            Custm[i].set_RemainTime(Custm[i].get_RemainTime() - Time_Min);
                        }
                    }
                    //队列长度变化
               
                    //
                   
                        for (int i = 1; i <= Number; i++)
                    {
                        if (Custm[i].get_State() == 2)
                        {
                            Custm[i].set_line_oder(Custm[i].get_Ranking() - 1);
                            if (Custm[i].get_Ranking() == 1)//对排在最前面的顾客开始进行服务
                            {
                                Custm[i].set_State(3);
                                Custm[i].set_ServiceTime(CreatRandom(2, 1));
                            }
                        }

                    }
                }
                 df++;
            }
          
        }

        private void btn_杂货店模型仿真_Click(object sender, EventArgs e)
        {
          
            
            
            Events(); 
            SetLastEnter();
           
        }
        private void Form1_Load(object sender, EventArgs e)
        {
        }
        public void SetLastEnter()
        {
            int EnterCount=0;//记录4:00以前进入的人数
            for (int i=0; i < mydsxsd.MyTable.Rows.Count; i++)
            {
                if (mydsxsd.MyTable.Rows[i][0].ToString() == "进入超市")
                {
                    int CurrentId= int.Parse(mydsxsd.MyTable.Rows[i][1].ToString());
                    if (CurrentId > EnterCount && double.Parse(mydsxsd.MyTable.Rows[i][2].ToString()) <= 120)
                        {
                            EnterCount = CurrentId;
                       }
                }
            }           
            DataRow[] myRows = mydsxsd.MyTable.Select("顾客编号<=" + EnterCount + "");
            DataTable AnotherTable = mydsxsd.MyTable.Clone();
             AnotherTable.Rows.Clear();
            foreach(DataRow myRow in myRows)
            {
                myRow.BeginEdit(); 
                AnotherTable.Rows.Add(myRow[0], myRow[1], myRow[2], myRow[3], myRow[4]);
                myRow.EndEdit();
             
            }
            mydsxsd.MyTable.Rows.Clear();
            foreach (DataRow myRow in AnotherTable.Rows)
            {
                myRow.BeginEdit(); 
                mydsxsd.MyTable.Rows.Add(myRow[0], myRow[1], myRow[2], myRow[3], myRow[4]);
                myRow.EndEdit();
            }           
        }
        //信息统计
        public void Calculate()
        {
            int CustomerCount=0; //最大顾客编号
            for (int i=0; i < mydsxsd.MyTable.Rows.Count; i++)
            {
                int CurrentId=0;
               string  CId=mydsxsd.MyTable.Rows[i][1].ToString();
               CurrentId = int.Parse(CId);
                if (CurrentId > CustomerCount)
                {
                    CustomerCount = CurrentId;
                }
            }
          //  MessageBox.Show("顾客数:" + CustomerCount);
            textBox4.Text = CustomerCount.ToString();
            for (int j = 1; j <= CustomerCount; j++)
            {
                double EnterTime=0;
                double ShoppingTime=0;
                double JoinInTheQue=0;
                double QuenTime=0;
                double LeftTime=0;
                for (int i = 0; i < mydsxsd.MyTable.Rows.Count; i++)
                {                     
                    if (int.Parse(mydsxsd.MyTable.Rows[i][1].ToString()) == j && mydsxsd.MyTable.Rows[i][0].ToString() == "进入超市")
                    {
                        EnterTime = double.Parse(mydsxsd.MyTable.Rows[i][2].ToString());

                    }else
                        if (int.Parse(mydsxsd.MyTable.Rows[i][1].ToString()) == j && mydsxsd.MyTable.Rows[i][0].ToString() == "加入队列")
                        {
                            JoinInTheQue =double.Parse(mydsxsd.MyTable.Rows[i][2].ToString());
                        }
                        else if (int.Parse(mydsxsd.MyTable.Rows[i][1].ToString()) == j && mydsxsd.MyTable.Rows[i][0].ToString() == "离开超市")
                        {
                            LeftTime = double.Parse(mydsxsd.MyTable.Rows[i][2].ToString());
                        }

                }
                ShoppingTime = JoinInTheQue - EnterTime;
                QuenTime = LeftTime - JoinInTheQue;
                DataRow MyRow = mydsxsd.PurchaseTable.NewRow();
                MyRow[0] = j;
                MyRow[1] = EnterTime;
                MyRow[2] = ShoppingTime;
                MyRow[3] = QuenTime;
                MyRow[4] = LeftTime;
                mydsxsd.PurchaseTable.Rows.Add(MyRow);

            }
           //根据表2统计相关参数
            double Average_Shopping_Time=0;
            double Average_Quen_Time=0;
            for (int k = 0; k < mydsxsd.PurchaseTable.Rows.Count; k++)
            {
                Average_Shopping_Time += double.Parse(mydsxsd.PurchaseTable.Rows[k][2].ToString());
                Average_Quen_Time += double.Parse(mydsxsd.PurchaseTable.Rows[k][3].ToString());

            }
            Average_Shopping_Time = Average_Shopping_Time /(double) CustomerCount;
            Average_Quen_Time = Average_Quen_Time / (double)CustomerCount;
            textBox1.Text = TimeConvert2(Average_Shopping_Time.ToString());
            textBox2.Text = TimeConvert2(Average_Quen_Time.ToString());

        }

        private void button1_Click(object sender, EventArgs e)
        {
            Calculate();
          TimeTranvert();
        }
      //时间转换函数
        private string  TimeProcess(double Time)
        {
            int Hour;
            int Minute;
            int Second;
            Time = Time + 120;
            Hour = (int)((double)Time / 60);
            Minute = (int)(Time - Hour * 60);
            Second = (int)((Time - Hour * 60 - Minute) * 60);
            if (Minute < 10 && Second < 10)
            {
                return (Hour + 12) + ":0" + Minute + ":0" + Second + " ";
            }
            else
                if (Minute < 10 && Second > 10)
                {
                    return (Hour + 12) + ":0" + Minute + ":" + Second + " ";
                }
                else if (Minute > 10 && Second < 10)
                {
                    return (Hour + 12) + ":" + Minute + ":0" + Second + " ";
                }
                else
                {
                    return (Hour + 12) + ":" + Minute + ":" + Second + " ";
                } 
        }
        private string  TimeConvert2( string x)
        {
            return (int)(double.Parse(x)) + "分" + (int)((double.Parse(x) - (int)double.Parse(x)) * 60) + "秒";
        }
        //表格中将小数转换为时间格式
        private void TimeTranvert()
        {
            for (int i = 0; i < mydsxsd.MyTable.Rows.Count; i++)
            {
                mydsxsd.MyTable.Rows[i].BeginEdit();
                mydsxsd.MyTable.Rows[i][2] = TimeProcess(double.Parse(mydsxsd.MyTable.Rows[i][2].ToString()));
                mydsxsd.MyTable.Rows[i].EndEdit();
            }
            for(int j=0; j<mydsxsd.PurchaseTable.Rows.Count;j++)
            {
                mydsxsd.PurchaseTable.Rows[j].BeginEdit();
                mydsxsd.PurchaseTable.Rows[j][1] = TimeProcess(double.Parse(mydsxsd.PurchaseTable.Rows[j][1].ToString()));
                mydsxsd.PurchaseTable.Rows[j][2] = TimeConvert2(mydsxsd.PurchaseTable.Rows[j][2].ToString());
                mydsxsd.PurchaseTable.Rows[j][3] = TimeConvert2(mydsxsd.PurchaseTable.Rows[j][3].ToString());
                mydsxsd.PurchaseTable.Rows[j][4] = TimeProcess(double.Parse(mydsxsd.PurchaseTable.Rows[j][4].ToString()));
                mydsxsd.PurchaseTable.Rows[j].EndEdit();
            }         
        }
        private void toolStripButton1_Click(object sender, EventArgs e)
        {
            Calculate();
            TimeTranvert();          　
        }

        private void textBox4_TextChanged(object sender, EventArgs e)
        {

        }
    }
}