# Robot Learning Primer: an action chunk is predicted together, only part of it is executed, then the robot observes again and replans.
# Illustration only: chunk length H = 6 and k = 3 executed actions are example numbers, not from any paper.
# Columns are time steps. Row 1 chunk is predicted at t, row 2 chunk at t+3; the dashed actions of row 1 are replaced.
size 6.9 2.6
window x 0..13.8 y 0..5.2
axes none
label "predict at time $t$" at 0,4 right
label "(observe, then" at 0,3.6 right
label "predict 6 actions)" at 0,3.2 right
polygon 3.7,3.2 4.7,3.2 4.7,4.05 3.7,4.05 filled
label "$a_t$" at 4.2,3.495
polygon 4.8,3.2 5.8,3.2 5.8,4.05 4.8,4.05 filled
label "$a_{t+1}$" at 5.3,3.495
polygon 5.9,3.2 6.9,3.2 6.9,4.05 5.9,4.05 filled
label "$a_{t+2}$" at 6.4,3.495
polygon 7,3.2 8,3.2 8,4.05 7,4.05 dashed
label "$a_{t+3}$" at 7.5,3.495
polygon 8.1,3.2 9.1,3.2 9.1,4.05 8.1,4.05 dashed
label "$a_{t+4}$" at 8.6,3.495
polygon 9.2,3.2 10.2,3.2 10.2,4.05 9.2,4.05 dashed
label "$a_{t+5}$" at 9.7,3.495
arrow 2.9,3.62 to 3.58,3.62
label "executed (solid), not executed (dashed)" at 10.85,4.25
label "observe again at time $t+3$," at 2,1.55 right
label "predict a new chunk" at 2,1.15 right
polygon 7,0.9 8,0.9 8,1.75 7,1.75 filled
label "$a_{t+3}$" at 7.5,1.195
polygon 8.1,0.9 9.1,0.9 9.1,1.75 8.1,1.75 filled
label "$a_{t+4}$" at 8.6,1.195
polygon 9.2,0.9 10.2,0.9 10.2,1.75 9.2,1.75 filled
label "$a_{t+5}$" at 9.7,1.195
polygon 10.3,0.9 11.3,0.9 11.3,1.75 10.3,1.75 dashed
label "$a_{t+6}$" at 10.8,1.195
polygon 11.4,0.9 12.4,0.9 12.4,1.75 11.4,1.75 dashed
label "$a_{t+7}$" at 11.9,1.195
polygon 12.5,0.9 13.5,0.9 13.5,1.75 12.5,1.75 dashed
label "$a_{t+8}$" at 13,1.195
arrow 6.2,1.32 to 6.88,1.32
