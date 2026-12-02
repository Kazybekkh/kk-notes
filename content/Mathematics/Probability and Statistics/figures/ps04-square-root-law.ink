# PS 04: sd of the average of n readings, 2/sqrt(n), for sensor noise sigma = 2 cm.
# Quartering the error needs 16 times the data: n = 16 gives 0.5 cm.
size 3.8 2.3
window x 0..44 y 0..2.35
axes none
arrow 0,0 to 43.56,0
arrow 0,0 to 0,2.3265
line 1,-0.04598 to 1,0
label "$1$" at 1,-0.07357 below
line 4,-0.04598 to 4,0
label "$4$" at 4,-0.07357 below
line 16,-0.04598 to 16,0
label "$16$" at 16,-0.07357 below
line 40,-0.04598 to 40,0
label "$40$" at 40,-0.07357 below
line -0.52105,0.5 to 0,0.5
label "$0.5$" at -0.83368,0.5 left
line -0.52105,1 to 0,1
label "$1$" at -0.83368,1 left
line -0.52105,2 to 0,2
label "$2$" at -0.83368,2 left
label "$n$" at 43.56,0.06897 above
label "$\mathrm{sd}(\bar X)$" at 0.93789,2.3265 right
curve y = 2/sqrt(x) from 0.75 to 42
point 1,2
point 4,1
point 16,0.5
line 16,0 to 16,0.5 dashed
line 0,0.5 to 16,0.5 dashed
line 4,0 to 4,1 dashed
line 0,1 to 4,1 dashed
label "$2/\sqrt{n}$" at 28,0.45
