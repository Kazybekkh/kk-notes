# DM 10: the Konigsberg bridges as a multigraph: four land masses, seven bridges.
# Degrees 5, 3, 3, 3 are all odd, so there is no Euler circuit.
size 2.8 2.4
node N at 0,1.4 "$N$"
node S at 0,-1.4 "$S$"
node I at 0,0 "$I$"
node E at 2,0 "$E$"
edge I -- N bend=25
edge I -- N bend=-25
edge I -- S bend=25
edge I -- S bend=-25
edge I -- E
edge N -- E
edge S -- E
