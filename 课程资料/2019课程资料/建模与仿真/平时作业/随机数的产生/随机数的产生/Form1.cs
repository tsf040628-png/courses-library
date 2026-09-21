using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace 随机数的产生
{
    public partial class Form1 : Form
    {
        public static float[] data_save;
        public int nn;
        public float aa;
        public int a;
        public int c;
        public double m;
        public double seed1;
        public double seed2;

        public class creat_rand
        {
            public float func(float x)
            {   //概率密度函数
                double y, temp;
                temp = 12 / (float)((3 + 2 * Math.Sqrt(3)) * Math.PI);
                y = temp * ((Math.PI) / 4 + 2 * Math.Sqrt(3) * Math.Sqrt(1 - x * x) / 3);
                if (x >= 0 && x <= 1)
                    return (float)y;
                else return 0;
            }
        }
        public Form1()
        {
            InitializeComponent();
            //窗体初始化........代码略......
        }

        private void Form1_Load(object sender, EventArgs e)
        {
        }
        private void btn_随机数的产生_Click(object sender, EventArgs e)
        {//随机数的产生
            try
            {
                listBox1.Items.Clear();
                listBox2.Items.Clear();
                a = int.Parse(txta.Text.Trim());
                c = int.Parse(txtc.Text.Trim());
                m = int.Parse(txtM.Text.Trim());
                seed1 = int.Parse(txtseed1.Text.Trim());
                seed2 = int.Parse(txtseed2.Text.Trim());
                int count, count1 = 0;
                float ei1, ei2;
                for (count = 1; count <= 100; )
                {
                    //同余法算法实现
                    seed1 = (int)(a * seed1 + c) % m;
                    //随机数字产生
                    ei1 = ((float)seed1) / (float)m;
                    seed2 = (int)(a * seed2 + c) % m;
                    //随机数字产生
                    ei2 = ((float)seed2) / (float)m;
                    count1++;
                    string addContent = ei1 + " ";
                    //舍选法算法
                    creat_rand exk = new creat_rand();
                    float flag;
                    float Max;
                    Max = exk.func(0);
                    aa = Max;
                    listBox1.Items.Add(addContent + ";" + "－－第" + count1 + "个随机数");
                    flag = ei2 * Max - exk.func(ei1);
                    if (flag <= 0)
                    {
                        count++;
                        string addContent2 = ei1 + ";" + "－－第" + (count - 1) + "个检验样本";
                        listBox2.Items.Add(addContent2);
                    }
                }
                nn = listBox1.Items.Count;
                listBox3.Items.Add("------------------------------");
                listBox3.Items.Add("0-1分布随机数的个数：　" + listBox1.Items.Count.ToString() + " 个。");

            }
            catch (Exception)
            {
                MessageBox.Show("请先填好参数！");
            }
        }
        private void btn_均匀性检验_Click(object sender, EventArgs e)
        {
            //均匀性检查
            try
            {
                float sum, ave, data;
                int i;
                sum = 0;
                data_save = new float[100];
                for (i = 1; i <= 100; i++)
                {
                    string str = listBox1.Items[i].ToString();
                    string str1 = "";
                    foreach (char ch in str)
                    {
                        if (ch != char.Parse(";"))
                        {
                            str1 += ch;
                        }
                        else
                            break;
                    }
                    data = float.Parse(str1);
                    data_save[i - 1] = data;
                    sum = sum + data;
                }
                ave = sum / 100;
                if (ave - 0.5 < 0.01 && ave - 0.5 > -0.01)
                {//粗略统计检验
                    int[] num = new int[5];
                    double d = 0.2;
                    for (int ii = 0; ii < 5; ii++)
                    {
                        num[ii] = 0;
                        for (int j = 0; j < 100; j++)
                        {
                            if ((data_save[j] > (ii) * 0.2) && (data_save[j] < (ii + 1) * d))
                            {
                                num[ii] += 1;
                            }
                        }
                    }
                    float cc = 0;
                    for (int iii = 0; iii < 5; iii++)
                    {
                        float qq = (float)(Math.Pow((num[iii] - 20), 2)) / ((float)20);
                        cc = cc + qq;
                    }
                    if ((cc < 9.488))
                    {//频率检验，由于N/n《5，所以取5个区间
                        listBox3.Items.Add("------------------------------");
                        listBox3.Items.Add("均匀性检查结果：\n  ");
                        listBox3.Items.Add("样本均值为：  " + ave + " 。" + "该样本满足均值要求！");
                        listBox3.Items.Add("该样本经过频率检验，满足要求！");
                    }
                }
                else
                {
                    listBox3.Items.Add("------------------------------");
                    listBox3.Items.Add("均匀性检查结果：\n  ");
                    listBox3.Items.Add(" 该样本不满足均匀性要求！");
                }
            }
            catch (Exception)
            {
                MessageBox.Show("均匀性检查发生错误，请重新设定各个参数　！");
            }
        }
        private void btn_独立性检验_Click(object sender, EventArgs e)
        {            //独立性检查
            float sum1 = 0, sum2 = 0;
            for (int i = 0; i < 100; i++)
            {
                sum1 += data_save[i];
                sum2 += (float)Math.Pow(data_save[i], 2);
            }
            float ex11 = sum1 / (float)100;
            float ex22 = sum2 / (float)100;
            //相关系数检验
            int jj = 5;
            float s2 = 0;
            float Rj = 0;
            for (int i = 0; i < 100; i++)
            {
                s2 += (float)Math.Pow((data_save[i] - ex11), 2) / (float)100;
            }
            float rj = 0;
            for (int i = 0; i < (100 - jj); i++)
            {
                rj += data_save[i] * data_save[i + jj];
            }
            Rj = (float)(rj / (float)(100 - jj) - Math.Pow(ex11, 2)) / (float)s2;
            double uj = Rj * Math.Sqrt(100 - jj);
            if (uj < 1.65)
            {//相关系数检验
                listBox3.Items.Add("------------------------------");
                listBox3.Items.Add("独立性检查：　\n");
                listBox3.Items.Add("此组数据经过相关系数检验，独立性上是可信的！　　\n");
            }
            // 随机数独立性检验——联立表检验            
            double[,] arryd = new double[2, 100];
            for (int i = 0; i < 100; i++)
            {
                arryd[0, i] = data_save[i];
                if (i < 95)
                { arryd[1, i] = data_save[i + 5]; }
                else
                {
                    arryd[1, i] = data_save[i - 95];
                }
            }
            int[,] count1 = new int[4, 4];
            for (int j1 = 0; j1 < 100; j1++)
            {
                if ((arryd[0, j1] >= 0 && arryd[0, j1] <= 0.25) && (arryd[1, j1] >= 0 && arryd[1, j1] <= 0.25))
                { count1[0, 0] += 1; }
                if ((arryd[0, j1] >= 0.25 && arryd[0, j1] <= 0.5) && (arryd[1, j1] >= 0 && arryd[1, j1] <= 0.25))
                { count1[1, 0] += 1; }
                if ((arryd[0, j1] >= 0.5 && arryd[0, j1] <= 0.75) && (arryd[1, j1] >= 0 && arryd[1, j1] <= 0.25))
                { count1[2, 0] += 1; }
                if ((arryd[0, j1] >= 0.75 && arryd[0, j1] <= 1) && (arryd[1, j1] >= 0 && arryd[1, j1] <= 0.25))
                { count1[3, 0] += 1; }
                if ((arryd[0, j1] >= 0 && arryd[0, j1] <= 0.25) && (arryd[1, j1] >= 0.25 && arryd[1, j1] <= 0.5))
                { count1[0, 1] += 1; }
                if ((arryd[0, j1] >= 0.25 && arryd[0, j1] <= 0.5) && (arryd[1, j1] >= 0.25 && arryd[1, j1] <= 0.5))
                { count1[1, 1] += 1; }
                if ((arryd[0, j1] >= 0.5 && arryd[0, j1] <= 0.75) && (arryd[1, j1] >= 0.25 && arryd[1, j1] <= 0.5))
                { count1[2, 1] += 1; }
                if ((arryd[0, j1] >= 0.75 && arryd[0, j1] <= 1) && (arryd[1, j1] >= 0.25 && arryd[1, j1] <= 0.5))
                { count1[3, 1] += 1; }
                if ((arryd[0, j1] >= 0 && arryd[0, j1] <= 0.25) && (arryd[1, j1] >= 0.5 && arryd[1, j1] <= 0.75))
                { count1[0, 2] += 1; }
                if ((arryd[0, j1] >= 0.25 && arryd[0, j1] <= 0.5) && (arryd[1, j1] >= 0.5 && arryd[1, j1] <= 0.75))
                { count1[1, 2] += 1; }
                if ((arryd[0, j1] >= 0.5 && arryd[0, j1] <= 0.75) && (arryd[1, j1] >= 0.5 && arryd[1, j1] <= 0.75))
                { count1[2, 2] += 1; }
                if ((arryd[0, j1] >= 0.75 && arryd[0, j1] <= 1) && (arryd[1, j1] >= 0.5 && arryd[1, j1] <= 0.75))
                { count1[3, 2] += 1; }
                if ((arryd[0, j1] >= 0 && arryd[0, j1] <= 0.25) && (arryd[1, j1] >= 0.75 && arryd[1, j1] <= 1))
                { count1[0, 3] += 1; }
                if ((arryd[0, j1] >= 0.25 && arryd[0, j1] <= 0.5) && (arryd[1, j1] >= 0.75 && arryd[1, j1] <= 1))
                { count1[1, 3] += 1; }
                if ((arryd[0, j1] >= 0.5 && arryd[0, j1] <= 0.75) && (arryd[1, j1] >= 0.75 && arryd[1, j1] <= 1))
                { count1[2, 3] += 1; }
                if ((arryd[0, j1] >= 0.75 && arryd[0, j1] <= 1) && (arryd[1, j1] >= 0.75 && arryd[1, j1] <= 1))
                { count1[3, 3] += 1; }
            }
            int[] countk1 = new int[4];
            for (int k1 = 0; k1 < 4; k1++)
                for (int k2 = 0; k2 < 4; k2++)
                {
                    countk1[k1] += count1[k1, k2];
                }
            int[] countk2 = new int[4];
            for (int k2 = 0; k2 < 4; k2++)
                for (int k1 = 0; k1 < 4; k1++)
                {
                    countk2[k2] += count1[k1, k2];
                }
            double ccc = 0;
            for (int k1 = 0; k1 < 4; k1++)
                for (int k2 = 0; k2 < 4; k2++)
                {
                    ccc += (double)(Math.Pow((count1[k1, k2] - countk1[k1] * countk2[k2] / (double)100), 2)) / ((double)(countk1[k1] * countk2[2] / (double)100));
                }
            if (ccc < 16.919)
            {//联立表检验
                listBox3.Items.Add("此组数据经过联立表检验 ，独立性上是可信的！\n");
            }
            //随机数独立性检验——矩检验,对一阶矩和二阶矩进行检验
            double em1 = 0.5;
            double em2 = 1 / (double)3;
            double D1 = Math.Sqrt(((1 / (double)3) - Math.Pow(ex11, 2)) / (double)100);
            double D2 = Math.Sqrt(((1 / (double)5) - Math.Pow(ex22, 2)) / (double)100);
            double u1 = (ex11 - em1) / (double)D1;
            double u2 = (ex22 - em2) / (double)D2;
            if (u1 < 1.65 && u2 < 1.65)
            {//矩检验
                listBox3.Items.Add("此组数据经过矩检验 ，独立性上是可信的！\n");
            }
        }
        private void btn_舍选效率计算_Click(object sender, EventArgs e)
        {//舍选效率计算
            listBox3.Items.Add("------------------------------");
            listBox3.Items.Add("舍选效率计算：\n");
            listBox3.Items.Add("实际上的舍选效率为：" + (float)100 / (float)nn + "  ；");
            listBox3.Items.Add("理论上的舍选效率为：" + 1 / aa + "   。");
        }
    }
}