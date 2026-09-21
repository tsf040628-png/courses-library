using System;
using System.Collections.Generic;
using System.Text;

namespace MathLibrary
{
    public class MyMath
    {
        private double _a;
        private double _X0;
        private double _c;
        private double _M;
        private double _X1;

        /// <summary>
        /// 构造函数
        /// </summary>
        /// <param name="a"></param>
        /// <param name="X0"></param>
        /// <param name="c"></param>
        /// <param name="M"></param>
        public MyMath(double a,double X0,double c,double M)
        {
            _a = a;
            _X0 = X0;
            _c = c;
            _M = M;
        }

        /// <summary>
        /// 线性同余法产生[0，1]均匀分布随机数
        /// </summary>
        /// <returns></returns>
        public double GenRandomNumBetween01()
        {
            double randomNum,ki;

            ki = Math.Floor((_a * _X0 + _c) / _M);
            _X1 = _a * _X0 + _c - _M * ki;

            randomNum=_X1/_M;
            _X0 = _X1;

            return randomNum;
        }

        /// <summary>
        /// 计算f(x)的函数值
        /// </summary>
        /// <param name="x"></param>
        /// <returns></returns>
        public double Computefx(double x)
        {
            double fx;

            if ((x >= 0) && (x <= 1))
            {
                fx = 12 * (Math.PI / 4 + (2 * Math.Sqrt(3) / 3) * (Math.Sqrt(1 - Math.Pow(x, 2)))) / ((3 + 2 * Math.Sqrt(3)) * Math.PI);
            }
            else
            {
                fx = 0;
            }

            return fx;
        }

        /// <summary>
        /// 对（0，1）均匀随机数进行均匀性检验
        /// </summary>
        /// <param name="segCounts"></param>
        /// <param name="randomNum"></param>
        /// <param name="believe"></param>
        /// <returns></returns>
        public bool AvgCheck(int segCounts, double[] randomNum,double believe)
        {
            double C_=0.0;
            int[] frequence = new int[segCounts];
            double mi = randomNum.GetLength(0)/segCounts;

            for (int i = 0; i<segCounts; i++)
            {
                for (int j = 0; j < randomNum.GetLength(0); j++)
                {
                    if ((randomNum[j] >= ((double)i / segCounts)) && randomNum[j] < ((double)(i + 1) / segCounts))
                    {
                        frequence[i]++;
                    }
                }
            }

            for (int i = 0; i < segCounts; i++)
            {
                C_ += Math.Pow((frequence[i] - mi), 2)/mi;
            }

            if (C_ < GetBelieveValue((int)(believe*100)))
            {
                return true;
            }
            else
            {
                return false;
            }
                
        }

        /// <summary>
        /// 对（0，1）均匀随机数进行独立性检验
        /// </summary>
        /// <param name="cellCounts"></param>
        /// <param name="e"></param>
        /// <param name="randomNum"></param>
        /// <param name="believe"></param>
        /// <returns></returns>
        public bool IndeptCheck(int cellCounts,int e,double[] randomNum ,double believe)
        {
            double C_ = 0.0;
            int k = (int)Math.Sqrt(cellCounts);
            int[,] frequence = new int[k,k];
            int[] frequencei = new int[k];
            int[] frequencej = new int[k];
            int count=randomNum.GetLength(0);
            int ii;

            for (int i = 0; i<k; i++)
            {
                for(int j=0;j<k;j++)
                {
                    for (int l = 0; l < count; l++)
                    {
                        ii = l + e;
                        if (!(ii < count))
                        {
                            ii -= count;
                        }

                        if((IsInSeg(randomNum[l],(double)i / k,(double)(i + 1) / k) 
                            && (IsInSeg(randomNum[ii],(double)j / k,(double)(j + 1) / k))))
                        {
                            frequence[i, j]++;
                        }
                    }
                }
            }

            for (int i = 0; i < k; i++)
            {
                for(int j=0;j<k;j++)
                {
                    frequencei[i] += frequence[i, j];
                }
            }

            for (int j = 0; j < k; j++)
            {
                for (int i = 0; i < k; i++)
                {
                    frequencej[j] += frequence[i, j];
                }
            }

            for (int i = 0; i < k; i++)
            {
                for (int j = 0; j < k; j++)
                {
                    C_ += Math.Pow((frequence[i, j] - frequencei[i] * frequencej[j]), 2) / ((double)frequencei[i] * frequencej[j] / count);
                }
            }

                if (C_ < GetBelieveValue((int)(believe * 100)))
                {
                    return true;
                }
                else
                {
                    return false;
                }
            
        }

        /// <summary>
        /// 判断随机数是否在区间内
        /// </summary>
        /// <param name="randomNum"></param>
        /// <param name="segLowerBound"></param>
        /// <param name="segUpperBound"></param>
        /// <returns></returns>
        private bool IsInSeg(double randomNum, double segLowerBound,double segUpperBound)
        {
            if ((randomNum >= segLowerBound )&& (randomNum < segUpperBound))
            {
                return true;
            }
            else
            {
                return false;
            }
        }

        /// <summary>
        /// 得到置信度对应的值
        /// </summary>
        /// <param name="believe"></param>
        /// <returns></returns>
        private double GetBelieveValue(int believe)
        {
            switch (believe)
            {
                case 5:
                    return 16.919;
                default:
                    return 0.0;
            }
        }
    }
}
