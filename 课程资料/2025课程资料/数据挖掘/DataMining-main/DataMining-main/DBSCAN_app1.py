import sys
import cv2
import numpy as np
from PyQt5.QtWidgets import (QApplication, QMainWindow, QVBoxLayout, QHBoxLayout, 
                             QPushButton, QLabel, QLineEdit, QTextEdit, QFileDialog,
                             QWidget, QGroupBox, QFormLayout, QComboBox, QMessageBox)
from PyQt5.QtCore import Qt, pyqtSignal
from PyQt5.QtGui import QFont, QPixmap, QImage, QMouseEvent

class ClickableLabel(QLabel):
    clicked = pyqtSignal(int, int)  # 发射点击的坐标
    
    def __init__(self):
        super().__init__()
        self.setAlignment(Qt.AlignCenter)
        self.setStyleSheet("border: 2px solid gray;")
        self.click_count = 0
        self.click_points = []
        self.original_size = None
        self.display_size = None
        self.current_scale = 1.0
        
    def mousePressEvent(self, event: QMouseEvent):
        if event.button() == Qt.LeftButton:
            # 获取相对于QLabel的坐标
            x = event.x()
            y = event.y()
            
            # 计算图像在QLabel中的偏移量（居中显示时的偏移）
            if self.pixmap() and self.original_size:
                pixmap_size = self.pixmap().size()
                label_size = self.size()
                
                # 计算偏移量
                offset_x = (label_size.width() - pixmap_size.width()) // 2
                offset_y = (label_size.height() - pixmap_size.height()) // 2
                
                # 调整坐标，减去偏移量
                adjusted_x = x - offset_x
                adjusted_y = y - offset_y
                
                # 确保坐标在图像范围内
                if (0 <= adjusted_x < pixmap_size.width() and 
                    0 <= adjusted_y < pixmap_size.height()):
                    self.clicked.emit(adjusted_x, adjusted_y)
        
    def reset_clicks(self):
        self.click_count = 0
        self.click_points = []

class ChessboardAnalyzer(QMainWindow):
    def __init__(self):
        super().__init__()
        self.image_path = ""
        self.points = []
        self.original_image = None
        self.display_image = None
        self.gray = None
        self.output_image = None
        self.current_display_image = None  # 当前显示的图像
        self.display_scale = 1.0  # 当前显示缩放比例
        self.init_ui()
        
    def init_ui(self):
        self.setWindowTitle("DBSCAN 聚类分析工具")
        self.setGeometry(100, 100, 1200, 800)
        
        # 创建中央部件
        central_widget = QWidget()
        self.setCentralWidget(central_widget)
        
        # 主布局
        main_layout = QHBoxLayout()
        central_widget.setLayout(main_layout)
        
        # 左侧控制面板
        control_panel = QWidget()
        control_panel.setMaximumWidth(400)
        control_layout = QVBoxLayout()
        control_panel.setLayout(control_layout)
        
        # 文件选择区域
        file_group = QGroupBox("文件设置")
        file_layout = QFormLayout()
        
        self.file_path_edit = QLineEdit()
        self.file_path_edit.setReadOnly(True)
        self.browse_btn = QPushButton("选择图像文件")
        self.browse_btn.clicked.connect(self.browse_image)
        
        file_layout.addRow("图像路径:", self.file_path_edit)
        file_layout.addRow(self.browse_btn)
        file_group.setLayout(file_layout)
        
        # 参数设置区域
        param_group = QGroupBox("分析参数")
        param_layout = QFormLayout()
        
        self.board_width_edit = QLineEdit("11")
        self.board_height_edit = QLineEdit("11")
        self.distance_threshold_edit = QLineEdit("2")
        self.min_count_edit = QLineEdit("5")  # min-1，所以默认5对应min=6
        self.distance_method_combo = QComboBox()
        self.distance_method_combo.addItems(["曼哈顿距离 (1)", "欧式距离 (2)", "切比雪夫距离 (inf)"])
        
        param_layout.addRow("棋盘宽度:", self.board_width_edit)
        param_layout.addRow("棋盘高度:", self.board_height_edit)
        param_layout.addRow("距离阈值 (e):", self.distance_threshold_edit)
        param_layout.addRow("最小计数 (min-1):", self.min_count_edit)
        param_layout.addRow("距离计算方法:", self.distance_method_combo)
        param_group.setLayout(param_layout)
        
        # 操作按钮区域
        button_group = QGroupBox("操作")
        button_layout = QVBoxLayout()
        
        self.analyze_btn = QPushButton("选择角点(左上 右上 右下 左下)")
        self.analyze_btn.clicked.connect(self.start_corner_selection)
        self.analyze_btn.setEnabled(False)
        
        self.confirm_corners_btn = QPushButton("确认角点并分析")
        self.confirm_corners_btn.clicked.connect(self.confirm_and_analyze)
        self.confirm_corners_btn.setEnabled(False)
        
        self.reset_corners_btn = QPushButton("重置角点")
        self.reset_corners_btn.clicked.connect(self.reset_corners)
        self.reset_corners_btn.setEnabled(False)
        
        self.show_original_btn = QPushButton("显示原图")
        self.show_original_btn.clicked.connect(self.show_original_image)
        self.show_original_btn.setEnabled(False)
        
        self.show_result_btn = QPushButton("显示结果图")
        self.show_result_btn.clicked.connect(self.show_result_image)
        self.show_result_btn.setEnabled(False)
        
        self.clear_btn = QPushButton("清空结果")
        self.clear_btn.clicked.connect(self.clear_results)
        
        button_layout.addWidget(self.analyze_btn)
        button_layout.addWidget(self.confirm_corners_btn)
        button_layout.addWidget(self.reset_corners_btn)
        button_layout.addWidget(self.show_original_btn)
        button_layout.addWidget(self.show_result_btn)
        button_layout.addWidget(self.clear_btn)
        button_group.setLayout(button_layout)
        
        # 结果展示区域
        result_group = QGroupBox("分析结果")
        result_layout = QVBoxLayout()
        
        self.result_text = QTextEdit()
        self.result_text.setReadOnly(True)
        font = QFont("Consolas", 10)
        self.result_text.setFont(font)
        self.result_text.setMinimumHeight(450)
        
        result_layout.addWidget(self.result_text)
        result_group.setLayout(result_layout)
        
        # 将所有组件添加到控制面板
        control_layout.addWidget(file_group)
        control_layout.addWidget(param_group)
        control_layout.addWidget(button_group)
        control_layout.addWidget(result_group)
        control_layout.addStretch()
        
        # 右侧图像显示区域
        right_panel = QWidget()
        right_layout = QVBoxLayout()
        right_panel.setLayout(right_layout)
        
        self.image_label = ClickableLabel()
        self.image_label.setText("请选择图像文件并开始分析")
        self.image_label.clicked.connect(self.on_image_clicked)
        
        self.instruction_label = QLabel("请按照左上、右上、右下、左下的顺序点击四个角点")
        self.instruction_label.setAlignment(Qt.AlignCenter)
        self.instruction_label.setStyleSheet("color: blue; font-weight: bold;")
        self.instruction_label.hide()
        
        right_layout.addWidget(self.instruction_label)
        right_layout.addWidget(self.image_label, 1)
        
        # 添加到主布局
        main_layout.addWidget(control_panel)
        main_layout.addWidget(right_panel, 1)
        self.setFixedSize(1200, 1200) 
        
    def browse_image(self):
        file_path, _ = QFileDialog.getOpenFileName(
            self, "选择棋盘图像", "", "Image Files (*.png *.jpg *.jpeg *.bmp)")
        if file_path:
            self.image_path = file_path
            self.file_path_edit.setText(file_path)
            self.analyze_btn.setEnabled(True)
            
            # 预览图像
            self.preview_image(file_path)
    
    def preview_image(self, image_path):
        import numpy as np
        import cv2

# 使用 imdecode 支持中文路径
        self.original_image = cv2.imdecode(
            np.fromfile(image_path, dtype=np.uint8),
            cv2.IMREAD_COLOR
        )

        if self.original_image is not None:
            self.display_image = self.original_image.copy()
            self.current_display_image = self.original_image.copy()
            self.update_display_image()
    
    def update_display_image(self, image=None):
        if image is not None:
            display_image = image
            self.current_display_image = image
        else:
            display_image = self.current_display_image
            
        if display_image is not None:
            # 获取QLabel的实际大小
            label_size = self.image_label.size()
            label_width = label_size.width()
            label_height = label_size.height()
            
            # 获取图像原始尺寸
            h, w = display_image.shape[:2]
            
            # 计算保持宽高比的缩放比例
            scale = min(label_width / w, label_height / h) * 0.95  # 稍微缩小一点，留出边距
            new_w = int(w * scale)
            new_h = int(h * scale)
            
            # 缩放图像
            image_resized = cv2.resize(display_image, (new_w, new_h))
            
            # 转换颜色空间用于显示
            image_rgb = cv2.cvtColor(image_resized, cv2.COLOR_BGR2RGB)
            
            # 转换为Qt图像格式
            h_resized, w_resized, ch = image_rgb.shape
            bytes_per_line = ch * w_resized
            qt_image = QImage(image_rgb.data, w_resized, h_resized, bytes_per_line, QImage.Format_RGB888)
            pixmap = QPixmap.fromImage(qt_image)
            
            self.image_label.setPixmap(pixmap)
            self.image_label.original_size = (w, h)  # 保存原始尺寸
            self.image_label.display_size = (new_w, new_h)  # 保存显示尺寸
            self.display_scale = scale
    
    def start_corner_selection(self):
        if not self.image_path:
            QMessageBox.warning(self, "警告", "请先选择图像文件")
            return
        
        # 重置状态
        self.points = []
        self.image_label.reset_clicks()
        self.display_image = self.original_image.copy()
        self.current_display_image = self.original_image.copy()
        self.update_display_image()
        
        # 更新UI状态
        self.analyze_btn.setEnabled(False)
        self.confirm_corners_btn.setEnabled(True)
        self.reset_corners_btn.setEnabled(True)
        self.show_original_btn.setEnabled(False)
        self.show_result_btn.setEnabled(False)
        self.instruction_label.show()
        
        # 更新显示
        self.update_instruction()
    
    def on_image_clicked(self, x, y):
        if not self.confirm_corners_btn.isEnabled():
            return  # 不在选择角点模式
            
        if len(self.points) >= 4:
            QMessageBox.information(self, "提示", "已经选择了4个角点，请点击'确认角点并分析'或'重置角点'")
            return
        
        # 将点击坐标转换为原始图像坐标
        display_w, display_h = self.image_label.display_size
        original_w, original_h = self.image_label.original_size
        
        scale_x = original_w / display_w
        scale_y = original_h / display_h
        
        original_x = int(x * scale_x)
        original_y = int(y * scale_y)
        
        # 确保坐标在图像范围内
        original_x = max(0, min(original_x, original_w - 1))
        original_y = max(0, min(original_y, original_h - 1))
        
        self.points.append((original_x, original_y))
        self.image_label.click_points.append((x, y))
        self.image_label.click_count += 1
        
        # 在显示图像上绘制标记（使用较小的标记）
        cv2.circle(self.current_display_image, (original_x, original_y), 8, (0, 0, 255), -1)
        cv2.putText(self.current_display_image, str(len(self.points)), 
                   (original_x + 12, original_y - 12), 
                   cv2.FONT_HERSHEY_SIMPLEX, 0.8, (255, 255, 255), 2)
        
        self.update_display_image()
        self.update_instruction()
    
    def update_instruction(self):
        point_names = ["左上", "右上", "右下", "左下"]
        current_text = "请按照"
        for i in range(4):
            if i < len(self.points):
                current_text += f"<font color='red'>{point_names[i]}</font>"
            else:
                current_text += point_names[i]
            if i < 3:
                current_text += "、"
        current_text += "的顺序点击四个角点"
        current_text += f" (已选择 {len(self.points)}/4)"
        
        self.instruction_label.setText(current_text)
    
    def confirm_and_analyze(self):
        if len(self.points) != 4:
            QMessageBox.warning(self, "警告", f"需要选择4个角点，当前选择了 {len(self.points)} 个")
            return
        
        try:
            # 获取参数
            board_width = int(self.board_width_edit.text())
            board_height = int(self.board_height_edit.text())
            e = float(self.distance_threshold_edit.text())
            min_count = int(self.min_count_edit.text())
            ord_dis_map = {"曼哈顿距离 (1)": "1", "欧式距离 (2)": "2", "切比雪夫距离 (inf)": "inf"}
            ord_dis = ord_dis_map[self.distance_method_combo.currentText()]
            
            # 执行分析
            result, output_image = self.analyze_chessboard(board_width, board_height, e, min_count, ord_dis)
            self.result_text.setText(result)
            
            # 保存输出图像
            self.output_image = output_image
            
            # 显示分析结果图像
            self.show_result_image()
            
            # 更新UI状态
            self.confirm_corners_btn.setEnabled(False)
            self.reset_corners_btn.setEnabled(False)
            self.analyze_btn.setEnabled(True)
            self.show_original_btn.setEnabled(True)
            self.show_result_btn.setEnabled(True)
            self.instruction_label.hide()
            
        except ValueError as e:
            QMessageBox.critical(self, "错误", f"参数格式错误: 请确保输入的是有效数字")
        except Exception as e:
            QMessageBox.critical(self, "错误", f"分析过程中出现错误: {str(e)}")
    
    def show_original_image(self):
        if self.original_image is not None:
            self.current_display_image = self.original_image.copy()
            # 重新绘制角点标记
            for i, (x, y) in enumerate(self.points):
                cv2.circle(self.current_display_image, (x, y), 8, (0, 0, 255), -1)
                cv2.putText(self.current_display_image, str(i+1), 
                           (x + 12, y - 12), 
                           cv2.FONT_HERSHEY_SIMPLEX, 0.8, (255, 255, 255), 2)
            self.update_display_image()
    
    def show_result_image(self):
        if self.output_image is not None:
            self.current_display_image = self.output_image.copy()
            self.update_display_image()
    
    def reset_corners(self):
        self.points = []
        self.image_label.reset_clicks()
        self.current_display_image = self.original_image.copy()
        self.update_display_image()
        self.update_instruction()
    
    def analyze_chessboard(self, board_width, board_height, e, min_count, ord_dis):
        # 转换为灰度图
        self.gray = cv2.cvtColor(self.original_image, cv2.COLOR_BGR2GRAY)
        
        # 使用四个点计算边界
        pts = np.array(self.points, dtype="float32")
        x, y = np.min(pts[:, 0]), np.min(pts[:, 1])
        x2, y2 = np.max(pts[:, 0]), np.max(pts[:, 1])
        w = x2 - x
        h = y2 - y
        
        # 设置棋盘大小和格子尺寸
        board_size = (board_height, board_width)  # (行数, 列数)
        cell_width = w / (board_size[1] - 1)
        cell_height = h / (board_size[1] - 1)
        top_left = (x - cell_width/2, y - cell_height/2)
        
        # 创建输出图像（带标记的结果）
        output_image = self.original_image.copy()
        
        # 定义棋盘坐标
        letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"[:board_size[1]]
        numbers = list(range(1, board_size[0] + 1))
        black_coords = []
        white_coords = []
        
        # 检测棋子
        for row in range(board_size[0]):
            for col in range(board_size[1]):
                center_x = int(top_left[0] + col * cell_width + cell_width / 2)
                center_y = int(top_left[1] + row * cell_height + cell_height / 2)
                
                # 确保区域在图像范围内
                y_start = max(0, int(center_y - cell_height / 6))
                y_end = min(self.gray.shape[0], int(center_y + cell_height / 6))
                x_start = max(0, int(center_x - cell_width / 6))
                x_end = min(self.gray.shape[1], int(center_x + cell_width / 6))
                
                if y_end <= y_start or x_end <= x_start:
                    continue
                    
                cell_region = self.gray[y_start:y_end, x_start:x_end]
                
                if cell_region.size == 0:
                    continue
                    
                mean_val = np.mean(cell_region)
                if mean_val < 150:  # 黑子
                    black_coords.append((col + 1, row + 1))
                    cv2.circle(output_image, (center_x, center_y), int(cell_width / 4), (0, 0, 255), -1)
                elif 238 < mean_val < 256:  # 白子
                    white_coords.append((col + 1, row + 1))
                    cv2.circle(output_image, (center_x, center_y), int(cell_width / 4), (0, 255, 255), 2)
        
        # 距离计算函数
        def get_distance(coord1, coord2, ord_dis):
            if ord_dis == 'inf':
                return max(abs(coord1[0] - coord2[0]), abs(coord1[1] - coord2[1]))
            if ord_dis == '1':
                return abs(coord1[0] - coord2[0]) + abs(coord1[1] - coord2[1])
            if ord_dis == '2':
                return np.sqrt(abs(coord1[0] - coord2[0]) ** 2 + abs(coord1[1] - coord2[1]) ** 2)
        
        # 查找簇的函数
        def find_clusters(coords, distance_threshold, min_count, ord_dis):
            clusters = []
            visited = set()
            isolated_points = []
            
            for i in range(len(coords)):
                if i in visited:
                    continue
                
                current_point = coords[i]
                nearby_points = []
                
                for j in range(len(coords)):
                    if i != j and j not in visited:
                        distance = get_distance(current_point, coords[j], ord_dis)
                        if distance <= distance_threshold:
                            nearby_points.append(coords[j])
                
                if len(nearby_points) >= min_count:
                    cluster = {'core': [current_point], 'boundary': []}
                    visited.add(i)
                    
                    potential_core_points = nearby_points.copy()
                    
                    while potential_core_points:
                        point = potential_core_points.pop()
                        point_index = coords.index(point)
                        
                        if point_index in visited:
                            continue
                            
                        visited.add(point_index)
                        
                        new_nearby_points = []
                        for k in range(len(coords)):
                            if k != point_index and k not in visited:
                                distance = get_distance(point, coords[k], ord_dis)
                                if distance <= distance_threshold:
                                    new_nearby_points.append(coords[k])
                        
                        if len(new_nearby_points) >= min_count:
                            cluster['core'].append(point)
                            potential_core_points.extend(
                                [coords[j] for j in range(len(coords)) 
                                 if coords[j] in new_nearby_points and j not in visited])
                        else:
                            cluster['boundary'].append(point)
                    
                    clusters.append(cluster)
                else:
                    isolated_points.append(current_point)
            
            return clusters, isolated_points
        
        # 查找簇
        black_clusters, black_isolated = find_clusters(black_coords, e, min_count, ord_dis)
        white_clusters, white_isolated = find_clusters(white_coords, e, min_count, ord_dis)
        
        # 在输出图像上标记簇的核心点和边界点
        core_color = (0, 255, 0)  # 绿色
        boundary_color = (255, 0, 0)  # 蓝色
        
        # 标记黑子簇的核心点和边界点
        for cluster in black_clusters:
            for core in cluster['core']:
                center_x = int(top_left[0] + (core[0] - 1) * cell_width + cell_width / 2)
                center_y = int(top_left[1] + (core[1] - 1) * cell_height + cell_height / 2)
                cv2.drawMarker(output_image, (center_x, center_y), core_color, cv2.MARKER_CROSS, 20, 3)
            
            for boundary in cluster['boundary']:
                center_x = int(top_left[0] + (boundary[0] - 1) * cell_width + cell_width / 2)
                center_y = int(top_left[1] + (boundary[1] - 1) * cell_height + cell_height / 2)
                cv2.circle(output_image, (center_x, center_y), 15, boundary_color, 3)
        
        # 标记白子簇的核心点和边界点
        for cluster in white_clusters:
            for core in cluster['core']:
                center_x = int(top_left[0] + (core[0] - 1) * cell_width + cell_width / 2)
                center_y = int(top_left[1] + (core[1] - 1) * cell_height + cell_height / 2)
                cv2.drawMarker(output_image, (center_x, center_y), core_color, cv2.MARKER_CROSS, 20, 3)
            
            for boundary in cluster['boundary']:
                center_x = int(top_left[0] + (boundary[0] - 1) * cell_width + cell_width / 2)
                center_y = int(top_left[1] + (boundary[1] - 1) * cell_height + cell_height / 2)
                cv2.circle(output_image, (center_x, center_y), 15, boundary_color, 3)
        
        # 格式化输出结果
        result = []
        result.append("=== 棋盘棋子分析结果 ===\n")
        result.append(f"棋盘尺寸: {board_width} x {board_height}\n")
        result.append(f"参数: 距离阈值={e}, 最小计数={min_count}, 距离方法={ord_dis}\n")
        
        result.append("Black clusters:")
        if not black_clusters:
            result.append("No black clusters found.")
        else:
            for idx, cluster in enumerate(black_clusters):
                result.append(f"簇 {idx + 1}:")
                core_points = [f"'{letters[core[0] - 1]}{core[1]}'" for core in cluster['core']]
                boundary_points = [f"'{letters[boundary[0] - 1]}{boundary[1]}'" for boundary in cluster['boundary']]
                result.append(f"  核心点: [{', '.join(core_points)}]")
                result.append(f"  边缘点: [{', '.join(boundary_points)}]")
        
        result.append("\nWhite clusters:")
        if not white_clusters:
            result.append("No white clusters found.")
        else:
            for idx, cluster in enumerate(white_clusters):
                result.append(f"簇 {idx + 1}:")
                core_points = [f"'{letters[core[0] - 1]}{core[1]}'" for core in cluster['core']]
                boundary_points = [f"'{letters[boundary[0] - 1]}{boundary[1]}'" for boundary in cluster['boundary']]
                result.append(f"  核心点: [{', '.join(core_points)}]")
                result.append(f"  边缘点: [{', '.join(boundary_points)}]")
        
        if black_isolated:
            black_isolated_str = ", ".join([f"{letters[point[0] - 1]}{point[1]}" for point in black_isolated])
            result.append(f"\nBlack isolated points: {black_isolated_str}")
        else:
            result.append("\nNo black isolated points found.")
            
        if white_isolated:
            white_isolated_str = ", ".join([f"{letters[point[0] - 1]}{point[1]}" for point in white_isolated])
            result.append(f"White isolated points: {white_isolated_str}")
        else:
            result.append("No white isolated points found.")
        
        return "\n".join(result), output_image
    
    def clear_results(self):
        self.result_text.clear()
        self.reset_corners()
        self.image_label.clear()
        self.image_label.setText("请选择图像文件并开始分析")
        self.file_path_clear()
        self.instruction_label.hide()
        self.show_original_btn.setEnabled(False)
        self.show_result_btn.setEnabled(False)
    
    def file_path_clear(self):
        self.file_path_edit.clear()
        self.image_path = ""
        self.analyze_btn.setEnabled(False)

def main():
    app = QApplication(sys.argv)
    window = ChessboardAnalyzer()
    window.show()
    sys.exit(app.exec_())

if __name__ == "__main__":
    main()
