import matplotlib.pyplot as plt
import random
def pareto_plot(population,population_size):
    function1_values = [population[i][0] for i in range(0, population_size)]
    function2_values = [population[i][1] for i in range(0, population_size)]
    # save_variables(population,'lkh_b_31_r_2km_p_200_i_5000_random_log.pkl')
    function1 = [i * -1 for i in function1_values]
    function2 = [j * -1 for j in function2_values]
    plt.xlabel('Function 1', fontsize=15)
    plt.ylabel('Function 2', fontsize=15)
    plt.scatter(function1, function2, alpha=0.5)
    # plt.savefig(f'C:/Users/ADMIN/Desktop/tsp论文复现/reproduce/pic/论文结果图/NSGAⅡ_constrain_results/random_selection/front.png')  # 保存图像
    plt.show()
def iteration_plot(best_cost,best_time,niteration):
    ##迭代次数与每代最优目标值1关系绘制模块
    plt.plot(best_cost)
    # plt.semilogy(bestcost)
    plt.xlim(0, niteration-1)
    plt.xlabel('Iterations')
    plt.ylabel('Best Cost')
    plt.title('Genetic Algorithm (GA)')
    plt.grid(True)
    # plt.savefig(f'C:/Users/ADMIN/Desktop/tsp论文复现/reproduce/pic/论文结果图/NSGAⅡ_constrain_results/random_selection/BC_Iter.png')  # 保存图像
    plt.show()

    ##迭代次数与每代最优目标值2关系绘制模块
    plt.plot(best_time)
    # plt.semilogy(bestcost)
    plt.xlim(0, niteration-1)
    plt.xlabel('Iterations')
    plt.ylabel('Best Time')
    plt.title('Genetic Algorithm (GA)')
    plt.grid(True)
    # plt.savefig(f'C:/Users/ADMIN/Desktop/tsp论文复现/reproduce/pic/论文结果图/NSGAⅡ_constrain_results/random_selection/BT_Iter.png')  # 保存图像
    plt.show()
def route_plot(Map,coordinates,population_size,population):
    ##路线绘图模块
    # 提取x坐标和y坐标分别存储在两个列表中
    x_coords = [coord[0] for coord in coordinates]
    y_coords = [coord[1] for coord in coordinates]

    for j in range(0,population_size):
        #print("第{}方案".format(j+1))
        # 绘制所有点的散点图
        plt.scatter(x_coords, y_coords)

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

        # 标记字母
        for letter, point in Map.items():
            plt.text(point[0], point[1], letter)

        # 设置坐标轴范围
        plt.xlim(0, 2000)
        plt.ylim(0, 2000)

        # 设置图形标题和坐标轴标签
        plt.title('城市分布图', fontproperties='SimHei')
        plt.xlabel('X-axis')
        plt.ylabel('Y-axis')
        file_name = f'C:/Users/ADMIN/Desktop/tsp论文复现/reproduce/pic/论文结果图/NSGAⅡ_constrain_results/random_selection/route_{j+1}.png'  # 使用不同的文件名
        # plt.savefig(file_name)  # 保存图像
        plt.show()