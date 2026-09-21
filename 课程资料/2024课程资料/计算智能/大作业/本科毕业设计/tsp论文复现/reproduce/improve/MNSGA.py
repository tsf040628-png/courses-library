import matplotlib.pyplot as plt
import numpy as np
import math
import random
import os
import time
import pickle as pkl
import elkai
import plot

def generate_map(num_buildings, x_range, y_range):
    random.seed(seed)
    building_map = {}
    for i in range(num_buildings):
        x = round(random.uniform(x_range[0], x_range[1]), 1)
        y = round(random.uniform(y_range[0], y_range[1]), 1)
        building_map[str(i)] = [x, y]
    return building_map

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

def fitness(Trip_num,battery_num,Trips,Trips_coordinates,adjacency_matrix):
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
        b_e=battery[0] * battery[1]/1000/8*3600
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
    t_tot=t_tot/60   #分钟单位   log保持两个目标函数同一量级
    cost_tot=math.log10(cost_tot)
    t_tot=math.log10(t_tot)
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

def breed_random(points,Num):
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

def populate(points,Num,adjacency_matrix,logfile):
    population = [[0,0,[],[],""] for _ in range(0,population_size)]
    for i in range (0,population_size):
        population[i] = breed_random(points,Num)
        population[i][0],population[i][1],population[i][2] = fitness(population[i][3][1],\
                                                    population[i][3][2],population[i][3][3],\
                                                    population[i][3][4],adjacency_matrix)      # set fittness
        # print (i,population[i][4],population[i][0],population[i][1])
        gen2log(population[i], logfile)
    return population

def eval_fitness(population,adjacency_matrix,logfile):
    for i in range (0,population_size):          # evaluate fitness
        population[i][0],population[i][1],population[i][2] = fitness(population[i][3][1],\
                                                    population[i][3][2],population[i][3][3],\
                                                    population[i][3][4],adjacency_matrix)      # set fittness
        #print (i,population[i][4],population[i][0],population[i][1])
        gen2log(population[i], logfile)
#step4:进化操作
def breed_crossover_mutate(points,Num,motherp,fatherp,mutation_probability=0.1):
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

#3km×3km范围，31个建筑（tsp_bnb做遗传算法适应度的数目上限）
num_buildings = 91
x_range = (0, 3000)
y_range = (0, 3000)
seed = 130  # Specify the random seed
Map = generate_map(num_buildings, x_range, y_range)
# ##  常量
# Map={'0':[544.4,534.4],'1':[501.5,501.2],'2':[869.0,211.4],
# '3':[793.5,829.9],'4':[813.4,851.1],'5':[642.6,404.6],
# '6':[954.5,434.8],'7':[488.5,431.8],'8':[626.4,552.3],
# '9':[980.5,410.6],'10':[85.0,347.2]}   #建筑坐标
coordinates = np.array(list(Map.values()))   #建筑坐标
points=[i for i in range(len(coordinates))]         #建筑标号
Num=len(points)                #建筑个数
maxsize = float('inf')      # 声明变量 maxsize 并初始化为正无穷
population_size=200     #种群大小100 0
niteration=1000        #迭代次数
Battery=[[11.1, 350, 70, 0.11, 40.12],   #电池种类
         [11.1, 450, 70, 0.12, 80.18],   #U  C(Ah)   C^rate  m_b  Price
         [11.1, 1000, 70, 0.32, 140.77],
         [11.1, 2200, 25, 0.18, 250.12],
         [11.1, 1500, 100, 0.14, 170.03],
         [11.1, 2200, 25, 0.41, 280.62],
         [11.1, 2700, 30, 0.23, 300.45],
         [11.1, 2200, 25, 0.29, 200.82],
         [7.4, 6000, 40, 0.21, 440.76],
         [7.4, 5000, 50, 0.20, 460.50],
         [11.1, 7000, 40, 0.41, 600.90],
         [22.2, 3200, 60, 0.51, 680.60],
         [11.1, 3000, 30, 0.28, 630.73],
         [14.8, 6000, 50, 0.59, 760.70],
         [22.2, 5000, 75, 0.88, 810.02],
         [22.2, 8000, 60, 1.24, 1050.59],
         [22.2, 10000, 25, 1.37, 2090.08],
         [22.2, 20000, 25, 1.50, 3480.64],
         [22.2, 22000, 25, 1.77, 4980.18]]
Uav_num=2               #规定无人机数量
Uav_cost=526            #单架无人机成本
#创建日志文件
filelist = [ f for f in os.listdir(".") if f.endswith(".log") ]
for f in filelist:
    os.remove(f)
# logfile = open("logfile.log","w")
adjacency_matrix=calculate_adjacency_matrix(coordinates)

for uav in range(Uav_num):
    logfile = f"logfile_{Uav_num}.log"
    #记录种群内个体数目
    population_num=0
    #记录结果变量
    best_cost=[]#记录每一代最小的成本
    best_time=[]#记录每一代最小的时间
    start_time = time.time()
    population=populate(points,Num,adjacency_matrix,logfile)
    # population=load_variables('population_200_i_2000.pkl')

    #迭代开始
    for k in range (1,niteration):
        print (" ===== iteration: ",k)
        eval_fitness(population,adjacency_matrix,logfile)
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
            population3.append(breed_crossover_mutate(points,Num,population[a1],population[b1]))

        for i in range (0,population_size*2):          # evaluate fitness
            population3[i][0],population3[i][1],population3[i][2] = fitness(population3[i][3][1],\
                                                        population3[i][3][2],population3[i][3][3],\
                                                         population3[i][3][4],adjacency_matrix)      # set fittness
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

    print (" ===== iteration: ",niteration)
    eval_fitness(population,adjacency_matrix,logfile)
    p_temp = population[:]
    p_temp.sort(reverse=True)
    best_cost.append(p_temp[0][0] * -1)
    p_temp.sort(key=lambda x: x[1], reverse=True)
    best_time.append(p_temp[0][1] * -1)

    # 记录结束时间
    end_time = time.time()
    # 计算时间差
    execution_time = end_time - start_time
    # 输出结果
    print(f"代码段执行时间为: {execution_time} 秒")

    plot.pareto_plot(population,population_size)
    plot.iteration_plot(best_cost,best_time,niteration)
    plot.route_plot(Map,coordinates,population_size,population)


