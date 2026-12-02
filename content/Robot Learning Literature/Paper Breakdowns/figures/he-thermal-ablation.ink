# HEARTH Table III: success rate (%) over 20 evaluation episodes per task, same fine-tuned pi0.5 with and without the thermal view.
# H1 35.0 -> 75.0, H2 35.0 -> 75.0, H3 100.0 -> 95.0, overall 56.7 -> 81.7 (60 episodes per policy).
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
polygon 1.6,1.3 2.52,1.3 2.52,2.7 1.6,2.7
label "35" at 2.06,2.76
polygon 2.6,1.3 3.52,1.3 3.52,4.3 2.6,4.3 filled
label "75" at 3.06,4.36
label "H1 hot cup" at 2.56,1.1 below
polygon 4.7,1.3 5.62,1.3 5.62,2.7 4.7,2.7
label "35" at 5.16,2.76
polygon 5.7,1.3 6.62,1.3 6.62,4.3 5.7,4.3 filled
label "75" at 6.16,4.36
label "H2 iced can" at 5.66,1.1 below
polygon 7.8,1.3 8.72,1.3 8.72,5.3 7.8,5.3
label "100" at 8.26,5.36
polygon 8.8,1.3 9.72,1.3 9.72,5.1 8.8,5.1 filled
label "95" at 9.26,5.16
label "H3 phone/sponge" at 8.76,1.1 below
polygon 10.9,1.3 11.82,1.3 11.82,3.568 10.9,3.568
label "56.7" at 11.36,3.628
polygon 11.9,1.3 12.82,1.3 12.82,4.568 11.9,4.568 filled
label "81.7" at 12.36,4.628
label "overall" at 11.86,1.1 below
polygon 1.3,0.05 1.8,0.05 1.8,0.35 1.3,0.35
label "RGB only" at 1.95,0.2 right
polygon 4.35,0.05 4.85,0.05 4.85,0.35 4.35,0.35 filled
label "RGB + thermal view" at 5,0.2 right
