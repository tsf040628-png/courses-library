
import subprocess as sp
import os


xfoilpath = r'xfoil.exe'

# 文件名，湍流度，雷诺数
def Xfoil(name, Ncrit, Re ):
    def Cmd(cmd):
        ps.stdin.write(bytes(cmd+'\n','utf-8'))
    try :
        os.remove(name+'.log')
    except :
        pass
    ps = sp.Popen(xfoilpath ,stdin=sp.PIPE,stderr=sp.PIPE,stdout=sp.PIPE)
    ps.stderr.close()
    ss='load '+name+'.dat'
    Cmd(ss)
    # Cmd('ppar')
    # Cmd('n ' + str(240))#面板数
    # Cmd('t 1')#使面板不聚集
    # Cmd(' ')
    # Cmd(' ')
    # Cmd('OPER')
    # Cmd('Vpar')
    # Cmd('N '+str(Ncrit))
    # Cmd(' ')
    # Cmd('visc '+str(Re))
    # Cmd('iter'+str(10))#最大迭代次数，不收敛就一直算
    # Cmd('PACC')
    # Cmd(name+'.log')
    # Cmd(' ')
    # Cmd('aseq 0.0 15.0 1.0')#攻角范围
    # Cmd(' ')
    Cmd('OPER')
    Cmd('Vpar')
    Cmd('N ' + str(Ncrit))
    Cmd(' ')
    Cmd('visc ' + str(Re))
    Cmd('PACC')
    Cmd(name + '.log')
    Cmd(' ')
    Cmd('aseq 0.0 15.0 1.0')
    Cmd(' ')
    ps.stdout.close()
    ps.stdin.close()
    ps.wait()


# 返回最大升阻比
# def getLDmax(name):
#     filename = name+".log"
#     f = open(filename, 'r')
#     flines = f.readlines()
#     LDmax = 0
#     for i in range(12,len(flines)):
#         #print flines[i]
#         words = str.split(flines[i])
#         LD = float(words[1])/float(words[2])
#         if(LD>LDmax):
#             LDmax = LD
#     print("{}的最大升阻比为：".format(filename),LDmax)
#     return LDmax
#
def getLDmax(name):
    filename = name+".log"
    f = open(filename, 'r')
    flines = f.readlines()
    LDmax = 0
    for i in range(12,len(flines)):
        #print flines[i]
        words = str.split(flines[i])
        LD = 0.6*(float(words[1])**3/(float(words[2]))**2)+0.4*float(words[1])/float(words[2])
        if(LD>LDmax):
            LDmax = LD
    print("{}的最大目标值为：".format(filename),LDmax)
    return LDmax