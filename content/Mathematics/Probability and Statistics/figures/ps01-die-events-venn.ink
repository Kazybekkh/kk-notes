# PS 01: one die. A = "even" = {2,4,6}, B = "at least 5" = {5,6};
# A n B = {6}, A \ B = {2,4}, and 1, 3 lie outside both
size 3.2 2.1
polygon -1.6,-1.35 2.8,-1.35 2.8,1.35 -1.6,1.35
circle 0,0 r=1 filled
circle 1.2,0 r=1 filled
label "$A$" at -0.78,0.88 left
label "$B$" at 1.98,0.88 right
label "$\Omega$" at -1.42,-1.1 right
label "$2$" at -0.45,0.05
label "$4$" at -0.45,-0.45
label "$6$" at 0.6,-0.2
label "$5$" at 1.65,-0.2
label "$1$" at -1.35,-0.3
label "$3$" at 2.5,-1.05
