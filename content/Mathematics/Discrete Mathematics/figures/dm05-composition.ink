# DM 05: g o f goes from A to C by applying f first, then g
size 2.6 1.7
node A at 0,0 plain
node B at 1.6,1.1 plain
node C at 3.2,0 plain
edge A -> B "$f$"
edge B -> C "$g$"
edge A -> C "$g\circ f$" swap
