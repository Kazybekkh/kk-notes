# DM 09: merge sort recursion tree; every level costs n in total, and there are
# log2(n) levels
size 4.4 2.2
node r at 0,0 plain "$n$"
node a at -1.6,-1 plain "$\frac{n}{2}$"
node b at 1.6,-1 plain "$\frac{n}{2}$"
node c at -2.4,-2 plain "$\frac{n}{4}$"
node d at -0.8,-2 plain "$\frac{n}{4}$"
node e at 0.8,-2 plain "$\frac{n}{4}$"
node f at 2.4,-2 plain "$\frac{n}{4}$"
node g at 0,-3 plain "$\vdots$"
edges r--a r--b a--c a--d b--e b--f
node l0 at 4.2,0 plain "$n$"
node l1 at 4.2,-1 plain "$2\cdot\frac{n}{2} = n$"
node l2 at 4.2,-2 plain "$4\cdot\frac{n}{4} = n$"
node l3 at 4.2,-3 plain "$\vdots$"
label "cost per level" at 4.2,0.45
