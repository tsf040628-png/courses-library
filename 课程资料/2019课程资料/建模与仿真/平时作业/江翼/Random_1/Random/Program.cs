using System;
using System.Collections.Generic;
using System.Text;

namespace Random
{
    class Program
    {
        static void Main(string[] args)
        {
            Console.SetWindowSize(100, 40);
            while (true)
            {
                Console.WriteLine("请参数(自然数):乘子a,种子Xo,常数C,模M,频率区间数n,独立性检验参数k,e");
                Console.WriteLine("输入exit退出");
                string input = Console.ReadLine();
                string[] inputs = input.Split(' ');
                if (inputs.Length != 7)
                {
                    if (inputs.Length > 0)
                    {
                        if (inputs[0] == "exit")
                        {
                            return;
                        }
                        else
                        {
                            Console.WriteLine("输入参数个数不等于7个");
                            continue;
                        }
                    }
                }
                int a = 0, x0 = 0, c = 0, m = 0, n = 0, k = 0, e = 0;
                bool conv = false;
                try
                {
                    a = Convert.ToInt32(inputs[0]);
                    x0 = Convert.ToInt32(inputs[1]);
                    c = Convert.ToInt32(inputs[2]);
                    m = Convert.ToInt32(inputs[3]);
                    n = Convert.ToInt32(inputs[4]);
                    if ((m == 0) || (n == 0))
                    {
                        throw new Exception("");
                    }
                    k = Convert.ToInt32(inputs[5]);
                    e = Convert.ToInt32(inputs[6]);
                    conv = true;
                }
                catch
                {
                    Console.WriteLine("输入参数格式出错");
                }
                if (!conv)
                {
                    continue;
                }
                SheXuan sx = new SheXuan(a, x0, c, m, n, k, e);
                Console.WriteLine("舍选结果如下(具体置性率查表):");
                Console.WriteLine("均匀性C-：" + sx.Uniformity);
                Console.WriteLine("独立性C-：" + sx.Independency);
                Console.WriteLine("舍选有效性：试验结果 " + sx.ShequXiaolv + "  比较  " + "理论结果 " + sx.LilunXiaolv);
                for (int i = 0; i < sx.Random.Count; i += 4)
                {
                    string random = "";
                    for (int j = i; j < i + 4; j++)
                    {
                        random+=sx.Random[j].ToString() + "       ";
                    }
                    Console.WriteLine(random);
                }
                Console.WriteLine("按任意键继续...");
                Console.Read();
            }
        }
    }
}
