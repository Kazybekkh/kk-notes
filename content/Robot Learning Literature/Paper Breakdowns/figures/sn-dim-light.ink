# Safe-Night VLA Table II, scenario 1 (hot/cold bottle), N = 50 trials, no safety filter. Success rate (%).
# Normal light: RGB-only 32, RGB-D 24, RGB-T 78, full model 72. Dim/night light: 0, 10, 10, 56. Only the RGB stream is darkened; thermal is unchanged.
size 7.2 3.95
window x 0..14.4 y 0..7.9
axes none
arrow 1.3,1.3 to 14.3,1.3
arrow 1.3,1.3 to 1.3,6.2
line 1.15,1.3 to 1.3,1.3
label "0" at 1.05,1.3 left
line 1.15,3.3 to 1.3,3.3
label "50" at 1.05,3.3 left
line 1.15,5.3 to 1.3,5.3
label "100" at 1.05,5.3 left
label "success rate (%)" at 1.3,6.5 right
polygon 1.6,1.3 2.52,1.3 2.52,2.58 1.6,2.58
label "32" at 2.06,2.64
label "0" at 3.06,1.36
label "RGB-only" at 2.56,1.1 below
polygon 4.7,1.3 5.62,1.3 5.62,2.26 4.7,2.26
label "24" at 5.16,2.32
polygon 5.7,1.3 6.62,1.3 6.62,1.7 5.7,1.7 filled
label "10" at 6.16,1.76
label "RGB-D" at 5.66,1.1 below
polygon 7.8,1.3 8.72,1.3 8.72,4.42 7.8,4.42
label "78" at 8.26,4.48
polygon 8.8,1.3 9.72,1.3 9.72,1.7 8.8,1.7 filled
label "10" at 9.26,1.76
label "RGB-T" at 8.76,1.1 below
polygon 10.9,1.3 11.82,1.3 11.82,4.18 10.9,4.18
label "72" at 11.36,4.24
polygon 11.9,1.3 12.82,1.3 12.82,3.54 11.9,3.54 filled
label "56" at 12.36,3.6
label "RGB-T-D (Safe-Night)" at 11.86,1.1 below
polygon 1.3,0.05 1.8,0.05 1.8,0.35 1.3,0.35
label "normal light" at 1.95,0.2 right
polygon 5.15,0.05 5.65,0.05 5.65,0.35 5.15,0.35 filled
label "dim/night light" at 5.8,0.2 right
