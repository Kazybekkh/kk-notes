# DM 09: f(n) = 3n^2 + 5n + 2 lies between 3n^2 and 10n^2 for n >= n0 = 1,
# so f = Theta(n^2) (c = 10 for the upper bound, c = 3 for the lower)
size 4.2 2.9
window x 0..2.75 y 0..47
ticks x 1:"$n_0 = 1$" 2
ticks y 10 20 30 40
curve y = 10*x^2 from 0 to 2.12
curve y = 3*x^2+5*x+2 from 0 to 2.25
curve y = 3*x^2 from 0 to 2.25 dashed
line 1,0 to 1,10 dashed
point 1,10
label "$10n^2$" at 2.15,44.9 right
label "$f(n)$" at 2.28,28.4 right
label "$3n^2$" at 2.28,15.2 right
