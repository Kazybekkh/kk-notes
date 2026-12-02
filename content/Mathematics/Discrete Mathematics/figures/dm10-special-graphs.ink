# DM 10: complete graph K5, cycle C5, and complete bipartite graph K3,3
size 5.2 1.9
nodes a1 a2 a3 a4 a5 around 0,0 r=1 dot nolabel
edges a1--a2 a1--a3 a1--a4 a1--a5 a2--a3 a2--a4 a2--a5 a3--a4 a3--a5 a4--a5
nodes b1 b2 b3 b4 b5 around 3,0 r=1 dot nolabel
edges b1--b2 b2--b3 b3--b4 b4--b5 b5--b1
node u1 at 5.2,0.8 dot nolabel
node u2 at 6.1,0.8 dot nolabel
node u3 at 7.0,0.8 dot nolabel
node w1 at 5.2,-0.8 dot nolabel
node w2 at 6.1,-0.8 dot nolabel
node w3 at 7.0,-0.8 dot nolabel
edges u1--w1 u1--w2 u1--w3 u2--w1 u2--w2 u2--w3 u3--w1 u3--w2 u3--w3
label "$K_5$" at 0,-1.35 below
label "$C_5$" at 3,-1.35 below
label "$K_{3,3}$" at 6.1,-1.35 below
