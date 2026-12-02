# PS 12: entropy in bits of a coin that lands heads with probability p. Largest (1 bit)
# for the fair coin, 0.469 bits at p = 0.9, zero when the outcome is certain.
size 4.0 2.4
window x 0..1.12 y 0..1.18
axes none
arrow 0,0 to 1.1088,0
arrow 0,0 to 0,1.1682
line 0.5,-0.02212 to 0.5,0
label "$0.5$" at 0.5,-0.0354 below
line 0.9,-0.02212 to 0.9,0
label "$0.9$" at 0.9,-0.0354 below
line 1,-0.02212 to 1,0
label "$1$" at 1,-0.0354 below
line -0.0126,0.469 to 0,0.469
label "$0.469$" at -0.02016,0.469 left
line -0.0126,1 to 0,1
label "$1$" at -0.02016,1 left
label "$p$" at 1.1088,0.03319 above
label "$H$" at 0.02268,1.1682 right
curve y = -(x*log(x)+(1-x)*log(1-x))/log(2) from 0.0005 to 0.9995
point 0.5,1
point 0.9,0.469
line 0.9,0 to 0.9,0.469 dashed
line 0,0.469 to 0.9,0.469 dashed
