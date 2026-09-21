import numpy as np



# (DL, Price,  G_par_P1, G_par_P2, G_par_P3)

def obj_totoal_profit(x, Price, G_par_P1, G_par_P2, G_par_P3)
    # Nt: the number of time periods. #Ns: number of subperiods in a time period (7). #Ng: number of generations 
    Nt,Ns,Ng=x.shape
    # Ng1: number of generators of producer1, same Ng2,Ng2
    Ng1=G_par_P1.shape[0]
    Ng2=G_par_P2.shape[0]
    Ng3=G_par_P3.shape[0]





