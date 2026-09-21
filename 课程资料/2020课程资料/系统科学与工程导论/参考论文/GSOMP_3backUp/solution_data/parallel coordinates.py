#??matplot?pandas??

import matplotlib.pyplot as plt
import pandas as pd
from pandas.plotting import parallel_coordinates

data = pd.read_csv('NSGA-Z.csv')
data1 = data[['F1','F2','F3','F4','F5','name']]
parallel_coordinates(data1,'name')
plt.legend(loc='upper center',bbox_to_anchor=(0,1),ncol=5,fancybox=True,shadow=True)
plt.show()
