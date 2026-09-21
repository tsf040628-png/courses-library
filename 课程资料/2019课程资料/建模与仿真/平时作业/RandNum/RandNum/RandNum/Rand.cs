using System;
using System.Collections.Generic;
using System.Text;

namespace RandNum
{
    class Fuction
    {
        public const Double Max = 1.1512;
        public static Double fuction(Double x)
        {
            /*float y = (12 / ((3 + 2 * Math.Sqrt(3)) * Math.PI))
                        * (Math.PI / 4 + 2 * Math.Sqrt((1 - x * x) / 3));*/
            Double y = 0.4641 + 0.68767 * Math.Sqrt(1 - x * x);
            return y;
        }
        public const int Minx = 0;
        public const int Maxx = 1;
    };

    class Rand
    {
        long a;
        long c;
        long M;
        static int i = 1;
        static long X = 0;

        public void SetSeed(long x)
        {
            X=x;
        }

        public Rand(long a, long c, long M)
        {
            DateTime time = DateTime.Now;
            SetSeed(Math.Abs(time.ToBinary()));
            this.a = a;
            this.c = c;
            this.M = M;
        }
        public Double LinerRandNum()
        {
            X = (long)((16078 * (decimal)X + c)%M);
            return (Double)X / M;
        }

        public Double ThrowRandNum()
        {
            while(true)
            {
                Double r1 = LinerRandNum();
                Double r2 = LinerRandNum();
                if (Fuction.Max * r2 <= Fuction.fuction(Fuction.Minx+r1*(Fuction.Maxx-Fuction.Minx)))
                {
                    return r1;
                }
            }
            

        }

    }
}
