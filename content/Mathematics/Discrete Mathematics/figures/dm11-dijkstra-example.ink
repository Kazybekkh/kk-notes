# DM 11: Dijkstra worked example. Final distances from S are written under each
# vertex; the shortest S-T route is S -> B -> A -> T, of length 4.
size 3.8 2.3
node S at 0,0
node A at 2,1.1
node B at 2,-1.1
node T at 4,0
edge S -- A "$4$"
edge S -- B "$1$" swap
edge B -- A "$2$"
edge A -- T "$1$"
edge B -- T "$5$" swap
label "$d=0$" at 0,-0.35 below
label "$d=3$" at 2,1.45
label "$d=1$" at 2,-1.45 below
label "$d=4$" at 4,-0.35 below
