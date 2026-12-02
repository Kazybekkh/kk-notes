# ACT note: a one-step imitator predicts one action per observation, so a small error changes the next observation.
# Predicting a chunk of actions from one observation gives a short coherent plan. Chunk length 4 is illustrative only.
size 7 3.3
window x 0..14 y 0..6.6
axes none
label "one-step policy: observe, then predict one action, every step" at 0,6.1 right
polygon 0,4.35 1.3,4.35 1.3,5.2 0,5.2
label "$o_t$" at 0.65,4.645
arrow 1.3,4.775 to 1.75,4.775
polygon 1.75,4.35 3.05,4.35 3.05,5.2 1.75,5.2 filled
label "$a_t$" at 2.4,4.645
arrow 3.05,4.775 to 3.6,4.775
polygon 3.6,4.35 4.9,4.35 4.9,5.2 3.6,5.2
label "$o_{t+1}$" at 4.25,4.645
arrow 4.9,4.775 to 5.35,4.775
polygon 5.35,4.35 6.65,4.35 6.65,5.2 5.35,5.2 filled
label "$a_{t+1}$" at 6,4.645
arrow 6.65,4.775 to 7.2,4.775
polygon 7.2,4.35 8.5,4.35 8.5,5.2 7.2,5.2
label "$o_{t+2}$" at 7.85,4.645
arrow 8.5,4.775 to 8.95,4.775
polygon 8.95,4.35 10.25,4.35 10.25,5.2 8.95,5.2 filled
label "$a_{t+2}$" at 9.6,4.645
arrow 10.25,4.775 to 10.8,4.775
polygon 10.8,4.35 12.1,4.35 12.1,5.2 10.8,5.2
label "$o_{t+3}$" at 11.45,4.645
label "a small error in $a_t$" at 2.4,3.95 below
label "changes the next $o$" at 2.4,3.45 below
label "action chunk: observe once, predict several actions" at 0,2.1 right
polygon 0,0.3 1.3,0.3 1.3,1.15 0,1.15
label "$o_t$" at 0.65,0.595
arrow 1.3,0.725 to 1.75,0.725
polygon 1.75,0.3 3,0.3 3,1.15 1.75,1.15 filled
label "$a_t$" at 2.375,0.595
polygon 3.1,0.3 4.35,0.3 4.35,1.15 3.1,1.15 filled
label "$a_{t+1}$" at 3.725,0.595
polygon 4.45,0.3 5.7,0.3 5.7,1.15 4.45,1.15 filled
label "$a_{t+2}$" at 5.075,0.595
polygon 5.8,0.3 7.05,0.3 7.05,1.15 5.8,1.15 filled
label "$a_{t+3}$" at 6.425,0.595
arrow 7.15,0.725 to 7.6,0.725
polygon 7.6,0.3 9.1,0.3 9.1,1.15 7.6,1.15
label "$o_{t+4}$" at 8.35,0.595
