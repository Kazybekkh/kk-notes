# DM 12: DFA for binary strings with an even number of 1s.
# E is the start state and the only accepting state (double circle).
size 3.2 1.6
node E at 0,0
node O at 2.4,0
circle 0,0 r=0.2
edge E -> O "$1$" bend=25
edge O -> E "$1$" bend=25
edge E -> E "$0$" above
edge O -> O "$0$" above
node s at -1.3,0 plain nolabel
edge s -> E
label "start" at -1.3,0 left
