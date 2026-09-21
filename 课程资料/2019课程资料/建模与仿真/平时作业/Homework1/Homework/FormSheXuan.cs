using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using MathLibrary;
using System.IO;
using DevComponents.DotNetBar;
using DevComponents.DotNetBar.Controls;

namespace Homework
{
    public partial class FormSheXuan : DevComponents.DotNetBar.Office2007Form
    {
        double sega = 0.0;
        double segb = 1.0;
        double Maxfx;
        int drop ;
        bool AvgCheck=false;
        bool IndeptCheck = false;
        MyMath myMath;
        double[] randomNumfx = new double[100];

        public FormSheXuan()
        {
            InitializeComponent();
        }

        //产生随机数
        private void btnGenRandomNum_Click(object sender, EventArgs e)
        {
            double a,X0,c,M;
            double R1, R2;
            double x;

            if (!IsTextBoxEmpty(grpPnlGenRandomNum))
            {
                a = Convert.ToDouble(txta.Text.Trim());
                X0 = Convert.ToDouble(txtX0.Text.Trim());
                c = Convert.ToDouble(txtc.Text.Trim());
                M = Convert.ToDouble(txtM.Text.Trim());
            }
            else
            {
                return;
            }

            myMath = new MyMath(a, X0, c, M);
            Maxfx = myMath.Computefx(0);
            drop = 0;

            for (int i = 0; i < 100; )
            {
                //产生两个服从[0,1]均与分布的随机数R1，R2
                R1 = myMath.GenRandomNumBetween01();
                R2 = myMath.GenRandomNumBetween01();

                x = sega + (segb - sega) * R1;

                if (!(Maxfx * R2 > myMath.Computefx(x)))
                {
                    randomNumfx[i++] = x;
                }
                else
                {
                    drop += 2;
                }
            }

            //显示服从密度函数fx的100个随机数
            StringBuilder sb = new StringBuilder();
            for(int i=0;i<100;i++)
            {
                sb.Append(string.Format("{0}\t",randomNumfx[i])); 
            }
            txtRandomNum.Text = sb.ToString();

        }

        //计算理论舍选效率
        private void btnTheory_Click(object sender, EventArgs e)
        {
            //计算理论舍选效率
            double theoryFreq=1 / (Maxfx * (segb - sega));
            txtTheory.Text=theoryFreq.ToString();
        }

        //计算实际舍选效率
        private void btnActual_Click(object sender, EventArgs e)
        {
            //计算实际舍选效率
            double actualFreq = (double)100 / (100 + drop);
            txtActual.Text=actualFreq.ToString();
        }

        //均匀性检验
        private void btnAvgCheck_Click(object sender, EventArgs e)
        {
            int segCounts;

            if (!IsTextBoxEmpty(grpPnlAvgCheck))
            {
                segCounts = Convert.ToInt32(txtSegCounts.Text.Trim());
            }
            else
            {
                return;
            }

            if (txtSegCounts.Text.Trim() != string.Empty)
            {
                //均匀性检验
                AvgCheck = myMath.AvgCheck(segCounts, randomNumfx, 0.05);

                if (AvgCheck)
                {
                    txtAvgResult.Text = "均匀性上是95%可信";
                }
                else
                {
                    txtAvgResult.Text = "均匀性上不是95%可信";
                }
            }
            else
            {
                MessageBox.Show("请先产生随机数");
            }



        }

        //独立性检验
        private void btnIndeptCheck_Click(object sender, EventArgs e)
        {
            int cellCounts;
            int ee;

            if (!IsTextBoxEmpty(grpPnlIndeptCheck))
            {
                cellCounts = Convert.ToInt32(txtCellCounts.Text.Trim());
                ee = Convert.ToInt32(txte.Text.Trim());
            }
            else
            {
                return;
            }
                    

            if (txtRandomNum.Text!=string.Empty)
            {
                //独立性检验
                IndeptCheck = myMath.IndeptCheck(cellCounts, ee, randomNumfx, 0.05);

                if (AvgCheck)
                {
                    txtIndeptCheckResult.Text = "独立性上是95%可信";
                }
                else
                {
                    txtIndeptCheckResult.Text = "独立性上是95%可信";
                }
            }
            else
            {
                MessageBox.Show("请先产生随机数");
            }

        }

        //保存产生的随机数
        private void btnSaveRandomNum_Click(object sender, EventArgs e)
        {
            //记录保存对话框保存的文件路径
            string textResultPath;

            // 建立 SaveFileDialog 对象。
            SaveFileDialog mySaveFileDialog = new SaveFileDialog();

            // 设定 OpenFileDialog 对象的各个属性。
            mySaveFileDialog.DefaultExt = "txt";
            mySaveFileDialog.Filter = "文本文件 (*.TXT)|*.TXT|所有文件 (*.*)|*.*";
            mySaveFileDialog.Title = "保存产生的随机数";
            mySaveFileDialog.RestoreDirectory = true;
            mySaveFileDialog.InitialDirectory = @"C:\";

            if (txtRandomNum.Text!=string.Empty )
            {
                // 将使用者所选取的文本文件的完整路径显示于 txtFileName 文本框中。
                if (mySaveFileDialog.ShowDialog() == DialogResult.OK)
                {
                    textResultPath = mySaveFileDialog.FileName;
                    try
                    {
                        // 使用 File 类的 CreateText 方法来建立一个文本文件并取得其 StreamWriter 对象。
                        using (StreamWriter sw = File.CreateText(textResultPath))
                        {
                            sw.WriteLine("线性同余法产生的（0，1）均匀随机数如下：");

                            // 透过 StreamWriter 对象将数据写入新建立的文本文件。
                            for (int i = 0; i < randomNumfx.GetLength(0); i++)
                            {
                                sw.WriteLine(randomNumfx[i]);
                            }

                            sw.Flush();
                        }
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show(
                        "文件无法建立、写入或读取。" + Environment.NewLine +
                        "请确认文件名称是否正确，" +
                        "以及您是否拥有建立、写入或读取权限。" +
                        Environment.NewLine + Environment.NewLine + "异常：" + ex.Message);
                    }
                }
            }
            else
            {
                return;
            }
        }

        //判断设置文本框是否为空
        private bool IsTextBoxEmpty(GroupPanel grpPnl)
        {
            bool isEmpty = false;
            TextBoxX txt;

            foreach (Control ctrl in grpPnl.Controls)
            {
                if (ctrl is TextBoxX)
                {
                    txt = ctrl as TextBoxX;

                    if (!txt.ReadOnly)
                    {
                        if (txt.Text.Trim() == string.Empty)
                        {
                            bltpError.SetBalloonText(txt, "不能为空！");
                            bltpError.ShowBalloon(txt);
                            isEmpty = true;
                            break;
                        }
                    }
                    else
                    {
                        continue;
                    }
                }
                else
                {
                    continue;
                }
            }

            return isEmpty;
        }

        private bool IsTextBoxEmpty(TabControlPanel tbCtrlPnl)
        {
            bool isEmpty = false;
            TextBoxX txt;

            foreach (Control ctrl in tbCtrlPnl.Controls)
            {
                if (ctrl is TextBoxX)
                {
                    txt = ctrl as TextBoxX;

                    if (!txt.ReadOnly)
                    {
                        if (txt.Text.Trim() == string.Empty)
                        {
                            bltpError.SetBalloonText(txt, "不能为空！");
                            bltpError.ShowBalloon(txt);
                            isEmpty = true;
                            break;
                        }
                    }
                    else
                    {
                        continue;
                    }
                }
                else
                {
                    continue;
                }
            }

            return isEmpty;
        }
    }
}