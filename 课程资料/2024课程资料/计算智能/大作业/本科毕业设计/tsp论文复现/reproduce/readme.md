# 行程规划与电池配置组合优化

# 行程规划模块

> 用 Python3 来解决旅行商问题，采用分支和界限（Branch and Bound）算法。

- tsp_bnb.py

  - Imports

    ``` pyhton
    import math
    ```

  - Body

    - execute

      > 输入：图的邻接矩阵 adj、结点数 N
      >
      > 输出：最终路径 final_path、访问状态 visited、最终总权重 final_res

      ```python
      # Driver code
      # Adjacency matrix for the given graph
      # 给定图的邻接矩阵
      adj = [[0, 10, 15, 20],
             [10, 0, 35, 25],
             [15, 35, 0, 30],
             [20, 25, 30, 0]]
      N = 4
      # final_path[] stores the final solution
      # i.e. the // path of the salesman.
      # final_path[] 数组存储最终的结果，也就是业务员的路径
      final_path = [None] * (N + 1)
      
      # visited[] keeps track of the already
      # visited nodes in a particular path
      # visited[]用于跟踪特定路径中已访问的节点
      visited = [False] * N
      
      # Stores the final minimum weight
      # of shortest tour.
      # 存储最短路径的最终总权重
      final_res = maxsize
      
      TSP(adj)
      
      print("Minimum cost :", final_res)  # 输出最小代价
      print("Path Taken : ", end=' ')
      for i in range(N + 1):
          print(final_path[i], end=' ')  # 输出导致最小代价的路径
      ```

    - functions

      - def TSP(adj)

        ``` python
        # This function sets up final_path
        # 该函数用于设置 final_path[] 数组
        def TSP(adj):
            # Calculate initial lower bound for the root node
            # using the formula 1/2 * (sum of first min +
            # second min) for all edges. Also initialize the
            # curr_path and visited array
            # 计算根节点的初始下限，使用所有边的第一小和第二小的值之和的一半
            # 同时初始化 curr_path 和 visited 数组
            curr_bound = 0
            curr_path = [-1] * (N + 1)
            visited = [False] * N
        
            # Compute initial bound
            # 计算初始下限
            for i in range(N):
                curr_bound += (firstMin(adj, i) +
                               secondMin(adj, i))
        
            # Rounding off the lower bound to an integer
            # 将下限舍入为整数
            curr_bound = math.ceil(curr_bound / 2)
        
            # We start at vertex 1 so the first vertex
            # in curr_path[] is 0
            # 我们从顶点1开始，因此curr_path[]中的第一个顶点是0
            visited[0] = True
            curr_path[0] = 0
        
            # Call to TSPRec for curr_weight
            # equal to 0 and level 1
            # 开始递归呼叫TSPRec函数，参数curr_weight等于0，level等于1
            TSPRec(adj, curr_bound, 0, 1, curr_path, visited)
        ```

      - def firstMin(adj,i)、def secondMin(adj,i)

        ``` python
        
        # Function to find the minimum edge cost
        # having an end at the vertex i
        # 找到以节点 i 结尾的边权最小值
        def firstMin(adj, i):
            min = maxsize
            for k in range(N):
                if adj[i][k] < min and i != k:
                    min = adj[i][k]
        
            return min
        
        
        # function to find the second minimum edge
        # cost having an end at the vertex i
        # 找到以节点 i 结尾的第二小的边权
        def secondMin(adj, i):
            first, second = maxsize, maxsize
            for j in range(N):
                if i == j:
                    continue
                if adj[i][j] <= first:
                    second = first
                    first = adj[i][j]
        
                elif (adj[i][j] <= second and
                      adj[i][j] != first):
                    second = adj[i][j]
        
            return second
        ```

      - def TSPRec(adj, curr_bound, curr_weight,level, curr_path, visited)  

         def copyToFinal(curr_path)

        ``` python
        # function that takes as arguments:
        # curr_bound -> lower bound of the root node
        # curr_weight-> stores the weight of the path so far
        # level-> current level while moving
        # in the search space tree
        # curr_path[] -> where the solution is being stored
        # which would later be copied to final_path[]
        # 该函数以如下参数作为输入：
        # curr_bound：根节点的下限
        # curr_weight：记录目前已经走过的路径权重
        # level：移动到搜索空间树中的当前层次
        # curr_path[]：存储解决方案的数组，最终会被复制到final_path[]中
        def TSPRec(adj, curr_bound, curr_weight,
                   level, curr_path, visited):
            global final_res
        
            # base case is when we have reached level N
            # which means we have covered all the nodes once
            # 当 level == N 时，表示我们已经遍历完所有节点
            # 这是递归的基本情况
            if level == N:
        
                # check if there is an edge from
                # last vertex in path back to the first vertex
                # 检查当前路径的最后一个节点是否与第一个节点之间有边相连
                if adj[curr_path[level - 1]][curr_path[0]] != 0:
        
                    # curr_res has the total weight
                    # of the solution we got
                    # 计算当前路径的总权重
                    curr_res = curr_weight + adj[curr_path[level - 1]] \
                        [curr_path[0]]
        
                    # 如果发现更小的路径，则更新它
                    if curr_res < final_res:
                        copyToFinal(curr_path)
                        final_res = curr_res
        
                return
        
            # for any other level iterate for all vertices
            # to build the search space tree recursively
            # 对于其他层次，需要找出所有还未遍历的节点来递归构建搜索空间树
            for i in range(N):
        
                # Consider next vertex if it is not same
                # (diagonal entry in adjacency matrix and
                #  not visited already)
                # 如果下一个顶点与当前顶点不同，并且之前没有被访问过，则可以考虑该节点
                if (adj[curr_path[level - 1]][i] != 0 and
                        visited[i] == False):
                    temp = curr_bound
                    curr_weight += adj[curr_path[level - 1]][i]
        
                    # different computation of curr_bound
                    # for level 2 from the other levels
                    # 对于第二层以及之后的层，计算 curr_bound 的方法不同
                    if level == 1:
                        curr_bound -= ((firstMin(adj, curr_path[level - 1]) +
                                        firstMin(adj, i)) / 2)
                    else:
                        curr_bound -= ((secondMin(adj, curr_path[level - 1]) +
                                        firstMin(adj, i)) / 2)
        
                    # curr_bound + curr_weight is the actual lower bound
                    # for the node that we have arrived on.
                    # If current lower bound < final_res,
                    # we need to explore the node further
                    # curr_bound + curr_weight 即为目前已经走过的路径的下限，
                    # 如果该下限小于当前最终路径的值 final_res，那么我们需要继续探索下去
                    if curr_bound + curr_weight < final_res:
                        curr_path[level] = i
                        visited[i] = True
        
                        # call TSPRec for the next level
                        # 递归调用函数，进入下一个层次
                        TSPRec(adj, curr_bound, curr_weight,
                               level + 1, curr_path, visited)
        
                    # Else we have to prune the node by resetting
                    # all changes to curr_weight and curr_bound
                    # 如果当前下限已经大于等于final_res，则剪枝，即将所有变化重置为之前的状态
                    curr_weight -= adj[curr_path[level - 1]][i]
                    curr_bound = temp
        
                    # Also reset the visited array
                    # 同时将 visited 数组进行重置
                    visited = [False] * len(visited)
                    for j in range(level):
                        if curr_path[j] != -1:
                            visited[curr_path[j]] = True
                            
        # Function to copy temporary solution
        # to the final solution
        # 用于将当前路径复制到最终路径中
        def copyToFinal(curr_path):
            final_path[:N + 1] = curr_path[:]
            final_path[N] = curr_path[0]
        ```

        

  









