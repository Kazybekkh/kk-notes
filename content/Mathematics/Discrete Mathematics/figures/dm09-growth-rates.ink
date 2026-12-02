# DM 09: growth of log n, n, n log n, n^2 and 2^n (log base 2)
size 4.4 3.0
window x 0..12.2 y 0..62
ticks x 2 4 6 8 10
ticks y 20 40 60
curve y = log(x)/log(2) from 1 to 10.4
curve y = x from 0 to 10.4
curve y = x*log(x)/log(2) from 1 to 10.4
curve y = x^2 from 0 to 7.85
curve y = 2^x from 0 to 5.95
label "$2^n$" at 5.95,60 left
label "$n^2$" at 7.9,60 right
label "$n\log n$" at 10.5,35.2 right
label "$n$" at 10.5,10.4 right
label "$\log n$" at 10.5,3.4 right
