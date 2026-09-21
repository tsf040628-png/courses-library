# chessboard_corners.py
import sys, math
from PyQt5.QtWidgets import (
    QApplication, QMainWindow, QWidget, QLabel, QPushButton,
    QVBoxLayout, QHBoxLayout, QGridLayout, QGroupBox,
    QSpinBox, QTextEdit, QMessageBox, QDialog, QSlider, QDialogButtonBox, QDoubleSpinBox,
    QComboBox, QListWidget, QListWidgetItem, QAbstractItemView, QInputDialog
)
from PyQt5.QtCore import Qt, pyqtSignal, QPoint
from PyQt5.QtGui import (
    QPainter, QBrush, QPen, QFont, QColor, QPixmap, QImage, QIcon
)


# -------------------- 棋子类 --------------------
class Piece:
    def __init__(self, name: str, color: QColor):
        self.name = name
        self.color = color


# -------------------- RGB 调色小对话框 --------------------
class ColorEditDialog(QDialog):
    def __init__(self, parent=None, init_color=QColor(0, 0, 0)):
        super().__init__(parent)
        self.setWindowTitle("新增棋子")
        self.setFixedSize(350, 160)
        self._build_ui(init_color)
        self._color = init_color

    def _build_ui(self, init_color):
        lay = QGridLayout(self)
        self.sliders = {"R": QSlider(Qt.Horizontal), "G": QSlider(Qt.Horizontal),
                        "B": QSlider(Qt.Horizontal)}
        for i, (ch, s) in enumerate(self.sliders.items()):
            s.setRange(0, 255)
            s.setValue({"R": init_color.red(), "G": init_color.green(), "B": init_color.blue()}[ch])
            s.valueChanged.connect(self._update_color)
            lay.addWidget(QLabel(ch), i, 0)
            lay.addWidget(s, i, 1)
        self.preview = QLabel()
        self.preview.setFixedSize(60, 60)
        self.preview.setStyleSheet(f"border:1px solid black; background:{init_color.name()};")
        lay.addWidget(self.preview, 0, 2, 3, 1)
        bb = QDialogButtonBox(QDialogButtonBox.Ok | QDialogButtonBox.Cancel)
        bb.accepted.connect(self.accept)
        bb.rejected.connect(self.reject)
        lay.addWidget(bb, 3, 0, 1, 3)
        self._update_color()

    def _update_color(self):
        r, g, b = [s.value() for s in self.sliders.values()]
        self._color = QColor(r, g, b)
        self.preview.setStyleSheet(f"background:rgb({r},{g},{b});")

    def color(self):
        return self._color


# -------------------- 角点画布 --------------------
class CornerCanvas(QLabel):
    clicked = pyqtSignal(int, int)  # 角点坐标 (r,c) 0-based
    LABEL_MARGIN = 50          # 预留像素（可调）
    MIN_CELL     = 30
    MAX_CELL     = 50
    def __init__(self, parent=None):
        super().__init__(parent)
        # ========== 新增可调参数 ==========
        self.piece_scale   = 0.35               # 棋子半径占 cell_size 的比例
        self.label_dx      = (-5, -20)         # 字母横轴偏移（像素）
        self.label_dy      = (-20, -5)         # 字母纵轴偏移（像素）
        self.label_font_px = 20                 # 字号（像素）
        # ================================
        self.setMinimumSize(650, 650)
        self.setAlignment(Qt.AlignCenter)
        self.setStyleSheet("border:2px solid gray; background:white;")
        self.w = 0
        self.h = 0
        self.cell_size = 40
        self.margin = 30
        self.pieces = {}  # (r,c)->Piece
        self.piece_list = []
        self.labels = True

    # ------ public ------
    def set_board_size(self, w: int, h: int):
        self.w, self.h = w, h
        self.pieces.clear()
        cs = max(self.MIN_CELL, min(self.MAX_CELL, 520 // max(w, h)))
        self.cell_size = cs
        # 总尺寸 = 网格尺寸 + 左右/上下预留边
        grid_px = (max(w, h) - 1) * cs
        total = grid_px + 2 * self.LABEL_MARGIN
        self.setFixedSize(total, total)
        self.update()

    def clear_board(self):
        self.pieces.clear()
        self.update()

    def export_points(self):
        buckets = {}
        for (r, c), pc in self.pieces.items():
            buckets.setdefault(pc.name, []).append((c + 1, r + 1))
        return buckets

    # ------ 鼠标：只命中 0..W-1、0..H-1 角点 ------
    def mousePressEvent(self, ev):
        if self.w == 0 or self.h == 0:
            return
        x = ev.pos().x() - self.margin *1.5
        y = ev.pos().y() - self.margin *1.5
        cs = self.cell_size
        c = int(round(x / cs))
        r = int(round(y / cs))
        if not (0 <= c < self.w and 0 <= r < self.h):
            return
        n_types = len(self.piece_list)
        states = [None] + self.piece_list
        old_idx = 0
        if (r, c) in self.pieces:
            old_idx = states.index(self.pieces[(r, c)])
        new_idx = (old_idx + 1) % (n_types + 1)
        if new_idx == 0:
            self.pieces.pop((r, c), None)
        else:
            self.pieces[(r, c)] = states[new_idx]
        self.clicked.emit(r, c)
        self.update()

    # ------ 重绘：只画 0..W-1、0..H-1 角点 ----------
    def paintEvent(self, _):
        super().paintEvent(_)
        if self.w == 0:
            return
        p = QPainter(self)
        p.setRenderHint(QPainter.Antialiasing)
        cs = self.cell_size
        M = self.LABEL_MARGIN                 # 方便写
        pen = QPen(Qt.black, 1)
        p.setPen(pen)

        # --- 网格线 ---
        for i in range(self.w):
            px = M + i * cs
            p.drawLine(px, M, px, M + (self.h - 1) * cs)
        for j in range(self.h):
            py = M + j * cs
            p.drawLine(M, py, M + (self.w - 1) * cs, py)

        # --- 坐标标签 ---
        font = QFont("Arial", max(8, cs // 4))
        p.setFont(font)
        # 字母（横轴）
        for i in range(self.w):
            px = M + i * cs
            p.drawText(px + self.label_dx[0],           # 你之前调的偏移量
                       M + self.label_dx[1],
                       chr(ord('A') + i))
        # 数字（纵轴）
        for j in range(self.h):
            py = M + j * cs
            p.drawText(M - 20 + self.label_dy[0],
                       py + 12 + self.label_dy[1],
                       str(j + 1))

        # --- 棋子 ---
        for (r, c), pc in self.pieces.items():
            cx = M + c * cs
            cy = M + r * cs
            radius = int(cs * self.piece_scale)
            p.setPen(QPen(Qt.black, 3))
            p.setBrush(QBrush(pc.color))
            p.drawEllipse(QPoint(cx, cy), radius, radius)

    # ------ 分析后画标记 ------
    def draw_analysis(self, clusters_dict: dict):
        """
        1. 直接在原画布上叠画标记（已有代码不变）
        2. 生成一张*含原始棋子*的副本，也在上面画同样标记，供弹窗显示
        """
        # ---------- 1. 原画布标记（不变） ----------
        p = QPainter(self)
        p.setRenderHint(QPainter.Antialiasing)
        cs = self.cell_size
        M = self.LABEL_MARGIN
        cross_len = cs // 5
        small_r = cs // 8

        def _draw_mark(painter, clusters_dict):
            for name, clusters in clusters_dict.items():
                piece_color = next(p.color for p in self.piece_list if p.name == name)
                avg = (piece_color.red() + piece_color.green() + piece_color.blue()) / 3
                mark_color = QColor(255, 255, 255) if avg < 128 else QColor(0, 0, 0)
                pen = QPen(mark_color, 2)
                painter.setPen(pen)
                painter.setBrush(Qt.NoBrush)
                for c in clusters:
                    # 核心点：+ 和小圆
                    for x, y in c['core']:
                        cx = M + (x - 1) * cs
                        cy = M + (y - 1) * cs
                        core_pen = QPen(QColor(128, 0, 0), 2)
                        painter.setPen(core_pen)
                        painter.drawLine(cx - cross_len, cy, cx + cross_len, cy)
                        painter.drawLine(cx, cy - cross_len, cx, cy + cross_len)
                        painter.drawEllipse(QPoint(cx, cy), small_r, small_r)
                    # 边缘点：仅 +
                    for x, y in c['boundary']:
                        cx = M + (x - 1) * cs
                        cy = M + (y - 1) * cs
                        edge_pen = QPen(QColor(0, 128, 0), 2)
                        painter.setPen(edge_pen)
                        painter.drawLine(cx - cross_len, cy, cx + cross_len, cy)
                        painter.drawLine(cx, cy - cross_len, cx, cy + cross_len)
                    painter.setPen(pen)

        _draw_mark(p, clusters_dict)
        p.end()

        # ---------- 2. 复制一份原图，也画同样标记 ----------
        full = self.grab()
        p2 = QPainter(full)
        p2.setRenderHint(QPainter.Antialiasing)
        _draw_mark(p2, clusters_dict)
        p2.end()

        return full

    
    
    def blank_board_pixmap(self):
        """返回只含网格+标签的 QPixmap（无棋子）"""
        cs = self.cell_size
        M = self.LABEL_MARGIN
        pxm = QPixmap(self.size())
        pxm.fill(Qt.white)
        p = QPainter(pxm)
        p.setRenderHint(QPainter.Antialiasing)
        pen = QPen(Qt.black, 1)
        p.setPen(pen)
        # 网格
        for i in range(self.w):
            px = M + i * cs
            p.drawLine(px, M, px, M + (self.h - 1) * cs)
        for j in range(self.h):
            py = M + j * cs
            p.drawLine(M, py, M + (self.w - 1) * cs, py)
        # 标签
        font = QFont("Arial", max(8, cs // 4))
        p.setFont(font)
        for i in range(self.w):
            px = M + i * cs
            p.drawText(px + self.label_dx, M + self.label_dy, chr(ord('A') + i))
        for j in range(self.h):
            py = M + j * cs
            p.drawText(M - 20 + self.label_dx, py + 12 + self.label_dy, str(j + 1))
        p.end()
        return pxm


# -------------------- DBSCAN 工具 --------------------
# 距离公式定义
def get_distance(coord1, coord2, ord_dis):
    x1, y1 = coord1
    x2, y2 = coord2
    if ord_dis == 'inf':
        return max(abs(x1 - x2), abs(y1 - y2)) # 切比雪夫距离（Chebyshev Distance）
    if ord_dis == '1':
        return abs(x1 - x2) + abs(y1 - y2) # 曼哈顿距离（Manhattan Distance）
    return math.hypot(x1 - x2, y1 - y2) # 欧几里得距离（Euclidean Distance）


def find_clusters(coords, distance_threshold, min_count, ord):
    n = len(coords)
    visited = [False] * n
    neighbors = [[] for _ in range(n)]
    core_flag = [False] * n
    for i in range(n):
        nei = [j for j in range(n) if i != j and
               get_distance(coords[i], coords[j], ord) <= distance_threshold]
        neighbors[i] = nei
        core_flag[i] = len(nei) >= min_count

    clusters, isolated = [], []
    for i in range(n):
        if not core_flag[i] or visited[i]:
            continue
        queue = [i]
        visited[i] = True
        core_pool, boundary_pool = [], []
        while queue:
            cur = queue.pop(0)
            core_pool.append(coords[cur])
            for j in neighbors[cur]:
                if visited[j]:
                    continue
                visited[j] = True
                if core_flag[j]:
                    queue.append(j)
                else:
                    boundary_pool.append(coords[j])
        clusters.append({'core': core_pool, 'boundary': boundary_pool})
    isolated = [coords[i] for i in range(n) if not visited[i]]
    return clusters, isolated


# -------------------- 结果展示弹窗 --------------------
class TextDisplayDialog(QDialog):
    def __init__(self, text, pixmap=None, diagname="分析结果"):
        super().__init__()
        self.setWindowTitle(diagname)
        self.setGeometry(200, 200, 900, 800)
        lay = QVBoxLayout(self)
        # 文字
        self.text_edit = QTextEdit(self)
        self.text_edit.setText(text)
        self.text_edit.setReadOnly(True)
        self.text_edit.setLineWrapMode(QTextEdit.NoWrap)
        lay.addWidget(self.text_edit, stretch=1)
        # 图
        if pixmap and not pixmap.isNull():
            label = QLabel(self)
            label.setPixmap(pixmap)
            label.setAlignment(Qt.AlignCenter)
            lay.addWidget(label, stretch=1)

help_str = """
    ***使用方法***  
按照棋盘格的长宽设置棋盘格的宽高，然后点击“生成空白棋盘格”，在棋盘格点击输入棋子，点击一下添加黑色棋子，点击两下生成白色棋子，点击三下删除棋子。\
同时如果棋子种类不足，可以新增棋子种类，支持调节颜色并重新命名，删除棋子的功能。\
棋子设置完毕以后可以在下方输入栏输入阈值参数和距离计算方式，点击“分析聚类”即可看到分析结果，包含每种棋子的中心点、边缘点和孤立点，并在下方可视化显示\
如果需要再次查看帮助，点击帮助按钮即可
"""

update_str = \
"""\
    **v1.2版本更新内容如下：**  
一、优化了棋子识别的逻辑，从平均值判断转变为判断全0行的比例和全黑像素比例
二、增加了对于相机拍照的鲁棒性，对于四个角点作仿射变换，再使用局部自适应图像二值化处理后再识别棋子
    **v1.3版本更新内容如下：**  
一、对于ui界面完整的逻辑重新编辑，为了防止棋子误识别，不再使用图像输入，改为用画布点击输入棋子的方式。
二、可以自定义增加删除棋子种类，支持新增棋子的命名、调色功能。
三、添加了示例数据的读取。
四、优化了棋盘显示、交互和结果显示的内容。
"""
# -------------------- 主窗口 --------------------
class MainWin(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("DBSCAN 棋子分析v1.3 by CMJ")
        self.resize(1100, 700)
        self.piece_list = [Piece("黑", QColor(0, 0, 0)), Piece("白", QColor(255, 255, 255))]
        self._build_ui()
        self.show()
        # self.help()

    def help(self):
        QMessageBox.question(self, '更新内容', update_str, QMessageBox.Ok, QMessageBox.Ok)
        QMessageBox.question(self, '使用方法', help_str, QMessageBox.Ok, QMessageBox.Ok)

    def _build_ui(self):
        central = QWidget()
        self.setCentralWidget(central)
        lay = QHBoxLayout(central)

        # ---------- 左侧控制 ----------
        left = QGroupBox("控制面板")
        ll = QGridLayout(left)
        ll.addWidget(QLabel("棋盘宽 W:"), 0, 0)
        self.w_spin = QSpinBox(minimum=2, maximum=26, value=11)
        ll.addWidget(self.w_spin, 0, 1)
        ll.addWidget(QLabel("棋盘高 H:"), 1, 0)
        self.h_spin = QSpinBox(minimum=2, maximum=26, value=11)
        ll.addWidget(self.h_spin, 1, 1)
        self.gen_btn = QPushButton("生成空白棋盘")
        self.gen_btn.clicked.connect(self.generate_board)
        ll.addWidget(self.gen_btn, 2, 0, 1, 2)
        self.load_demo_btn = QPushButton("载入示例数据")
        self.load_demo_btn.clicked.connect(self.load_demo)
        ll.addWidget(self.load_demo_btn, 3, 0, 1, 2)
        # 棋子管理
        piece_grp = QGroupBox("棋子种类管理")
        p_lay = QVBoxLayout(piece_grp)
        self.piece_listw = QListWidget()
        self.piece_listw.setSelectionMode(QAbstractItemView.SingleSelection)
        self.piece_listw.itemDoubleClicked.connect(self.edit_piece)
        p_lay.addWidget(self.piece_listw)
        btn_lay = QHBoxLayout()
        self.add_piece_btn = QPushButton("新增")
        self.add_piece_btn.clicked.connect(self.add_piece)
        self.del_piece_btn = QPushButton("删除")
        self.del_piece_btn.clicked.connect(self.del_piece)
        self.edit_piece_btn = QPushButton("编辑")
        self.edit_piece_btn.clicked.connect(self.edit_piece)
        btn_lay.addWidget(self.add_piece_btn)
        btn_lay.addWidget(self.del_piece_btn)
        btn_lay.addWidget(self.edit_piece_btn)
        p_lay.addLayout(btn_lay)
        ll.addWidget(piece_grp, 4, 0, 1, 2)

        # 参数
        ll.addWidget(QLabel("ε 阈值:"), 5, 0)
        self.eps_spin = QDoubleSpinBox(minimum=0.5, maximum=20, singleStep=0.5, value=2.0)
        ll.addWidget(self.eps_spin, 5, 1)
        ll.addWidget(QLabel("MinPts:"), 6, 0)
        self.min_spin = QSpinBox(minimum=2, maximum=20, value=6)
        ll.addWidget(self.min_spin, 6, 1)
        ll.addWidget(QLabel("距离范式:"), 7, 0)
        self.dist_combo = QComboBox()
        self.dist_combo.addItems(["1 曼哈顿", "2 欧氏", "inf 切比雪夫"])
        ll.addWidget(self.dist_combo, 7, 1)

        
        self.analyze_btn = QPushButton("分析聚类")
        self.analyze_btn.clicked.connect(self.run_analysis)
        ll.addWidget(self.analyze_btn, 8, 0, 1, 2)
        self.clear_board_btn = QPushButton("清空棋盘")
        self.clear_board_btn.clicked.connect(self.clear_board)
        ll.addWidget(self.clear_board_btn, 9, 0, 1, 2)
        self.help_btn = QPushButton("帮助")
        self.help_btn.clicked.connect(self.help)
        ll.addWidget(self.help_btn, 10, 0, 1, 2)

        lay.addWidget(left)

        # ---------- 右侧画布 ----------
        right = QGroupBox("棋盘（点击角点）")
        rl = QVBoxLayout(right)
        self.canvas = CornerCanvas()
        self.canvas.piece_list = self.piece_list
        rl.addWidget(self.canvas)
        lay.addWidget(right, stretch=1)

        self._refresh_piece_list()

    # ---------- 一键载入官方示例 ----------
    def load_demo(self):
        """自动生成 11×11 棋盘并摆放上方报告中的所有棋子"""
        self.w_spin.setValue(11)
        self.h_spin.setValue(11)
        self.generate_board()          # 生成空白 11×11 角点

        # 白子数据（3 簇 + 孤立）
        white_data = {
            "B2", "B3", "B1", "B4", "A2", "D2", "A4",           # 簇1
            "E2", "D1", "F1", "G2", "E4",                        # 簇2
            "F7", "E7", "G8", "E8", "D8", "G6", "H7", "F9", "E9", "C7", "C8",  # 簇3
            "G1", "J1", "K2", "I2", "I3", "J4", "K4", "I7", "J8", "J9", "B9", "B10"  # 孤立
        }
        # 黑子数据（2 簇 + 孤立）
        black_data = {
            "G4", "H3", "I4", "F4", "G3", "H5", "H2", "H1", "J3", "J5",  # 簇1
            "H10", "J10", "I9", "I11", "G10", "F10",                      # 簇2
            "C1", "C2", "C3", "C4", "B5", "A5", "I1", "K6", "K8", "K11", "C6", "D6", "D7", "C9", "C10", "D10", "B8"  # 孤立
        }

        # 统一写入画布（1-based → 0-based）
        for col_row in white_data:
            c = ord(col_row[0]) - ord('A')
            r = int(col_row[1:]) - 1
            if 0 <= c < self.canvas.w and 0 <= r < self.canvas.h:
                self.canvas.pieces[(r, c)] = self.piece_list[1]   # 白子
        for col_row in black_data:
            c = ord(col_row[0]) - ord('A')
            r = int(col_row[1:]) - 1
            if 0 <= c < self.canvas.w and 0 <= r < self.canvas.h:
                self.canvas.pieces[(r, c)] = self.piece_list[0]   # 黑子

        self.canvas.update()
        QMessageBox.information(self, "完成", "已载入 11×11 示例数据！可直接点击“分析聚类”查看结果。")

    # ---------- 棋子管理 ----------
    def _refresh_piece_list(self):
        self.piece_listw.clear()
        for p in self.piece_list:
            pix = QPixmap(16, 16)
            pix.fill(p.color)
            icon = QIcon(pix)
            item = QListWidgetItem(icon, p.name)
            self.piece_listw.addItem(item)

    def add_piece(self):
        dlg = ColorEditDialog(self, QColor(128, 128, 128))
        if dlg.exec_() != QDialog.Accepted:
            return
        color = dlg.color()
        name, ok = QInputDialog.getText(self, "棋子名称", "请输入新棋子名称：", text=f"棋子{len(self.piece_list)+1}")
        if not ok or not name.strip():
            return
        name = name.strip()
        if any(p.name == name for p in self.piece_list):
            QMessageBox.warning(self, "提示", "名称已存在")
            return
        self.piece_list.append(Piece(name, color))
        self.canvas.piece_list = self.piece_list
        self._refresh_piece_list()

    def del_piece(self):
        row = self.piece_listw.currentRow()
        if row < 0:
            QMessageBox.warning(self, "提示", "请先选择要删除的棋子")
            return
        piece = self.piece_list[row]
        reply = QMessageBox.question(self, "确认", f"删除棋子“{piece.name}”将同时清除棋盘上所有该棋子实例，是否继续？")
        if reply != QMessageBox.Yes:
            return
        to_del = [(r, c) for (r, c), p in self.canvas.pieces.items() if p.name == piece.name]
        for key in to_del:
            self.canvas.pieces.pop(key)
        self.piece_list.pop(row)
        self.canvas.piece_list = self.piece_list
        self._refresh_piece_list()
        self.canvas.update()

    def edit_piece(self):
        row = self.piece_listw.currentRow()
        if row < 0:
            QMessageBox.warning(self, "提示", "请先选择要编辑的棋子")
            return
        piece = self.piece_list[row]
        dlg = ColorEditDialog(self, piece.color)
        if dlg.exec_() != QDialog.Accepted:
            return
        color = dlg.color()
        name, ok = QInputDialog.getText(self, "编辑名称", "请输入棋子名称：", text=piece.name)
        if not ok or not name.strip():
            return
        name = name.strip()
        if any(p.name == name for i, p in enumerate(self.piece_list) if i != row):
            QMessageBox.warning(self, "提示", "名称已存在")
            return
        piece.name = name
        piece.color = color
        self._refresh_piece_list()
        self.canvas.update()

    # ---------- 其余 ----------
    def generate_board(self):
        w, h = self.w_spin.value(), self.h_spin.value()
        self.canvas.set_board_size(w, h)

    def clear_board(self):
        self.canvas.clear_board()

    def run_analysis(self):
        if self.canvas.w == 0:
            QMessageBox.warning(self, "提示", "请先生成棋盘")
            return
        buckets = self.canvas.export_points()
        if not buckets:
            QMessageBox.information(self, "提示", "棋盘上还没有棋子")
            return
        eps = self.eps_spin.value()
        min_pts = self.min_spin.value()
        ord_map = {"1 曼哈顿": "1", "2 欧氏": "2", "inf 切比雪夫": "inf"}
        ord_dis = ord_map[self.dist_combo.currentText()]

        all_clusters = {}
        report = []
        report.append(f"棋盘 W={self.canvas.w} H={self.canvas.h}  ε={eps}  MinPts={min_pts}  距离={ord_dis}\n")
        for name, coords in buckets.items():
            clusters, isolated = find_clusters(coords, eps, min_pts-1, ord_dis)
            all_clusters[name] = clusters
            report.append(f"【{name}】")
            if not clusters:
                report.append("  无聚类\n")
                continue
            for idx, c in enumerate(clusters, 1):
                core = [f"{chr(64+x)}{y}" for x, y in c['core']]
                bnd = [f"{chr(64+x)}{y}" for x, y in c['boundary']]
                report.append(f"  簇{idx}: 核心[{','.join(core)}] 边缘[{','.join(bnd)}]")
            if isolated:
                report.append(f"  孤立: {','.join([f'{chr(64+x)}{y}' for x, y in isolated])}")
            report.append("")
        self.canvas.draw_analysis(all_clusters)
        # 使用自定义弹窗展示结果
        # TextDisplayDialog("\n".join(report), "聚类分析结果").exec_()
        blank_pix = self.canvas.draw_analysis(all_clusters)
        TextDisplayDialog("\n".join(report), blank_pix, "聚类分析结果").exec_()


# -------------------- 入口 --------------------
if __name__ == "__main__":
    app = QApplication(sys.argv)
    w = MainWin()
    sys.exit(app.exec_())