# DM 12: DFA for binary numbers divisible by 3. The state is the value so far
# mod 3; reading bit b moves state r to (2r + b) mod 3. State 0 is start and accepting.
size 4.0 1.8
node q0 at 0,0 "$0$"
node q1 at 2,0 "$1$"
node q2 at 4,0 "$2$"
circle 0,0 r=0.2
node s at -1.2,0 plain nolabel
edge s -> q0
label "start" at -1.2,0 left
edge q0 -> q0 "$0$" above
edge q2 -> q2 "$1$" above
edge q0 -> q1 "$1$" bend=25
edge q1 -> q0 "$1$" bend=25
edge q1 -> q2 "$0$" bend=25
edge q2 -> q1 "$0$" bend=25
