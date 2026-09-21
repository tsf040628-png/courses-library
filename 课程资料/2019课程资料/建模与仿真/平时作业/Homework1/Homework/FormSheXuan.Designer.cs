namespace Homework
{
    partial class FormSheXuan
    {
        /// <summary>
        /// 必需的设计器变量。
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// 清理所有正在使用的资源。
        /// </summary>
        /// <param name="disposing">如果应释放托管资源，为 true；否则为 false。</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows 窗体设计器生成的代码

        /// <summary>
        /// 设计器支持所需的方法 - 不要
        /// 使用代码编辑器修改此方法的内容。
        /// </summary>
        private void InitializeComponent()
        {
            this.components = new System.ComponentModel.Container();
            this.tabControl1 = new DevComponents.DotNetBar.TabControl();
            this.tbCtrlPnlIndeptCheck = new DevComponents.DotNetBar.TabControlPanel();
            this.grpPnlIndeptCheck = new DevComponents.DotNetBar.Controls.GroupPanel();
            this.txtIndeptCheckResult = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.labelX9 = new DevComponents.DotNetBar.LabelX();
            this.btnIndeptCheck = new DevComponents.DotNetBar.ButtonX();
            this.txte = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.labelX8 = new DevComponents.DotNetBar.LabelX();
            this.txtCellCounts = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.labelX7 = new DevComponents.DotNetBar.LabelX();
            this.tabItem4 = new DevComponents.DotNetBar.TabItem(this.components);
            this.tbCtrlPnlGenRandomNum = new DevComponents.DotNetBar.TabControlPanel();
            this.grpPnlGenRandomNum = new DevComponents.DotNetBar.Controls.GroupPanel();
            this.txtM = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.txtc = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.txtX0 = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.txta = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.labelX4 = new DevComponents.DotNetBar.LabelX();
            this.labelX3 = new DevComponents.DotNetBar.LabelX();
            this.labelX2 = new DevComponents.DotNetBar.LabelX();
            this.labelX1 = new DevComponents.DotNetBar.LabelX();
            this.btnSaveRandomNum = new DevComponents.DotNetBar.ButtonX();
            this.btnGenRandomNum = new DevComponents.DotNetBar.ButtonX();
            this.tabItem1 = new DevComponents.DotNetBar.TabItem(this.components);
            this.tbCtrlPnlAvgCheck = new DevComponents.DotNetBar.TabControlPanel();
            this.grpPnlAvgCheck = new DevComponents.DotNetBar.Controls.GroupPanel();
            this.btnAvgCheck = new DevComponents.DotNetBar.ButtonX();
            this.txtAvgResult = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.txtSegCounts = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.labelX6 = new DevComponents.DotNetBar.LabelX();
            this.labelX5 = new DevComponents.DotNetBar.LabelX();
            this.tabItem3 = new DevComponents.DotNetBar.TabItem(this.components);
            this.tbCtrlPnlFreqCompare = new DevComponents.DotNetBar.TabControlPanel();
            this.txtActual = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.txtTheory = new DevComponents.DotNetBar.Controls.TextBoxX();
            this.btnActual = new DevComponents.DotNetBar.ButtonX();
            this.btnTheory = new DevComponents.DotNetBar.ButtonX();
            this.tabItem2 = new DevComponents.DotNetBar.TabItem(this.components);
            this.groupPanel1 = new DevComponents.DotNetBar.Controls.GroupPanel();
            this.txtRandomNum = new System.Windows.Forms.TextBox();
            this.bltpError = new DevComponents.DotNetBar.BalloonTip();
            ((System.ComponentModel.ISupportInitialize)(this.tabControl1)).BeginInit();
            this.tabControl1.SuspendLayout();
            this.tbCtrlPnlIndeptCheck.SuspendLayout();
            this.grpPnlIndeptCheck.SuspendLayout();
            this.tbCtrlPnlGenRandomNum.SuspendLayout();
            this.grpPnlGenRandomNum.SuspendLayout();
            this.tbCtrlPnlAvgCheck.SuspendLayout();
            this.grpPnlAvgCheck.SuspendLayout();
            this.tbCtrlPnlFreqCompare.SuspendLayout();
            this.groupPanel1.SuspendLayout();
            this.SuspendLayout();
            // 
            // tabControl1
            // 
            this.tabControl1.CanReorderTabs = true;
            this.tabControl1.Controls.Add(this.tbCtrlPnlIndeptCheck);
            this.tabControl1.Controls.Add(this.tbCtrlPnlAvgCheck);
            this.tabControl1.Controls.Add(this.tbCtrlPnlGenRandomNum);
            this.tabControl1.Controls.Add(this.tbCtrlPnlFreqCompare);
            this.tabControl1.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.tabControl1.Location = new System.Drawing.Point(0, 194);
            this.tabControl1.Name = "tabControl1";
            this.tabControl1.SelectedTabFont = new System.Drawing.Font("Microsoft Sans Serif", 8.25F, System.Drawing.FontStyle.Bold);
            this.tabControl1.SelectedTabIndex = 0;
            this.tabControl1.Size = new System.Drawing.Size(497, 181);
            this.tabControl1.TabIndex = 0;
            this.tabControl1.TabLayoutType = DevComponents.DotNetBar.eTabLayoutType.FixedWithNavigationBox;
            this.tabControl1.Tabs.Add(this.tabItem1);
            this.tabControl1.Tabs.Add(this.tabItem3);
            this.tabControl1.Tabs.Add(this.tabItem4);
            this.tabControl1.Tabs.Add(this.tabItem2);
            this.tabControl1.Text = "tabControl1";
            // 
            // tbCtrlPnlIndeptCheck
            // 
            this.tbCtrlPnlIndeptCheck.Controls.Add(this.grpPnlIndeptCheck);
            this.tbCtrlPnlIndeptCheck.Dock = System.Windows.Forms.DockStyle.Fill;
            this.tbCtrlPnlIndeptCheck.Location = new System.Drawing.Point(0, 26);
            this.tbCtrlPnlIndeptCheck.Name = "tbCtrlPnlIndeptCheck";
            this.tbCtrlPnlIndeptCheck.Padding = new System.Windows.Forms.Padding(1);
            this.tbCtrlPnlIndeptCheck.Size = new System.Drawing.Size(497, 155);
            this.tbCtrlPnlIndeptCheck.Style.BackColor1.Color = System.Drawing.Color.FromArgb(((int)(((byte)(142)))), ((int)(((byte)(179)))), ((int)(((byte)(231)))));
            this.tbCtrlPnlIndeptCheck.Style.BackColor2.Color = System.Drawing.Color.FromArgb(((int)(((byte)(223)))), ((int)(((byte)(237)))), ((int)(((byte)(254)))));
            this.tbCtrlPnlIndeptCheck.Style.Border = DevComponents.DotNetBar.eBorderType.SingleLine;
            this.tbCtrlPnlIndeptCheck.Style.BorderColor.Color = System.Drawing.Color.FromArgb(((int)(((byte)(59)))), ((int)(((byte)(97)))), ((int)(((byte)(156)))));
            this.tbCtrlPnlIndeptCheck.Style.BorderSide = ((DevComponents.DotNetBar.eBorderSide)(((DevComponents.DotNetBar.eBorderSide.Left | DevComponents.DotNetBar.eBorderSide.Right)
                        | DevComponents.DotNetBar.eBorderSide.Bottom)));
            this.tbCtrlPnlIndeptCheck.Style.GradientAngle = 90;
            this.tbCtrlPnlIndeptCheck.TabIndex = 4;
            this.tbCtrlPnlIndeptCheck.TabItem = this.tabItem4;
            // 
            // grpPnlIndeptCheck
            // 
            this.grpPnlIndeptCheck.CanvasColor = System.Drawing.SystemColors.Control;
            this.grpPnlIndeptCheck.ColorSchemeStyle = DevComponents.DotNetBar.eDotNetBarStyle.Office2007;
            this.grpPnlIndeptCheck.Controls.Add(this.txtIndeptCheckResult);
            this.grpPnlIndeptCheck.Controls.Add(this.labelX9);
            this.grpPnlIndeptCheck.Controls.Add(this.btnIndeptCheck);
            this.grpPnlIndeptCheck.Controls.Add(this.txte);
            this.grpPnlIndeptCheck.Controls.Add(this.labelX8);
            this.grpPnlIndeptCheck.Controls.Add(this.txtCellCounts);
            this.grpPnlIndeptCheck.Controls.Add(this.labelX7);
            this.grpPnlIndeptCheck.Dock = System.Windows.Forms.DockStyle.Fill;
            this.grpPnlIndeptCheck.Location = new System.Drawing.Point(1, 1);
            this.grpPnlIndeptCheck.Name = "grpPnlIndeptCheck";
            this.grpPnlIndeptCheck.Size = new System.Drawing.Size(495, 153);
            // 
            // 
            // 
            this.grpPnlIndeptCheck.Style.BackColor2SchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground2;
            this.grpPnlIndeptCheck.Style.BackColorGradientAngle = 90;
            this.grpPnlIndeptCheck.Style.BackColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground;
            this.grpPnlIndeptCheck.Style.BorderBottom = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlIndeptCheck.Style.BorderBottomWidth = 1;
            this.grpPnlIndeptCheck.Style.BorderColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBorder;
            this.grpPnlIndeptCheck.Style.BorderLeft = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlIndeptCheck.Style.BorderLeftWidth = 1;
            this.grpPnlIndeptCheck.Style.BorderRight = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlIndeptCheck.Style.BorderRightWidth = 1;
            this.grpPnlIndeptCheck.Style.BorderTop = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlIndeptCheck.Style.BorderTopWidth = 1;
            this.grpPnlIndeptCheck.Style.CornerDiameter = 4;
            this.grpPnlIndeptCheck.Style.CornerType = DevComponents.DotNetBar.eCornerType.Rounded;
            this.grpPnlIndeptCheck.Style.TextAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Center;
            this.grpPnlIndeptCheck.Style.TextColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelText;
            this.grpPnlIndeptCheck.Style.TextLineAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Near;
            this.grpPnlIndeptCheck.TabIndex = 0;
            this.grpPnlIndeptCheck.Text = "联立表检验";
            // 
            // txtIndeptCheckResult
            // 
            // 
            // 
            // 
            this.txtIndeptCheckResult.Border.Class = "TextBoxBorder";
            this.txtIndeptCheckResult.Location = new System.Drawing.Point(123, 103);
            this.txtIndeptCheckResult.Name = "txtIndeptCheckResult";
            this.txtIndeptCheckResult.ReadOnly = true;
            this.txtIndeptCheckResult.Size = new System.Drawing.Size(214, 20);
            this.txtIndeptCheckResult.TabIndex = 6;
            // 
            // labelX9
            // 
            this.labelX9.Location = new System.Drawing.Point(4, 100);
            this.labelX9.Name = "labelX9";
            this.labelX9.Size = new System.Drawing.Size(113, 23);
            this.labelX9.TabIndex = 5;
            this.labelX9.Text = "联立表检验结果";
            // 
            // btnIndeptCheck
            // 
            this.btnIndeptCheck.AccessibleRole = System.Windows.Forms.AccessibleRole.PushButton;
            this.btnIndeptCheck.Location = new System.Drawing.Point(386, 4);
            this.btnIndeptCheck.Name = "btnIndeptCheck";
            this.btnIndeptCheck.Size = new System.Drawing.Size(95, 119);
            this.btnIndeptCheck.TabIndex = 4;
            this.btnIndeptCheck.Text = "联立表检验";
            this.btnIndeptCheck.Click += new System.EventHandler(this.btnIndeptCheck_Click);
            // 
            // txte
            // 
            // 
            // 
            // 
            this.txte.Border.Class = "TextBoxBorder";
            this.txte.Location = new System.Drawing.Point(123, 62);
            this.txte.Name = "txte";
            this.txte.Size = new System.Drawing.Size(210, 20);
            this.txte.TabIndex = 3;
            this.txte.Text = "5";
            // 
            // labelX8
            // 
            this.labelX8.Location = new System.Drawing.Point(4, 60);
            this.labelX8.Name = "labelX8";
            this.labelX8.Size = new System.Drawing.Size(113, 23);
            this.labelX8.TabIndex = 2;
            this.labelX8.Text = "设置ｅ";
            // 
            // txtCellCounts
            // 
            // 
            // 
            // 
            this.txtCellCounts.Border.Class = "TextBoxBorder";
            this.txtCellCounts.Location = new System.Drawing.Point(123, 4);
            this.txtCellCounts.Name = "txtCellCounts";
            this.txtCellCounts.Size = new System.Drawing.Size(210, 34);
            this.txtCellCounts.TabIndex = 1;
            this.txtCellCounts.Text = "16";
            // 
            // labelX7
            // 
            this.labelX7.Location = new System.Drawing.Point(4, 4);
            this.labelX7.Name = "labelX7";
            this.labelX7.Size = new System.Drawing.Size(113, 34);
            this.labelX7.TabIndex = 0;
            this.labelX7.Text = "设置正方形表\r\n单元个数ｋ平方\r\n";
            // 
            // tabItem4
            // 
            this.tabItem4.AttachedControl = this.tbCtrlPnlIndeptCheck;
            this.tabItem4.Name = "tabItem4";
            this.tabItem4.Text = "独立性检验";
            // 
            // tbCtrlPnlGenRandomNum
            // 
            this.tbCtrlPnlGenRandomNum.Controls.Add(this.grpPnlGenRandomNum);
            this.tbCtrlPnlGenRandomNum.Controls.Add(this.btnSaveRandomNum);
            this.tbCtrlPnlGenRandomNum.Controls.Add(this.btnGenRandomNum);
            this.tbCtrlPnlGenRandomNum.Dock = System.Windows.Forms.DockStyle.Fill;
            this.tbCtrlPnlGenRandomNum.Location = new System.Drawing.Point(0, 26);
            this.tbCtrlPnlGenRandomNum.Name = "tbCtrlPnlGenRandomNum";
            this.tbCtrlPnlGenRandomNum.Padding = new System.Windows.Forms.Padding(1);
            this.tbCtrlPnlGenRandomNum.Size = new System.Drawing.Size(497, 155);
            this.tbCtrlPnlGenRandomNum.Style.BackColor1.Color = System.Drawing.Color.FromArgb(((int)(((byte)(142)))), ((int)(((byte)(179)))), ((int)(((byte)(231)))));
            this.tbCtrlPnlGenRandomNum.Style.BackColor2.Color = System.Drawing.Color.FromArgb(((int)(((byte)(223)))), ((int)(((byte)(237)))), ((int)(((byte)(254)))));
            this.tbCtrlPnlGenRandomNum.Style.Border = DevComponents.DotNetBar.eBorderType.SingleLine;
            this.tbCtrlPnlGenRandomNum.Style.BorderColor.Color = System.Drawing.Color.FromArgb(((int)(((byte)(59)))), ((int)(((byte)(97)))), ((int)(((byte)(156)))));
            this.tbCtrlPnlGenRandomNum.Style.BorderSide = ((DevComponents.DotNetBar.eBorderSide)(((DevComponents.DotNetBar.eBorderSide.Left | DevComponents.DotNetBar.eBorderSide.Right)
                        | DevComponents.DotNetBar.eBorderSide.Bottom)));
            this.tbCtrlPnlGenRandomNum.Style.GradientAngle = 90;
            this.tbCtrlPnlGenRandomNum.TabIndex = 1;
            this.tbCtrlPnlGenRandomNum.TabItem = this.tabItem1;
            // 
            // grpPnlGenRandomNum
            // 
            this.grpPnlGenRandomNum.CanvasColor = System.Drawing.SystemColors.Control;
            this.grpPnlGenRandomNum.ColorSchemeStyle = DevComponents.DotNetBar.eDotNetBarStyle.Office2007;
            this.grpPnlGenRandomNum.Controls.Add(this.txtM);
            this.grpPnlGenRandomNum.Controls.Add(this.txtc);
            this.grpPnlGenRandomNum.Controls.Add(this.txtX0);
            this.grpPnlGenRandomNum.Controls.Add(this.txta);
            this.grpPnlGenRandomNum.Controls.Add(this.labelX4);
            this.grpPnlGenRandomNum.Controls.Add(this.labelX3);
            this.grpPnlGenRandomNum.Controls.Add(this.labelX2);
            this.grpPnlGenRandomNum.Controls.Add(this.labelX1);
            this.grpPnlGenRandomNum.Dock = System.Windows.Forms.DockStyle.Left;
            this.grpPnlGenRandomNum.Location = new System.Drawing.Point(1, 1);
            this.grpPnlGenRandomNum.Name = "grpPnlGenRandomNum";
            this.grpPnlGenRandomNum.Size = new System.Drawing.Size(339, 153);
            // 
            // 
            // 
            this.grpPnlGenRandomNum.Style.BackColor2SchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground2;
            this.grpPnlGenRandomNum.Style.BackColorGradientAngle = 90;
            this.grpPnlGenRandomNum.Style.BackColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground;
            this.grpPnlGenRandomNum.Style.BorderBottom = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlGenRandomNum.Style.BorderBottomWidth = 1;
            this.grpPnlGenRandomNum.Style.BorderColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBorder;
            this.grpPnlGenRandomNum.Style.BorderLeft = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlGenRandomNum.Style.BorderLeftWidth = 1;
            this.grpPnlGenRandomNum.Style.BorderRight = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlGenRandomNum.Style.BorderRightWidth = 1;
            this.grpPnlGenRandomNum.Style.BorderTop = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlGenRandomNum.Style.BorderTopWidth = 1;
            this.grpPnlGenRandomNum.Style.CornerDiameter = 4;
            this.grpPnlGenRandomNum.Style.CornerType = DevComponents.DotNetBar.eCornerType.Rounded;
            this.grpPnlGenRandomNum.Style.TextAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Center;
            this.grpPnlGenRandomNum.Style.TextColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelText;
            this.grpPnlGenRandomNum.Style.TextLineAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Near;
            this.grpPnlGenRandomNum.TabIndex = 2;
            this.grpPnlGenRandomNum.Text = "设置参数";
            // 
            // txtM
            // 
            // 
            // 
            // 
            this.txtM.Border.Class = "TextBoxBorder";
            this.txtM.Location = new System.Drawing.Point(102, 103);
            this.txtM.Name = "txtM";
            this.txtM.Size = new System.Drawing.Size(207, 20);
            this.txtM.TabIndex = 1;
            this.txtM.Text = "1024";
            // 
            // txtc
            // 
            // 
            // 
            // 
            this.txtc.Border.Class = "TextBoxBorder";
            this.txtc.Location = new System.Drawing.Point(101, 70);
            this.txtc.Name = "txtc";
            this.txtc.Size = new System.Drawing.Size(207, 20);
            this.txtc.TabIndex = 1;
            this.txtc.Text = "0";
            // 
            // txtX0
            // 
            // 
            // 
            // 
            this.txtX0.Border.Class = "TextBoxBorder";
            this.txtX0.Location = new System.Drawing.Point(102, 36);
            this.txtX0.Name = "txtX0";
            this.txtX0.Size = new System.Drawing.Size(207, 20);
            this.txtX0.TabIndex = 1;
            this.txtX0.Text = "1";
            // 
            // txta
            // 
            // 
            // 
            // 
            this.txta.Border.Class = "TextBoxBorder";
            this.txta.Location = new System.Drawing.Point(102, 4);
            this.txta.Name = "txta";
            this.txta.Size = new System.Drawing.Size(207, 20);
            this.txta.TabIndex = 1;
            this.txta.Text = "1021";
            // 
            // labelX4
            // 
            this.labelX4.Location = new System.Drawing.Point(3, 100);
            this.labelX4.Name = "labelX4";
            this.labelX4.Size = new System.Drawing.Size(75, 23);
            this.labelX4.TabIndex = 0;
            this.labelX4.Text = "设置M";
            // 
            // labelX3
            // 
            this.labelX3.Location = new System.Drawing.Point(3, 70);
            this.labelX3.Name = "labelX3";
            this.labelX3.Size = new System.Drawing.Size(75, 23);
            this.labelX3.TabIndex = 0;
            this.labelX3.Text = "设置C";
            // 
            // labelX2
            // 
            this.labelX2.Location = new System.Drawing.Point(4, 33);
            this.labelX2.Name = "labelX2";
            this.labelX2.Size = new System.Drawing.Size(75, 23);
            this.labelX2.TabIndex = 0;
            this.labelX2.Text = "设置种子X0";
            // 
            // labelX1
            // 
            this.labelX1.Location = new System.Drawing.Point(4, 4);
            this.labelX1.Name = "labelX1";
            this.labelX1.Size = new System.Drawing.Size(75, 23);
            this.labelX1.TabIndex = 0;
            this.labelX1.Text = "设置乘子ａ";
            // 
            // btnSaveRandomNum
            // 
            this.btnSaveRandomNum.AccessibleRole = System.Windows.Forms.AccessibleRole.PushButton;
            this.btnSaveRandomNum.Location = new System.Drawing.Point(389, 74);
            this.btnSaveRandomNum.Name = "btnSaveRandomNum";
            this.btnSaveRandomNum.Size = new System.Drawing.Size(75, 41);
            this.btnSaveRandomNum.TabIndex = 1;
            this.btnSaveRandomNum.Text = "保存随机数";
            this.btnSaveRandomNum.Click += new System.EventHandler(this.btnSaveRandomNum_Click);
            // 
            // btnGenRandomNum
            // 
            this.btnGenRandomNum.AccessibleRole = System.Windows.Forms.AccessibleRole.PushButton;
            this.btnGenRandomNum.Location = new System.Drawing.Point(389, 24);
            this.btnGenRandomNum.Name = "btnGenRandomNum";
            this.btnGenRandomNum.Size = new System.Drawing.Size(75, 41);
            this.btnGenRandomNum.TabIndex = 1;
            this.btnGenRandomNum.Text = "产生随机数";
            this.btnGenRandomNum.Click += new System.EventHandler(this.btnGenRandomNum_Click);
            // 
            // tabItem1
            // 
            this.tabItem1.AttachedControl = this.tbCtrlPnlGenRandomNum;
            this.tabItem1.Name = "tabItem1";
            this.tabItem1.Text = "随机数产生";
            // 
            // tbCtrlPnlAvgCheck
            // 
            this.tbCtrlPnlAvgCheck.Controls.Add(this.grpPnlAvgCheck);
            this.tbCtrlPnlAvgCheck.Dock = System.Windows.Forms.DockStyle.Fill;
            this.tbCtrlPnlAvgCheck.Location = new System.Drawing.Point(0, 26);
            this.tbCtrlPnlAvgCheck.Name = "tbCtrlPnlAvgCheck";
            this.tbCtrlPnlAvgCheck.Padding = new System.Windows.Forms.Padding(1);
            this.tbCtrlPnlAvgCheck.Size = new System.Drawing.Size(497, 155);
            this.tbCtrlPnlAvgCheck.Style.BackColor1.Color = System.Drawing.Color.FromArgb(((int)(((byte)(142)))), ((int)(((byte)(179)))), ((int)(((byte)(231)))));
            this.tbCtrlPnlAvgCheck.Style.BackColor2.Color = System.Drawing.Color.FromArgb(((int)(((byte)(223)))), ((int)(((byte)(237)))), ((int)(((byte)(254)))));
            this.tbCtrlPnlAvgCheck.Style.Border = DevComponents.DotNetBar.eBorderType.SingleLine;
            this.tbCtrlPnlAvgCheck.Style.BorderColor.Color = System.Drawing.Color.FromArgb(((int)(((byte)(59)))), ((int)(((byte)(97)))), ((int)(((byte)(156)))));
            this.tbCtrlPnlAvgCheck.Style.BorderSide = ((DevComponents.DotNetBar.eBorderSide)(((DevComponents.DotNetBar.eBorderSide.Left | DevComponents.DotNetBar.eBorderSide.Right)
                        | DevComponents.DotNetBar.eBorderSide.Bottom)));
            this.tbCtrlPnlAvgCheck.Style.GradientAngle = 90;
            this.tbCtrlPnlAvgCheck.TabIndex = 3;
            this.tbCtrlPnlAvgCheck.TabItem = this.tabItem3;
            // 
            // grpPnlAvgCheck
            // 
            this.grpPnlAvgCheck.CanvasColor = System.Drawing.SystemColors.Control;
            this.grpPnlAvgCheck.ColorSchemeStyle = DevComponents.DotNetBar.eDotNetBarStyle.Office2007;
            this.grpPnlAvgCheck.Controls.Add(this.btnAvgCheck);
            this.grpPnlAvgCheck.Controls.Add(this.txtAvgResult);
            this.grpPnlAvgCheck.Controls.Add(this.txtSegCounts);
            this.grpPnlAvgCheck.Controls.Add(this.labelX6);
            this.grpPnlAvgCheck.Controls.Add(this.labelX5);
            this.grpPnlAvgCheck.Dock = System.Windows.Forms.DockStyle.Fill;
            this.grpPnlAvgCheck.Location = new System.Drawing.Point(1, 1);
            this.grpPnlAvgCheck.Name = "grpPnlAvgCheck";
            this.grpPnlAvgCheck.Size = new System.Drawing.Size(495, 153);
            // 
            // 
            // 
            this.grpPnlAvgCheck.Style.BackColor2SchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground2;
            this.grpPnlAvgCheck.Style.BackColorGradientAngle = 90;
            this.grpPnlAvgCheck.Style.BackColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground;
            this.grpPnlAvgCheck.Style.BorderBottom = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlAvgCheck.Style.BorderBottomWidth = 1;
            this.grpPnlAvgCheck.Style.BorderColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBorder;
            this.grpPnlAvgCheck.Style.BorderLeft = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlAvgCheck.Style.BorderLeftWidth = 1;
            this.grpPnlAvgCheck.Style.BorderRight = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlAvgCheck.Style.BorderRightWidth = 1;
            this.grpPnlAvgCheck.Style.BorderTop = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.grpPnlAvgCheck.Style.BorderTopWidth = 1;
            this.grpPnlAvgCheck.Style.CornerDiameter = 4;
            this.grpPnlAvgCheck.Style.CornerType = DevComponents.DotNetBar.eCornerType.Rounded;
            this.grpPnlAvgCheck.Style.TextAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Center;
            this.grpPnlAvgCheck.Style.TextColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelText;
            this.grpPnlAvgCheck.Style.TextLineAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Near;
            this.grpPnlAvgCheck.TabIndex = 0;
            this.grpPnlAvgCheck.Text = "频率检验";
            // 
            // btnAvgCheck
            // 
            this.btnAvgCheck.AccessibleRole = System.Windows.Forms.AccessibleRole.PushButton;
            this.btnAvgCheck.Location = new System.Drawing.Point(386, 27);
            this.btnAvgCheck.Name = "btnAvgCheck";
            this.btnAvgCheck.Size = new System.Drawing.Size(75, 60);
            this.btnAvgCheck.TabIndex = 3;
            this.btnAvgCheck.Text = "频率检验";
            this.btnAvgCheck.Click += new System.EventHandler(this.btnAvgCheck_Click);
            // 
            // txtAvgResult
            // 
            // 
            // 
            // 
            this.txtAvgResult.Border.Class = "TextBoxBorder";
            this.txtAvgResult.Location = new System.Drawing.Point(127, 67);
            this.txtAvgResult.Name = "txtAvgResult";
            this.txtAvgResult.ReadOnly = true;
            this.txtAvgResult.Size = new System.Drawing.Size(225, 20);
            this.txtAvgResult.TabIndex = 2;
            // 
            // txtSegCounts
            // 
            // 
            // 
            // 
            this.txtSegCounts.Border.Class = "TextBoxBorder";
            this.txtSegCounts.Location = new System.Drawing.Point(127, 27);
            this.txtSegCounts.Name = "txtSegCounts";
            this.txtSegCounts.Size = new System.Drawing.Size(225, 20);
            this.txtSegCounts.TabIndex = 2;
            this.txtSegCounts.Text = "10";
            // 
            // labelX6
            // 
            this.labelX6.Location = new System.Drawing.Point(19, 64);
            this.labelX6.Name = "labelX6";
            this.labelX6.Size = new System.Drawing.Size(101, 23);
            this.labelX6.TabIndex = 1;
            this.labelX6.Text = "频率检验结果";
            // 
            // labelX5
            // 
            this.labelX5.Location = new System.Drawing.Point(19, 27);
            this.labelX5.Name = "labelX5";
            this.labelX5.Size = new System.Drawing.Size(101, 23);
            this.labelX5.TabIndex = 1;
            this.labelX5.Text = "设置区间数ｎ";
            // 
            // tabItem3
            // 
            this.tabItem3.AttachedControl = this.tbCtrlPnlAvgCheck;
            this.tabItem3.Name = "tabItem3";
            this.tabItem3.Text = "均匀性检验";
            // 
            // tbCtrlPnlFreqCompare
            // 
            this.tbCtrlPnlFreqCompare.Controls.Add(this.txtActual);
            this.tbCtrlPnlFreqCompare.Controls.Add(this.txtTheory);
            this.tbCtrlPnlFreqCompare.Controls.Add(this.btnActual);
            this.tbCtrlPnlFreqCompare.Controls.Add(this.btnTheory);
            this.tbCtrlPnlFreqCompare.Dock = System.Windows.Forms.DockStyle.Fill;
            this.tbCtrlPnlFreqCompare.Location = new System.Drawing.Point(0, 26);
            this.tbCtrlPnlFreqCompare.Name = "tbCtrlPnlFreqCompare";
            this.tbCtrlPnlFreqCompare.Padding = new System.Windows.Forms.Padding(1);
            this.tbCtrlPnlFreqCompare.Size = new System.Drawing.Size(497, 155);
            this.tbCtrlPnlFreqCompare.Style.BackColor1.Color = System.Drawing.Color.FromArgb(((int)(((byte)(142)))), ((int)(((byte)(179)))), ((int)(((byte)(231)))));
            this.tbCtrlPnlFreqCompare.Style.BackColor2.Color = System.Drawing.Color.FromArgb(((int)(((byte)(223)))), ((int)(((byte)(237)))), ((int)(((byte)(254)))));
            this.tbCtrlPnlFreqCompare.Style.Border = DevComponents.DotNetBar.eBorderType.SingleLine;
            this.tbCtrlPnlFreqCompare.Style.BorderColor.Color = System.Drawing.Color.FromArgb(((int)(((byte)(59)))), ((int)(((byte)(97)))), ((int)(((byte)(156)))));
            this.tbCtrlPnlFreqCompare.Style.BorderSide = ((DevComponents.DotNetBar.eBorderSide)(((DevComponents.DotNetBar.eBorderSide.Left | DevComponents.DotNetBar.eBorderSide.Right)
                        | DevComponents.DotNetBar.eBorderSide.Bottom)));
            this.tbCtrlPnlFreqCompare.Style.GradientAngle = 90;
            this.tbCtrlPnlFreqCompare.TabIndex = 2;
            this.tbCtrlPnlFreqCompare.TabItem = this.tabItem2;
            // 
            // txtActual
            // 
            // 
            // 
            // 
            this.txtActual.Border.Class = "TextBoxBorder";
            this.txtActual.Location = new System.Drawing.Point(183, 52);
            this.txtActual.Name = "txtActual";
            this.txtActual.Size = new System.Drawing.Size(136, 20);
            this.txtActual.TabIndex = 1;
            // 
            // txtTheory
            // 
            // 
            // 
            // 
            this.txtTheory.Border.Class = "TextBoxBorder";
            this.txtTheory.Location = new System.Drawing.Point(183, 7);
            this.txtTheory.Name = "txtTheory";
            this.txtTheory.Size = new System.Drawing.Size(136, 20);
            this.txtTheory.TabIndex = 1;
            // 
            // btnActual
            // 
            this.btnActual.AccessibleRole = System.Windows.Forms.AccessibleRole.PushButton;
            this.btnActual.Location = new System.Drawing.Point(13, 49);
            this.btnActual.Name = "btnActual";
            this.btnActual.Size = new System.Drawing.Size(114, 23);
            this.btnActual.TabIndex = 0;
            this.btnActual.Text = "实际舍选效率";
            this.btnActual.Click += new System.EventHandler(this.btnActual_Click);
            // 
            // btnTheory
            // 
            this.btnTheory.AccessibleRole = System.Windows.Forms.AccessibleRole.PushButton;
            this.btnTheory.Location = new System.Drawing.Point(13, 5);
            this.btnTheory.Name = "btnTheory";
            this.btnTheory.Size = new System.Drawing.Size(114, 23);
            this.btnTheory.TabIndex = 0;
            this.btnTheory.Text = "理论舍选效率";
            this.btnTheory.Click += new System.EventHandler(this.btnTheory_Click);
            // 
            // tabItem2
            // 
            this.tabItem2.AttachedControl = this.tbCtrlPnlFreqCompare;
            this.tabItem2.Name = "tabItem2";
            this.tabItem2.Text = "舍选效率比较";
            // 
            // groupPanel1
            // 
            this.groupPanel1.CanvasColor = System.Drawing.SystemColors.Control;
            this.groupPanel1.ColorSchemeStyle = DevComponents.DotNetBar.eDotNetBarStyle.Office2007;
            this.groupPanel1.Controls.Add(this.txtRandomNum);
            this.groupPanel1.Dock = System.Windows.Forms.DockStyle.Fill;
            this.groupPanel1.Location = new System.Drawing.Point(0, 0);
            this.groupPanel1.Name = "groupPanel1";
            this.groupPanel1.Size = new System.Drawing.Size(497, 194);
            // 
            // 
            // 
            this.groupPanel1.Style.BackColor2SchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground2;
            this.groupPanel1.Style.BackColorGradientAngle = 90;
            this.groupPanel1.Style.BackColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBackground;
            this.groupPanel1.Style.BorderBottom = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.groupPanel1.Style.BorderBottomWidth = 1;
            this.groupPanel1.Style.BorderColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelBorder;
            this.groupPanel1.Style.BorderLeft = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.groupPanel1.Style.BorderLeftWidth = 1;
            this.groupPanel1.Style.BorderRight = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.groupPanel1.Style.BorderRightWidth = 1;
            this.groupPanel1.Style.BorderTop = DevComponents.DotNetBar.eStyleBorderType.Solid;
            this.groupPanel1.Style.BorderTopWidth = 1;
            this.groupPanel1.Style.CornerDiameter = 4;
            this.groupPanel1.Style.CornerType = DevComponents.DotNetBar.eCornerType.Rounded;
            this.groupPanel1.Style.TextAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Center;
            this.groupPanel1.Style.TextColorSchemePart = DevComponents.DotNetBar.eColorSchemePart.PanelText;
            this.groupPanel1.Style.TextLineAlignment = DevComponents.DotNetBar.eStyleTextAlignment.Near;
            this.groupPanel1.TabIndex = 0;
            this.groupPanel1.Text = "随机数";
            // 
            // txtRandomNum
            // 
            this.txtRandomNum.Dock = System.Windows.Forms.DockStyle.Fill;
            this.txtRandomNum.Location = new System.Drawing.Point(0, 0);
            this.txtRandomNum.Multiline = true;
            this.txtRandomNum.Name = "txtRandomNum";
            this.txtRandomNum.ScrollBars = System.Windows.Forms.ScrollBars.Vertical;
            this.txtRandomNum.Size = new System.Drawing.Size(491, 172);
            this.txtRandomNum.TabIndex = 0;
            // 
            // FormSheXuan
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(497, 375);
            this.Controls.Add(this.groupPanel1);
            this.Controls.Add(this.tabControl1);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
            this.MaximizeBox = false;
            this.MinimizeBox = false;
            this.Name = "FormSheXuan";
            this.Text = "舍选法";
            ((System.ComponentModel.ISupportInitialize)(this.tabControl1)).EndInit();
            this.tabControl1.ResumeLayout(false);
            this.tbCtrlPnlIndeptCheck.ResumeLayout(false);
            this.grpPnlIndeptCheck.ResumeLayout(false);
            this.tbCtrlPnlGenRandomNum.ResumeLayout(false);
            this.grpPnlGenRandomNum.ResumeLayout(false);
            this.tbCtrlPnlAvgCheck.ResumeLayout(false);
            this.grpPnlAvgCheck.ResumeLayout(false);
            this.tbCtrlPnlFreqCompare.ResumeLayout(false);
            this.groupPanel1.ResumeLayout(false);
            this.groupPanel1.PerformLayout();
            this.ResumeLayout(false);

        }

        #endregion

        private DevComponents.DotNetBar.TabControl tabControl1;
        private DevComponents.DotNetBar.TabControlPanel tbCtrlPnlGenRandomNum;
        private DevComponents.DotNetBar.TabItem tabItem1;
        private DevComponents.DotNetBar.TabControlPanel tbCtrlPnlFreqCompare;
        private DevComponents.DotNetBar.TabItem tabItem2;
        private DevComponents.DotNetBar.Controls.GroupPanel groupPanel1;
        private System.Windows.Forms.TextBox txtRandomNum;
        private DevComponents.DotNetBar.ButtonX btnGenRandomNum;
        private DevComponents.DotNetBar.Controls.GroupPanel grpPnlGenRandomNum;
        private DevComponents.DotNetBar.TabControlPanel tbCtrlPnlIndeptCheck;
        private DevComponents.DotNetBar.TabItem tabItem4;
        private DevComponents.DotNetBar.TabControlPanel tbCtrlPnlAvgCheck;
        private DevComponents.DotNetBar.TabItem tabItem3;
        private DevComponents.DotNetBar.Controls.TextBoxX txtM;
        private DevComponents.DotNetBar.Controls.TextBoxX txtc;
        private DevComponents.DotNetBar.Controls.TextBoxX txtX0;
        private DevComponents.DotNetBar.Controls.TextBoxX txta;
        private DevComponents.DotNetBar.LabelX labelX4;
        private DevComponents.DotNetBar.LabelX labelX3;
        private DevComponents.DotNetBar.LabelX labelX2;
        private DevComponents.DotNetBar.LabelX labelX1;
        private DevComponents.DotNetBar.ButtonX btnSaveRandomNum;
        private DevComponents.DotNetBar.Controls.TextBoxX txtActual;
        private DevComponents.DotNetBar.Controls.TextBoxX txtTheory;
        private DevComponents.DotNetBar.ButtonX btnActual;
        private DevComponents.DotNetBar.ButtonX btnTheory;
        private DevComponents.DotNetBar.Controls.GroupPanel grpPnlAvgCheck;
        private DevComponents.DotNetBar.LabelX labelX5;
        private DevComponents.DotNetBar.Controls.TextBoxX txtSegCounts;
        private DevComponents.DotNetBar.ButtonX btnAvgCheck;
        private DevComponents.DotNetBar.Controls.TextBoxX txtAvgResult;
        private DevComponents.DotNetBar.LabelX labelX6;
        private DevComponents.DotNetBar.Controls.GroupPanel grpPnlIndeptCheck;
        private DevComponents.DotNetBar.LabelX labelX7;
        private DevComponents.DotNetBar.Controls.TextBoxX txtCellCounts;
        private DevComponents.DotNetBar.Controls.TextBoxX txte;
        private DevComponents.DotNetBar.LabelX labelX8;
        private DevComponents.DotNetBar.ButtonX btnIndeptCheck;
        private DevComponents.DotNetBar.Controls.TextBoxX txtIndeptCheckResult;
        private DevComponents.DotNetBar.LabelX labelX9;
        private DevComponents.DotNetBar.BalloonTip bltpError;
    }
}

