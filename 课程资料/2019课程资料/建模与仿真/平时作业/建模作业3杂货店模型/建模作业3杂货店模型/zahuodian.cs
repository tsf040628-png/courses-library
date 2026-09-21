using System;
using System.Collections.Generic;
using System.Text;

namespace ConsoleApplication2
{

    //顾客实体定义
    public class customer
    {
        private double enter_time;//定义顾客进入时间
        private double remain_time;//定义顾客在购物区的停留时间
        private double service_time;//定义顾客在柜台的结帐时间
        private double exit_time;//定义顾客离开柜台的时间
        private int state;//定义顾客的状态，状态:还未进入;状态为:在购物区域，状态为:在排队中;状态为:在接受结帐服务;状态为:已经离开柜台
        private int line_order;// 定义顾客在队列中的位置，为加入队列时，设置为
       
        
        public customer()
        {

        }
        //读取和设置在顾客的状态
        public void set_state(int x)
        {
            state = x;
        }
        public int get_state()
        {
            return state;
        }
        //设置读取顾客在队列中的顺序
        public void set_line_oder(int x)
        {
            line_order = x;
        }
        public int get_line_order()
        {
            return line_order;
        }
        //读取和设置顾客的进入时间
        public void set_enter_time(double t)
        {
            enter_time = t;
        }

        public double get_enter_time()
        {
            return enter_time;
        }
        //读取和设置顾客在购物区时间
        public void set_remain_time(double t)
        {
            remain_time = t;
        }
        public double get_remain_time()
        {
            return remain_time;
        }
        //读取和设置顾客接受服务时间
        public void set_service_time(double t)
        {
            service_time = t;
        }
        public double get_service_time()
        {
            return service_time;
        }
        //读取和设置顾客的离开时间
        public void set_exit_time(double t)
        {
            exit_time = t;
        }
        public double get_exit_time()
        {
            return exit_time;
        }

    }






    class Program
    {   //0-1均匀分布数产生
        static int seed = 677;
        static double time_flag = 0; //定义时标
        static int qlong = 0;   //定义队列长度
        static int number = 0;  //定义曾经加入到队列中的人数



        public double stan_dis(int par1, int par2)
        {
            double x1, x2, x3;

            //用线性同余法产生两个服从-1均匀分布的随机数
            seed = 34 * seed % 456;
            x1 = ((double)seed) / 456;
            seed = 34 * seed % 456;
            x2 = ((double)seed) / 456;
            // Console.WriteLine(x1 + x2);
            //产生服从满足参数的正态分布数字
            x3 = Math.Sqrt((-2) * Math.Log(x1)) * Math.Cos(2 * Math.PI * x2);
            return par2 * x3 + par1;

        }







        static void Main1(string[] args)
        {   //由于顾客服从均值为分钟的正态分布，大概有个顾客进入杂货店，定义个顾客做待用处理
            Console.WriteLine("*******************************************************************************");
            Console.WriteLine("                            事件表                                              ");
            Console.WriteLine("_______________________________________________________________________________   ");
            Console.WriteLine("事件名称顾客编号 时间发生时间（分）  服务区人数   队列长度 ");
            customer[] cs = new customer[50];
            for (int i = 0; i < 50; i++)
            {
                cs[i] = new customer();
            }
            Program pg = new Program();
            //0时刻，让第一位顾客进入购物区域
          
            
            cs[1].set_enter_time(0);
            cs[1].set_state(1);
            cs[1].set_line_oder(0);
            cs[1].set_remain_time(pg.stan_dis(15, 9));

            cs[2].set_enter_time(pg.stan_dis(4, 3));
            number = 1;
            {
                Console.WriteLine("进入超市   " + "顾客" + number + "        " + time_flag + "   " + "1               " + qlong);
                

            }
            double stop_in_time = 0;
            //不断扫描同时对状态进行更改，时标进行推进
            while (2 > 1)
            {
                //扫描下一位顾客的加入时间，购物区各位顾客购物剩下时间，柜台的服务剩余时间，找出最小值
                double time_min;  //用来存放时间的最小值
                double min_a = 200, min_b = 200, min_c = 200;//用来存放分别扫描出的最小时间
                int c_state_a, c_state_b; //用来保存检测出来顾客的状态
                int c_number = 0, a_number = 0, b_number = 0;//用来存放检测出来的顾客号
                min_a = cs[number + 1].get_enter_time();

                for (int i = 1; i <= number; i++)
                {
                    if (cs[i].get_state() == 1)
                    {
                        if (cs[i].get_remain_time() < min_b)
                        {
                            min_b = cs[i].get_remain_time();//保存顾客呆在购物区最小时间
                            c_state_a = cs[i].get_state();
                            a_number = i;
                        }

                    }
                    if (cs[i].get_state() == 3)
                    {
                        if (cs[i].get_service_time() < min_c)
                        {
                            min_c = cs[i].get_service_time();
                            c_state_b = cs[i].get_state();
                            b_number = i;

                        }

                    }

                }
                if ((min_a < min_b) && (min_a < min_c))
                {
                    if (time_flag <= 120)
                    {

                        //     Console.WriteLine(" 下一次事件为顾客进入事件");
                        time_min = min_a;
                        c_number = number + 1;
                        time_flag = time_flag + time_min;  //时标变量的推进
                        int count = 0;
                        for (int i = 1; i <= number; i++)
                        {
                            if (cs[i].get_state() == 1)
                            {
                                count++;
                            }
                        }
                        Console.WriteLine("进入超市   " + "顾客" + c_number + "        " + (float)time_flag + "              " + count + "              " + qlong);

                        //状态的改变
                        for (int i = 1; i <= number; i++)
                        {
                            if (cs[i].get_state() == 1)
                            {
                                cs[i].set_remain_time(cs[i].get_remain_time() - time_min);
                            }
                            if (cs[i].get_state() == 3)
                            {
                                cs[i].set_service_time(cs[i].get_service_time() - time_min);
                            }


                        }
                        cs[number].set_state(1);
                        cs[number].set_remain_time(pg.stan_dis(15, 9));//设置进入顾客的购物时间
                        number = number + 1;   //在购物区或者曾到过购物区的人数增加
                        cs[number + 1].set_enter_time(pg.stan_dis(3, 4));//设置下一个顾客将进入购物区域的剩余时间


                    }
                    else cs[number + 1].set_enter_time(2000);//设置顾客下一位顾客将过很长时间才进入

                }
                if (min_b < min_c && min_b < min_a)
                {   //下一次事件将是顾客加入队列事件
                    //  Console.WriteLine(min_b);
                    //  Console.WriteLine("下一次事件为顾客加入队列事件");
                    time_min = min_b;
                    c_number = a_number;
                    time_flag += time_min;
                    int count = 0;
                    for (int i = 1; i <= number; i++)
                    {
                        if (cs[i].get_state() == 1)
                        {
                            count++;
                        }
                    }
                    qlong += 1;
                    Console.WriteLine("加入队列   " + "顾客" + c_number + "        " + (float)time_flag + "             " + count + "              " + qlong);

                    cs[c_number].set_line_oder(qlong); //设置在队列中的序号
                    //当队列为空时马上进入服务状态
                    cs[c_number].set_remain_time(1000);//设置一个比较大的数字，保证该顾客不可能第次加入队列
                    //以下为各种递减时标变量的变化
                    cs[number + 1].set_enter_time(cs[number + 1].get_enter_time() - time_min);
                    for (int i = 1; i <= number; i++)
                    {
                        if (cs[i].get_state() == 1) //购物区递减时标变量的变化
                        {
                            cs[i].set_remain_time(cs[i].get_remain_time() - time_min);
                        }
                        if (cs[i].get_state() == 3)
                        {
                            cs[i].set_service_time(cs[i].get_service_time() - time_min);
                        }


                    }
                    if (qlong == 1)
                    {
                        cs[c_number].set_state(3);//进入到队列状态
                        cs[c_number].set_service_time(pg.stan_dis(2, 1));
                    }
                    else
                    {
                        cs[c_number].set_state(2);

                    }


                    //找出队列中排在最前面的人，开始接受服务
                    for (int i = 1; i < number; i++)
                    {
                        if (cs[i].get_state() == 2 && cs[i].get_line_order() == 1)
                        {
                            cs[i].set_service_time(pg.stan_dis(2, 1));//设置排在最前面的服务时间

                        }


                    }


                }
                if (min_c < min_a && min_c < min_b)
                {
                    //下一次事件将是顾客结帐离开事件
                    //  Console.WriteLine("下一次事件为顾客结帐离开");

                    time_min = min_c;
                    c_number = b_number;
                    cs[c_number].set_service_time(2000);
                    cs[c_number].set_state(4);
                    time_flag += time_min;
                    int count = 0;
                    for (int i = 1; i <= number; i++)
                    {
                        if (cs[i].get_state() == 1)
                        {
                            count++;
                        }
                    }
                    Console.WriteLine("离开超市   " + "顾客" + c_number + "        " + (float)time_flag + "             " + count + "              " + qlong);

                    //递减时标变量的改变
                    cs[number + 1].set_enter_time(cs[number + 1].get_enter_time() - time_min);
                    for (int i = 1; i <= number; i++)
                    {
                        if (cs[i].get_state() == 1) //购物区递减时标变量的变化
                        {
                            cs[i].set_remain_time(cs[i].get_remain_time() - time_min);
                        }
                    }
                    //队列长度变化
                    qlong -= 1;
                    //
                    for (int i = 1; i <= number; i++)
                    {
                        if (cs[i].get_state() == 2)
                        {
                            cs[i].set_line_oder(cs[i].get_line_order() - 1);
                            if (cs[i].get_line_order() == 1)//对排在最前面的顾客开始进行服务
                            {
                                cs[i].set_state(3);
                                cs[i].set_service_time(pg.stan_dis(2, 1));
                            }
                        }

                    }


                }


            }

        }
    }
}


