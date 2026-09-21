using System;
using System.Collections.Generic;
using System.Text;

namespace Random
{
    public class SheXuan
    {
        public SheXuan(int a,int x0,int c,int m,int n,int k,int e)
        {
            m_a = a;
            m_x0 = x0;
            m_c = c;
            m_m = m;
            m_n = n;
            m_k = k;
            m_e = e;

            m_tmpX = m_x0;

            TestXianxin();
            TestShequ();
        }

        private int m_a, m_x0, m_c, m_m, m_n, m_k, m_e;
        private int m_tmpX;
        //线性同余法产生随机数
        private List<double> m_lstXianxin;

        private List<double> m_lstShequ;
        //随机数
        public List<double> Random
        {
            get
            {
                return m_lstShequ;
            }
        }

        private double m_uniformity;
        //均匀性
        public double Uniformity
        {
            get
            {
                return m_uniformity;
            }
        }

        private double m_independency;
        //独立性
        public double Independency
        {
            get
            {
                return m_independency;
            }
        }

        private double m_shequXiaolv;
        public double ShequXiaolv
        {
            get
            {
                return m_shequXiaolv;
            }
        }

        private double m_lilunXiaolv;
        public double LilunXiaolv
        {
            get { return m_lilunXiaolv; }
        }

        private double GetNextRandom()
        {
            long tmp = m_a * m_tmpX + m_c;
            m_tmpX = Convert.ToInt32(tmp % m_m);
            double x = (double)m_tmpX / m_m;
            return x;
        }

        #region 检验线性同余法

        /// <summary>
        /// 检验线性同余法
        /// </summary>
        private void TestXianxin()
        {
            m_lstXianxin = new List<double>(100);
            for (int i = 0; i < 100; i++)
            {
                m_lstXianxin.Add(GetNextRandom());
            }
            CheckUniformity();
            CheckIndependency();
        }

        /// <summary>
        /// 均匀性检验
        /// </summary>
        private void CheckUniformity()
        {

            int[] arrSect = new int[m_n];
            for (int i = 0; i < arrSect.Length; i++)
            {
                arrSect[i] = 0;
            }
            foreach (double random in m_lstXianxin)
            {
                arrSect[GetIndex(random,m_n)]++;
            }

            int realUniformity = arrSect.Length / m_n;

            m_uniformity = 0;

            for (int j = 0; j < arrSect.Length; j++)
            {
                int tmp = arrSect[j] - realUniformity;
                m_uniformity += (double)tmp * tmp / realUniformity;
            }

        }

        /// <summary>
        /// 求区间
        /// </summary>
        private int GetIndex(double random,int num)
        {
            return Convert.ToInt32(Math.Floor(random * num));
        }

        /// <summary>
        /// 独立性检验
        /// </summary>
        private void CheckIndependency()
        {
            int sk = Convert.ToInt32(Math.Sqrt((double)m_k));
            int[,] vertexSect = new int[sk,sk];
            for (int i = 0; i < sk; i++)
            {
                for (int j = 0; j < sk; j++)
                {
                    vertexSect[i, j] = 0;
                }
            }
            for (int k = 0; k < m_lstXianxin.Count;k++)
            {
                double tmp = m_lstXianxin[k];
                double tmp1 = m_lstXianxin[(k + m_e) % m_lstXianxin.Count];
                vertexSect[GetIndex(tmp, sk), GetIndex(tmp1, sk)]++;
            }

            int[] arrSectV = new int[sk];
            int[] arrSectH = new int[sk];

            for (int i = 0; i < sk; i++)
            {
                arrSectH[i] = 0;
                arrSectV[i] = 0;
            }

            for (int i = 0; i < sk; i++)
            {
                for (int j = 0; j < sk; j++)
                {
                    arrSectH[i] += vertexSect[i, j];
                    arrSectV[j] += vertexSect[i, j];
                }
            }

            m_independency = 0;

            for (int i = 0; i < sk; i++)
            {
                for (int j = 0; j < sk; j++)
                {
                    double tmp = (double)arrSectH[i] * arrSectV[j] / m_lstXianxin.Count;
                    double tmp1 = vertexSect[i, j] - tmp;
                    tmp1 =tmp1*tmp1;
                    tmp1 = tmp1/tmp;
                    m_independency += tmp1;
                }
            }
        }

        #endregion

        #region 检验舍取法

        /// <summary>
        /// 测试舍选法
        /// </summary>
        private void TestShequ()
        {
            double maxValue = Func(0);
            m_lstShequ = new List<double>(100);

            int failCount = 0;
            int count = 0;
            while (count < 100)
            {
                double r1 = GetNextRandom();
                double r2 = GetNextRandom();

                double x = r1;
                double value = Func(x);
                if (maxValue * r2 <= value)
                {
                    count++;
                    m_lstShequ.Add(x);
                }
                else
                {
                    failCount += 2;
                }
            }
            m_shequXiaolv = (double)100 / (100+failCount);
            m_lilunXiaolv = 1 / maxValue;
        }

        /// <summary>
        /// 舍选法概率密度函数
        /// </summary>
        /// <param name="x"></param>
        /// <returns></returns>
        private double Func(double x)
        {
            double result = 0;
            result = x*x;
            result = 1 - result;
            result = Math.Sqrt(result);
            result = (Math.PI/4 + 2 * Math.Sqrt(3) * result / 3) * 12 / (Math.PI * (3 + 2 * Math.Sqrt(3)));
            return result;
        }

        #endregion
    }
}
