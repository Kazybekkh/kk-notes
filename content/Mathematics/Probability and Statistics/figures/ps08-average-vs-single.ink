# PS 08: worked example 8.1. One reading ~ N(20, 4^2) (dashed) versus the average of
# 64 readings ~ N(20, 0.5^2). The average exceeds 21 with probability only 0.023 (shaded).
size 4.2 2.2
window x 11..29 y 0..0.95
axes none
arrow 11,0 to 28.82,0
line 16,-0.01943 to 16,0
label "$16$" at 16,-0.03109 below
line 20,-0.01943 to 20,0
label "$20$" at 20,-0.03109 below
line 21,-0.01943 to 21,0
label "$21$" at 21,-0.03109 below
line 24,-0.01943 to 24,0
label "$24$" at 24,-0.03109 below
shade under exp(-(x-(20))^2/(2*0.5^2))/(0.5*sqrt(2*pi)) from 21 to 23
curve y = exp(-(x-(20))^2/(2*0.5^2))/(0.5*sqrt(2*pi)) from 17.5 to 22.5
curve y = exp(-(x-(20))^2/(2*4^2))/(4*sqrt(2*pi)) from 11.5 to 28.5 dashed
label "mean of $64$" at 20.6,0.75 right
label "one reading" at 25,0.1 right
label "$0.023$" at 22.2,0.17 right
line 22.2,0.16 to 21.25,0.03
