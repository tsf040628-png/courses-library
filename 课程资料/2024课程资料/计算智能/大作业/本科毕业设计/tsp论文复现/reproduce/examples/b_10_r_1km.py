import matplotlib.pyplot as plt
import numpy as np
import math
import random
import time
import pickle as pkl
import elkai
from sklearn.cluster import KMeans
import os
import gc
os.environ["OMP_NUM_THREADS"] = '1'         #防止内存泄露
def generate_map(num_buildings, x_range, y_range):
    random.seed(seed)
    building_map = {}
    for i in range(num_buildings):
        x = round(random.uniform(x_range[0], x_range[1]), 1)
        y = round(random.uniform(y_range[0], y_range[1]), 1)
        building_map[str(i)] = [x, y]
    return building_map
def add_domain_intersections(building_map, domain_radius):
    # domain_map = {}
    domain_points = []
    for key, value in building_map.items():
        x, y = value
        for k, v in building_map.items():
            if k != key:
                distance = math.sqrt((x - v[0]) ** 2 + (y - v[1]) ** 2)
                if distance/2 < domain_radius:
                    chord_distance = math.sqrt(4 * domain_radius ** 2 - distance ** 2)
                    middle_x=(x+v[0])/2
                    middle_y=(y+v[1])/2
                    theta=math.atan(abs((x - v[0])/(y - v[1])))
                    intersection_x1 = middle_x + chord_distance/2 * math.cos(theta)
                    intersection_y1 = middle_y- chord_distance/2*math.sin(theta)
                    intersection_x2 = middle_x - chord_distance/2 * math.cos(theta)
                    intersection_y2 = middle_y +chord_distance/2*math.sin(theta)
                    if [intersection_x1, intersection_y1] not in domain_points:
                        domain_points.append([intersection_x1, intersection_y1])
                    if [intersection_x2, intersection_y2] not in domain_points:
                        domain_points.append([intersection_x2, intersection_y2])
                elif distance/2 == domain_radius:
                    if [(x+v[0])/2,(y+v[1])/2] not in domain_points:
                        domain_points.append([(x+v[0])/2,(y+v[1])/2])
        # domain_map[key] = {
        #     'coordinate': [x, y],
        #     'domain_points': domain_points
        # }

    return domain_points


def cal_distance(point1, point2):
    return np.linalg.norm(np.array(point1) - np.array(point2))


def select_candidate_points(candidate_points, coordinates, RADIUS, Num):
    candidate_dict = {}
    for i, coord in enumerate(candidate_points):
        connected_sensors = set()
        for j, building_coord in enumerate(coordinates):
            if cal_distance(coord, building_coord) <= RADIUS:
                connected_sensors.add(j)

        candidate_dict[i] = {
            'coordinate': coord,
            'connected_sensors': connected_sensors
        }

    sorted_candidates = sorted(candidate_dict.items(), key=lambda x: len(x[1]['connected_sensors']), reverse=True)

    selected_points = set()
    covered_sensors = set()
    for idx, candidate in sorted_candidates:
        if len(selected_points) == Num:
            break

        if not candidate['connected_sensors'].issubset(covered_sensors):
            selected_points.add(idx)
            covered_sensors.update(candidate['connected_sensors'])

    selected_coordinates = [candidate_points[idx] for idx in selected_points]

    return selected_coordinates

# 创建日志文件
filelist = [ f for f in os.listdir(".") if f.endswith(".log") ]
for f in filelist:
    os.remove(f)
def gen2log(population,logfile_path):
    with open(logfile_path, 'a') as logfile:
        logfile.write (population[4])
        logfile.write (' {0:10.2f}       '.format(population[0]*-1))
        logfile.write(' {0:10.2f}       '.format(population[1]*-1))
        logfile.write(str(population[3][2]))
        logfile.write('\t')
        for i in range(population[3][1]):
            for j in range(len(population[2][i])-1):
                logfile.write("{}->".format(population[2][i][j]))
            logfile.write("{}".format(population[2][i][j+1]))
            logfile.write('\t')
        logfile.write("\n")

# logfile = open("logfile.log","w")
## 遗传算法
#step1 计算适应度：导入tsp_bnb计算模块计算行程成本

## bnb计算tsp模块
# 计算邻接矩阵，输入建筑坐标（list）
def calculate_adjacency_matrix(coordinates):
    num_points = len(coordinates)
    adjacency_matrix = np.zeros((num_points, num_points))

    for i in range(num_points):
        for j in range(i + 1, num_points):
            # Calculate Euclidean distance between points i and j
            distance = np.sqrt((coordinates[i][0] - coordinates[j][0])**2 + (coordinates[i][1] - coordinates[j][1])**2)

            # Assign the distance to the adjacency matrix symmetrically
            adjacency_matrix[i][j] = distance
            adjacency_matrix[j][i] = distance

    return adjacency_matrix

#利用tsp_bnb模块和个体的变量，计算个体适应度
def fitness(Trip_num,battery_num,Trips,Trips_coordinates):
    global N,final_res,final_path
    battery=Battery[battery_num]
    final_path_tot=[]
    final_res_tot=0
    t_charge=0
    position=0
    #悬停功率
    p_hov=48.11*(battery[3]+0.958)**1.5
    v_0=(battery[3]+0.958)**0.5*4.811
    coefficients = [1, 1.56, 80.988, 0, -v_0**4]  # Example coefficients
    v_i = cal_quartic_positive_real_roots(coefficients)
    #前飞功率,前飞速度固定为9m/s,数据传输速率为15mb/s
    p_fwd=(battery[3]+0.958)*10*(9*0.08715+v_i[0])
    for i in range(Trip_num):
        N=len(Trips[i])
        ##重置结果变量
        final_path = [None] * (N + 1)  # 数组存储最终的结果，也就是无人机路径
        final_res = maxsize  # 存储最短路径的最终总权重
        adj = calculate_adjacency_matrix(Trips_coordinates[i])
        if N!=2:
            #TSP(adj)
            final_path = elkai.DistanceMatrix(adj).solve_tsp()
            final_res = elkai.utils.path_distance(final_path,adj)
            for j in range(N + 1):
                final_path[j]=Trips[i][final_path[j]]
        elif N==2:
            final_path[:2]=Trips[i][:]
            final_path[2]=Trips[i][0]
            final_res=adj[0][1]*2
        final_path_tot.append(final_path)
        final_res_tot+=final_res
        # 约束条件三
        p_num=len(Trips[i])
        cost_e_t=p_fwd*final_res/9+p_hov*241.7*p_num/15
        b_e=battery[0] * battery[1]/1000*3600
        if b_e<cost_e_t:
            position=1
        #假设每次启程前都充满电65w充电头，计算每次行程后的充电时间
        t_charge +=cost_e_t/65
    # 无人机前飞和悬停功耗成本
    cost_bk_tot=0.00133*(p_fwd*final_res_tot/9+p_hov*241.7*len(points)/15)
    # 目标函数一：总成本,可以在这上面加惩罚项
    cost_tot=cost_bk_tot+battery[4]+Uav_cost*Uav_num
    # 目标函数二：时间成本
    t_tot=final_res_tot/9+16.11*len(points)+t_charge
    t_tot=t_tot/60   #分钟单位   保持两个目标函数同一量级
    # cost_tot=math.log10(cost_tot)
    # cost_tot=cost_tot/10
    # t_tot=math.log10(t_tot)
    if  battery[0] * battery[1]/1000/p_fwd/8*3600*9 < max(adjacency_matrix[final_path_tot[0][0]])*2 or battery[0]*battery[1]*battery[2]/1000/8 < max(p_hov,p_fwd) or position==1 or Trip_num==1:
        cost_tot+=10000
        t_tot+=10000
    cost_tot=cost_tot*-1
    t_tot=t_tot*-1
    return cost_tot,t_tot,final_path_tot
#step2 初始化种群 也是最难的一步

def newborn(gen):
    global population_num
    population_num+=1
    return [0,0,[],gen,'%06d' %population_num]

def breed_random():
    #约束条件：起点不能是边缘（无人机最大行程有限规定为1600m）、行程数目必须大于2（无人机电池一次只能走1000m）
    #       电池必须选容量大的？
    Start_point=random.choice(points)
    # # 从列表中随机选择一个数，直到不是2，1或9为止
    # while Start_point in [2, 3, 4,9]:
    #     Start_point = random.choice(points)
    # Start_point=random.choice([0,1,5,7,8])    #约束条件一，观察邻接矩阵，不选大于800的点为起点
    battery_num=random.randint(0,18)    ##约束条件二，剔除发电功率无法满足前飞和悬停的电池
    # while Battery[battery_num][0] * Battery[battery_num][1] / Battery[battery_num][2] < max(147.33, (Battery[battery_num][3] + 0.94) ** 1.5 * 29.28):
    #     battery_num = random.randint(0, 18)
    Trip_num=random.randint(1,Num-1)
    # Trip_num=random.randint(3,Num-1)    ##约束条件三,保证电量可以支持走过每次行程都能

    pts = points[:]
    # 按飞行次数对建筑进行随机分组
    random.shuffle(pts)
    Trips = [[Start_point] for _ in range(Trip_num)]  # 具体分组方案
    for point in pts:
        if point != Start_point:
            Trip = random.choice(Trips)
            Trip.append(point)
    #确保每组都至少两个
    for Trip in Trips:
        if len(Trip) == 1:
            #Trips.remove(Trip)  错的，不能在迭代过程中改变迭代对象
            Trip_num =Trip_num-1
    Trips = [trip for trip in Trips if len(trip) > 1]
    # 根据给定的key输出相应的坐标并保存为列表
    Trips_coordinates = []
    for sublist in Trips:
        Trip_coordinates = [Map[str(key)] for key in sublist]
        Trips_coordinates.append(Trip_coordinates)
    child=[Start_point,Trip_num,battery_num,Trips,Trips_coordinates]
    return newborn(child)

def populate():
    population = [[0,0,[],[],""] for _ in range(0,population_size)]
    for i in range (0,population_size):
        population[i] = breed_random()
        population[i][0],population[i][1],population[i][2] = fitness(population[i][3][1],\
                                                    population[i][3][2],population[i][3][3],\
                                                    population[i][3][4])      # set fittness
        # print (i,population[i][4],population[i][0],population[i][1])
        gen2log(population[i], logfile)
    return population

def eval_fitness(population):
    for i in range (0,population_size):          # evaluate fitness
        population[i][0],population[i][1],population[i][2] = fitness(population[i][3][1],\
                                                    population[i][3][2],population[i][3][3],\
                                                    population[i][3][4])      # set fittness
        #print (i,population[i][4],population[i][0],population[i][1])
        gen2log(population[i], logfile)
#step4:进化操作
def breed_crossover_mutate(motherp,fatherp,mutation_probability=0.1):
    mother=motherp[3]
    father=fatherp[3]
    if random.random() > mutation_probability:
        #交叉操作，交叉率为1
        child_Start_point=random.randint(min(mother[0],father[0]),max(mother[0],father[0]))
        child_battery_num = random.randint(min(mother[2],father[2]),max(mother[2],father[2]))
        child_Trip_num = random.randint(min(mother[1],father[1]),max(mother[1],father[1]))
        pts = points[:]
        # 按飞行次数对建筑进行随机分组
        random.shuffle(pts)
        child_Trips = [[child_Start_point] for _ in range(child_Trip_num)]  # 具体分组方案
        for point in pts:
            if point != child_Start_point:
                Trip = random.choice(child_Trips)
                Trip.append(point)
        # 确保每组都至少两个
        for Trip in child_Trips:
            if len(Trip) == 1:
                # Trips.remove(Trip)  错的，不能在迭代过程中改变迭代对象
                child_Trip_num = child_Trip_num - 1
        child_Trips = [trip for trip in child_Trips if len(trip) > 1]
        # 根据给定的key输出相应的坐标并保存为列表
        child_Trips_coordinates = []
        for sublist in child_Trips:
            child_Trip_coordinates = [Map[str(key)] for key in sublist]
            child_Trips_coordinates.append(child_Trip_coordinates)
        child = [child_Start_point, child_Trip_num, child_battery_num, child_Trips, child_Trips_coordinates]
    else:#变异操作
        Start_point = random.choice(points)
        battery_num = random.randint(0, 18)
        Trip_num = random.randint(1, Num - 1)
        pts = points[:]
        # 按飞行次数对建筑进行随机分组
        random.shuffle(pts)
        Trips = [[Start_point] for _ in range(Trip_num)]  # 具体分组方案
        for point in pts:
            if point != Start_point:
                Trip = random.choice(Trips)
                Trip.append(point)
        # 确保每组都至少两个
        for Trip in Trips:
            if len(Trip) == 1:
                # Trips.remove(Trip)  错的，不能在迭代过程中改变迭代对象
                Trip_num = Trip_num - 1
        Trips = [trip for trip in Trips if len(trip) > 1]
        # 根据给定的key输出相应的坐标并保存为列表
        Trips_coordinates = []
        for sublist in Trips:
            Trip_coordinates = [Map[str(key)] for key in sublist]
            Trips_coordinates.append(Trip_coordinates)
        child = [Start_point, Trip_num, battery_num, Trips, Trips_coordinates]

    return newborn(child)


#快速非支配排序
def fast_non_dominated_sort(values1, values2):
    # 初始化一些变量和列表
    S=[[] for i in range(0,len(values1))]
    front = [[]]
    n=[0 for i in range(0,len(values1))]
    rank = [0 for i in range(0, len(values1))]
    # 对每个解进行循环
    for p in range(0,len(values1)):
        S[p]=[]    #记录每个个体的支配解
        n[p]=0     #记录每个个体被支配数
        # 与其他每个解进行比较
        for q in range(0, len(values1)):
            if (values1[p] > values1[q] and values2[p] > values2[q]) or (values1[p] >= values1[q] and values2[p] > values2[q]) or (values1[p] > values1[q] and values2[p] >= values2[q]):
                if q not in S[p]:
                    S[p].append(q)
            elif (values1[q] > values1[p] and values2[q] > values2[p]) or (values1[q] >= values1[p] and values2[q] > values2[p]) or (values1[q] > values1[p] and values2[q] >= values2[p]):
                n[p] = n[p] + 1
        # 如果解p不被其他解支配，则为第一层非支配解
        if n[p]==0:
            rank[p] = 0
            if p not in front[0]:
                front[0].append(p)

    i = 0
    # 循环直到所有解被分配到不同的层
    while(front[i] != []):
        Q=[]
        for p in front[i]:
            for q in S[p]:
                n[q] =n[q] - 1
                if( n[q]==0):
                    rank[q]=i+1
                    if q not in Q:
                        Q.append(q)
        i = i+1
        front.append(Q)

    del front[len(front)-1]
    return front

#计算同一等级上个体的拥挤度
def crowding_distance(values1, values2, front):
    distance = [0 for i in range(0,len(front))]
    sorted1 = sort_by_values(front, values1[:])
    sorted2 = sort_by_values(front, values2[:])
    #同一等级的首尾拥挤度都是无穷
    distance[0] = 4444444444444444
    distance[len(front) - 1] = 4444444444444444
    #其他个体的拥挤度计算，计算公式为左右邻接点长方形周长
    for k in range(1,len(front)-1):
        distance[k] = distance[k]+ abs((values1[sorted1[k+1]] - values2[sorted1[k-1]]))#/(max(values1)-min(values1))
    for k in range(1,len(front)-1):
        distance[k] = distance[k]+ abs((values1[sorted2[k+1]] - values2[sorted2[k-1]]))#/(max(values2)-min(values2))
    return distance
#Function to find index of list
def index_of(a,list):
    for i in range(0,len(list)):
        if list[i] == a:
            return i
    return -1
#Function to sort by values
def sort_by_values(list1, values):
    sorted_list = []
    while(len(sorted_list)!=len(list1)):
        if index_of(min(values),values) in list1:
            sorted_list.append(index_of(min(values),values))
        values[index_of(min(values),values)] = math.inf
    return sorted_list
# 保存变量数据—一覆盖式
def save_variables (variables, filename):
    # # 将列表对象序列化为字节对象
    # bytes_data = pkl.dumps(variables)
    #
    # # 将字节对象写入文件
    # with open(filename, 'wb') as file:
    #     file.write(bytes_data)
    with open(filename, 'wb') as f:
        pkl.dump(variables,f)#保存变量
#读取变量数据，返回变量
def load_variables(filename):
    try:
        with open(filename, 'rb') as f:
            variables = pkl.load(f)
    except (FileNotFoundError, EOFError,pkl.UnpicklingError):# 检查错误类型
        print("Error: Unable to load variables from file.")
        variables = None
    return variables
# a, b= 1, 2
# data = {"a": a, "b" : b}
# #假设上次运行程序的结果
# print(a, b)
# # 结果是：12
# save_variables(data， "data.pk1")
# # 保存数据
# data = None
# # 假设程序退出时清空变量了
# print(data)
# # 结果为None，说明变量已经被清空了
# data = load_variables("data. pkl")
# # 再次运行程序时读取变量
# a, b = data["a"], data["b"]
# #°还原变量
# print(a, b)
# # 结果是：1'2，说明还原了上次运行程序的结果啦
def cal_quartic_positive_real_roots(args_list):
    a, b, c, d, e = args_list

    D = 3*pow(b,2) - 8*a*c
    E = -pow(b, 3) + 4*a*b*c - 8*pow(a, 2)*d
    F = 3*pow(b, 4) + 16*pow(a, 2)*pow(c, 2) - 16*a*pow(b, 2)*c + 16*pow(a, 2)*b*d - 64*pow(a, 3)*e

    A = D**2 - 3*F
    B = D*F - 9*pow(E, 2)
    C = F**2 - 3*D*pow(E, 2)

    delta = B**2 - 4*A*C  # Total discriminant

    if delta > 0:
        z1 = A*D + 3*(( -B + math.sqrt(delta))/2.0)
        z2 = A * D + 3 * ((-B - math.sqrt(delta)) / 2.0)

        z = D**2 - D*(np.sign(z1)*pow(abs(z1), 1.0/3.0) + np.sign(z2)*pow(abs(z2), 1.0/3.0)) + \
            (np.sign(z1)*pow(abs(z1), 1.0/3.0) + np.sign(z2)*pow(abs(z2), 1.0/3.0))**2 - 3*A

        x1 = (-b + np.sign(E)*math.sqrt((D + np.sign(z1)*pow(abs(z1), 1.0/3.0) + np.sign(z2)*pow(abs(z2), 1.0/3.0))/3.0)
              + math.sqrt((2*D - np.sign(z1)*pow(abs(z1), 1.0/3.0) - np.sign(z2)*pow(abs(z2), 1.0/3.0)
                 + 2*math.sqrt(z))/3.0))/(4*a)
        x2 = (-b + np.sign(E)*math.sqrt((D + np.sign(z1)*pow(abs(z1), 1.0/3.0) + np.sign(z2)*pow(abs(z2), 1.0/3.0))/3.0)
              - math.sqrt((2*D - np.sign(z1)*pow(abs(z1), 1.0/3.0) - np.sign(z2)*pow(abs(z2), 1.0/3.0)
                 + 2*math.sqrt(z))/3.0))/(4*a)

        # Return only the positive real roots
        return [root for root in [x1, x2] if root > 0]

    # Handle other cases and return an empty list for non-positive real roots
    return []
#1km×1km范围，11个传感器
b_density=10
R=1
num_buildings = b_density*R*R+1

Range=R*1000
x_range = (0, Range)
y_range = (0, Range)
seed = 130  # Specify the random seed
Map = generate_map(num_buildings, x_range, y_range)
# ##  常量
# Map={'0':[544.4,534.4],'1':[500,501],'2':[600,500],'3':[200,200]}   #建筑坐标
coordinates = np.array(list(Map.values()))   #建筑坐标
points=[i for i in range(len(coordinates))]         #建筑标号
Num=len(points)                #建筑个数
maxsize = float('inf')      # 声明变量 maxsize 并初始化为正无穷
population_size=200     #种群大小100 0
niteration=100     #迭代次数
Battery=[[11.1, 350, 70, 0.11, 8.12],   #电池种类
         [11.1, 450, 70, 0.12, 12.18],   #U  C(Ah)   C^rate  m_b  Price
         [11.1, 1000, 70, 0.32, 14.77],
         [11.1, 2200, 25, 0.18, 15.12],
         [11.1, 1500, 100, 0.14, 17.03],
         [11.1, 2200, 25, 0.41, 18.62],
         [11.1, 2700, 30, 0.23, 20.45],
         [11.1, 2200, 25, 0.29, 20.82],
         [7.4, 6000, 40, 0.21, 24.76],
         [7.4, 5000, 50, 0.20, 36.50],
         [11.1, 7000, 40, 0.41, 40.90],
         [22.2, 3200, 60, 0.51, 48.60],
         [11.1, 3000, 30, 0.28, 53.73],
         [14.8, 6000, 50, 0.59, 56.70],
         [22.2, 5000, 75, 0.88, 61.02],
         [22.2, 8000, 60, 1.24, 85.59],
         [22.2, 10000, 25, 1.37, 109.08],
         [22.2, 20000, 25, 1.50, 148.64],
         [22.2, 22000, 25, 1.77, 198.18]]
# Battery=[[11.1, 350, 70, 0.11, 40.12],   #电池种类
#          [11.1, 450, 70, 0.12, 80.18],   #U  C(Ah)   C^rate  m_b  Price
#          [11.1, 1000, 70, 0.32, 140.77],
#          [11.1, 2200, 25, 0.18, 250.12],
#          [11.1, 1500, 100,  0.14, 170.03],
#          [11.1, 2200, 25, 0.41, 280.62],
#          [11.1, 2700, 30, 0.23, 300.45],
#          [11.1, 2200, 25, 0.29, 200.82],
#          [7.4, 6000, 40, 0.21, 440.76],
#          [7.4, 5000, 50, 0.20, 460.50],
#          [11.1, 7000, 40, 0.41, 600.90],
#          [22.2, 3200, 60, 0.51, 680.60],
#          [11.1, 3000, 30, 0.28, 630.73],
#          [14.8, 6000, 50, 0.59, 760.70],
#          [22.2, 5000, 75, 0.88, 810.02],
#          [22.2, 8000, 60, 1.24, 1050.59],
#          [22.2, 10000, 25, 1.37, 2090.08],
#          [22.2, 20000, 25, 1.50, 3480.64],
#          [22.2, 22000, 25, 1.77, 4980.18]]
Uav_num=1              #规定无人机数量
Uav_cost=526            #单架无人机成本
filename0=f'../results/b_{b_density}_r_{R}km/uav_{Uav_num}/'

# meter_radius=100   #邻域半径为100米
# candidate_coordinates=cal_cadinate(coordinates)#所有的可能收集点
# sort_coordinates=sort_candidate(candidate_coordinates)#所有收集点按照所联系的传感器数量多少从大到小排序
# new_Map=greedy(sort_coordinates)#贪婪算法，直到所有的传感器都与收集点建立联系为止。如果某个收集点所联系的传感器已经全部被覆盖，那么忽略该收集点。
# 定义通信半径 50m
RADIUS = 50

x_coords = [point[0] for letter, point in Map.items()]
y_coords = [point[1] for letter, point in Map.items()]
# 创建一个 Figure and Axes 对象
fig, ax = plt.subplots()

# 对于每个圆心坐标，绘制一个圆
for i in range(len(x_coords)):
    circle = plt.Circle((x_coords[i], y_coords[i]), RADIUS, color='b', fill=False)
    ax.add_patch(circle)

# 设置坐标轴范围
ax.set_xlim([0, Range])
ax.set_ylim([0, Range])
plt.scatter(x_coords, y_coords)
plt.savefig(f'{filename0}before.png')  # 保存图像
# 显示图形
plt.show()

intersection_points=add_domain_intersections(Map,RADIUS)
print(intersection_points)
if intersection_points!=[]:
    candidate_points=np.concatenate([intersection_points,coordinates])
    print(candidate_points)
    new_coordinates = select_candidate_points(candidate_points, coordinates, RADIUS, Num)
    print("选定的建筑坐标为：", new_coordinates)
    # 存储新选择的建筑坐标到字典new_Map中
    Map = {}
    for idx, coord in enumerate(new_coordinates):
        Map[str(idx)] = coord
    coordinates = np.array(list(Map.values()))   #建筑坐标
    points=[i for i in range(len(coordinates))]         #建筑标号
    Num=len(points)                #建筑个数
    print("存储的新建筑坐标为：", Map)



range_pred=KMeans(n_clusters=Uav_num,random_state=9).fit_predict(coordinates)
plt.scatter(coordinates[:,0],coordinates[:,1],c=range_pred)
plt.savefig(f'{filename0}after.png')  # 保存图像
plt.show()

cluster_coordinates = {}  # Dictionary to store coordinates for each cluster
for cluster_no in range(Uav_num):
    cluster_coordinates[cluster_no] = coordinates[range_pred == cluster_no]
for cluster_label, cluster_coords in cluster_coordinates.items():
    print(f'Cluster {cluster_label}:')
    logfile = f"{filename0}logfile_{cluster_label}.log"
    coordinates=cluster_coords
    points = [i for i in range(len(coordinates))]  # 建筑标号
    Num = len(points)  # 建筑个数
    population_num=0
    adjacency_matrix=calculate_adjacency_matrix(coordinates)
    best_cost=[]#记录每一代最小的成本
    best_time=[]#记录每一代最小的时间
    start_time = time.time()
    population=populate()
    # population=load_variables('uav_1_lkh_b_40_r_3km_p_200_i_300_random_0.pkl')
    for k in range (1,niteration):
        print (" ===== iteration: ",k)
        eval_fitness(population)
        p_temp=population[:]
        p_temp.sort(reverse=True)
        best_cost.append(p_temp[0][0]*-1)
        p_temp.sort(key=lambda x: x[1],reverse=True)
        best_time.append(p_temp[0][1]*-1)
        #对个体计算每个的rank和拥挤度
        function1_values = [population[i][0] for i in range(0,population_size)]
        function2_values = [population[i][1] for i in range(0,population_size)]
        non_dominated_sorted_solution = fast_non_dominated_sort(function1_values[:], function2_values[:])
        for valuez in non_dominated_sorted_solution[0]:
            print(population[valuez][4],end=" ")    #输出帕累托前沿个体编号
        print("\n")
        crowding_distance_values = []
        for i in range(0, len(non_dominated_sorted_solution)):
            crowding_distance_values.append(crowding_distance(function1_values[:], function2_values[:], non_dominated_sorted_solution[i][:]))
        # 在初始种群基础上使用交叉变异增加一倍，生成子代种群
        population3 = population[:]


        while(len(population3)!=2*population_size):
            a1 = random.randint(0, population_size - 1)
            b1 = random.randint(0, population_size - 1)
            population3.append(breed_crossover_mutate(population[a1],population[b1]))

        for i in range (0,population_size*2):          # evaluate fitness
            population3[i][0],population3[i][1],population3[i][2] = fitness(population3[i][3][1],\
                                                        population3[i][3][2],population3[i][3][3],\
                                                         population3[i][3][4])      # set fittness
        # 对子代种群进行快速非支配排序
        function1_values2 = [population3[i][0] for i in range(0, 2 * population_size)]
        function2_values2 = [population3[i][1] for i in range(0, 2 * population_size)]
        non_dominated_sorted_solution2 = fast_non_dominated_sort(function1_values2[:], function2_values2[:])
        # 计算子代种群的拥挤度
        crowding_distance_values2 = []
        for i in range(0, len(non_dominated_sorted_solution2)):
            crowding_distance_values2.append(crowding_distance(function1_values2[:], function2_values2[:], non_dominated_sorted_solution2[i][:]))
        # 选择新的种群，保留具有较高拥挤度距离的个体作为下一代种群
        new_population = []
        for i in range(0, len(non_dominated_sorted_solution2)):
            non_dominated_sorted_solution2_1 = [index_of(non_dominated_sorted_solution2[i][j], non_dominated_sorted_solution2[i]) for j in range(0, len(non_dominated_sorted_solution2[i]))]
            front22 = sort_by_values(non_dominated_sorted_solution2_1[:], crowding_distance_values2[i][:])
            front = [non_dominated_sorted_solution2[i][front22[j]] for j in range(0, len(non_dominated_sorted_solution2[i]))]
            front.reverse()
            for value in front:
                new_population.append(value)
                if (len(new_population) == population_size):
                    break
            if (len(new_population) == population_size):
                break
        population = [population3[i] for i in new_population]

        # if k % 100 == 0:
        #     # Trigger garbage collection every 10 iterations
        #     gc.collect()

    print (" ===== iteration: ",niteration)
    eval_fitness(population)
    p_temp = population[:]
    p_temp.sort(reverse=True)
    best_cost.append(p_temp[0][0] * -1)
    p_temp.sort(key=lambda x: x[1], reverse=True)
    best_time.append(p_temp[0][1] * -1)
    function1_values = [population[i][0] for i in range(0, population_size)]
    function2_values = [population[i][1] for i in range(0, population_size)]
    save_variables(population,f'{filename0}uav_{Uav_num}_b_{b_density}_r_{Range}m_p_{population_size}_i_{niteration}_random_{cluster_label}.pkl')
    function1 = [i * -1 for i in function1_values]
    function2 = [j * -1 for j in function2_values]
    plt.xlabel('Objection 1 (dollar)', fontsize=15)
    plt.ylabel('Objection 2 (minute)', fontsize=15)
    plt.scatter(function1, function2,alpha=0.5)
    plt.savefig(f'{filename0}front_{cluster_label}.png')  # 保存图像
    plt.show()
    # 记录结束时间
    end_time = time.time()

    # 计算时间差
    execution_time = end_time - start_time

    # 输出结果
    print(f"代码段执行时间为: {execution_time} 秒")

    ##迭代次数与每代最优目标值1关系绘制模块
    plt.plot(best_cost)
    # plt.semilogy(bestcost)
    plt.xlim(0, niteration-1)
    plt.xlabel('Iterations')
    plt.ylabel('Best Cost')
    plt.title('Genetic Algorithm (GA)')
    plt.grid(True)
    plt.savefig(f'{filename0}BC_Iter_{cluster_label}.png')  # 保存图像
    plt.show()

    ##迭代次数与每代最优目标值2关系绘制模块
    plt.plot(best_time)
    # plt.semilogy(bestcost)
    plt.xlim(0, niteration-1)
    plt.xlabel('Iterations')
    plt.ylabel('Best Time')
    plt.title('Genetic Algorithm (GA)')
    plt.grid(True)
    plt.savefig(f'{filename0}BT_Iter_{cluster_label}.png')  # 保存图像
    plt.show()

    ##路线绘图模块
    # 提取x坐标和y坐标分别存储在两个列表中
    # x_coords = [coord[0] for coord in coordinates]
    # y_coords = [coord[1] for coord in coordinates]
    x_coords = [point[0] for letter,point in Map.items()]
    y_coords = [point[1] for letter,point in Map.items()]
    for j in range(0,10):#population_size
        #print("第{}方案".format(j+1))
        # # 绘制所有点的散点图
        plt.scatter(x_coords, y_coords)
        # 标记字母
        for letter, point in Map.items():
            plt.text(point[0], point[1], letter)
            # plt.scatter(point[0], point[1])

        #bnb计算tsp模块测试
        for i in range(0,population[j][3][1]):
            # 定义一组颜色值
            colors = ['#8A2BE2', '#A52A2A', '#D2691E',
                      '#556B2F', '#8B008B', '#9932CC',
                      '#8B0000', '#8B4513', '#800000',
                      '#6B8E23', '#FF4500', '#DA70D6',
                      '#800080', '#BC8F8F', '#8B4513']
            color=random.choice(colors)
            # 将路径的点按照顺序连接起来
            for k in range(len(population[j][2][i]) - 1):
                # 获取当前点的坐标
                start_coord = coordinates[population[j][2][i][k]]
                end_coord = coordinates[population[j][2][i][k + 1]]
                # 绘制路径线段
                plt.plot([start_coord[0], end_coord[0]], [start_coord[1], end_coord[1]],color=color,linestyle='-')

            # 连接最后一个点和第一个点，形成闭合路径
            start_coord = coordinates[population[j][2][i][-1]]
            end_coord = coordinates[population[j][2][i][0]]
            plt.plot([start_coord[0], end_coord[0]], [start_coord[1], end_coord[1]], color=color,linestyle='-')



        # 设置坐标轴范围
        plt.xlim(0, Range)
        plt.ylim(0, Range)

        # 设置图形标题和坐标轴标签
        plt.title('城市分布图', fontproperties='SimHei')
        plt.xlabel('X-axis')
        plt.ylabel('Y-axis')
        file_name = f'{filename0}route_{cluster_label}_{j+1}.png'  # 使用不同的文件名
        plt.savefig(file_name)  # 保存图像
        plt.show()
        plt.close('all')
        gc.collect()
        #解决matplotilib内存爆炸问题
    # gc.collect()