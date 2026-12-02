# DM 11: Kruskal worked example. Solid edges form the minimum spanning tree
# (AB, BC, CD, total 7); dashed edges AC and BD are not used.
size 3.4 2.2
node A at 0,0
node B at 1.8,1.1
node C at 1.8,-1.1
node D at 3.6,0
edge A -- B "$1$"
edge B -- C "$2$"
edge A -- C "$3$" dashed swap
edge C -- D "$4$" swap
edge B -- D "$5$" dashed
