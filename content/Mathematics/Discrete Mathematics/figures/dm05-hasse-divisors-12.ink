# DM 05: Hasse diagram of "divides" on {1,2,3,4,6,12}. An upward line means
# the lower number divides the upper one; 2 and 3 (also 4 and 6) are incomparable.
size 2.2 2.6
node n1 at 0,0 "$1$"
node n2 at -0.8,1 "$2$"
node n3 at 0.8,1 "$3$"
node n4 at -1.6,2 "$4$"
node n6 at 0,2 "$6$"
node n12 at -0.8,3 "$12$"
edges n1--n2 n1--n3 n2--n4 n2--n6 n3--n6 n4--n12 n6--n12
