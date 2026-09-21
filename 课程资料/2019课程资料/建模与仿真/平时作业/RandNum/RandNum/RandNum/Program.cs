using System;
using System.Collections.Generic;
using System.Text;

namespace RandNum
{
    class Program
    {
        static long M = long.MaxValue;

        

        static void testmethod(List<Double> li)
        {
            Double total = 0;
            for (int i = 0; i < li.Count;i=i+10 )
            {
                for (int j = 0; j < 10; j++)
                {
                    Console.Write(string.Format("{0:f} ",li[i+j]));
                    total += li[i + j];
                }
                Console.WriteLine();
            }
            int count = li.Count;
            Console.WriteLine("粗略统计检验："+total/count);
        }

        static void Main(string[] args)
        {
            Console.WriteLine("starting test liner mothed...");
            Rand rand = new Rand(16807,50,M);

            List<Double> list = new List<Double>();
            for(int i=0;i<100;i++)
            {
                Double x = rand.LinerRandNum();
                list.Add(x);
            }
            testmethod(list);
            list.Clear();
            Console.WriteLine("starting test throw mothed...");
            for (int i = 0; i < 100; i++)
            {
                Double x = rand.ThrowRandNum();
                list.Add(x);
            }
            testmethod(list);
            Console.WriteLine();
            
        }
    }
}
