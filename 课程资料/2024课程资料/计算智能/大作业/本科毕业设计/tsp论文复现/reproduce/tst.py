import numpy as np
Map={'0':[544.4,534.4],'1':[501.5,501.2],'2':[869.0,211.4],
'3':[793.5,829.9],'4':[813.4,851.1],'5':[642.6,404.6],
'6':[954.5,434.8],'7':[488.5,431.8],'8':[626.4,552.3],
'9':[980.5,410.6],'10':[85.0,347.2]}   #建筑坐标
coordinates=list(Map.values())   #建筑坐标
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
