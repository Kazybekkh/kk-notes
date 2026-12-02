# Robot Learning Primer: a policy maps an observation to an action; the action changes the world, which produces the next observation.
# This is why a small mistake can change the next camera image (closed loop).
size 4.5 1.7
window x 0..9 y 0..3.4
axes none
polygon 0.4,0.9 3.2,0.9 3.2,2.5 0.4,2.5
label "policy" at 1.8,1.97
label "(observation" at 1.8,1.57
label "to action)" at 1.8,1.17
polygon 5.8,0.9 8.6,0.9 8.6,2.5 5.8,2.5
label "robot and" at 7.2,1.77
label "scene" at 7.2,1.37
arrow 5.8,2.1 to 3.2,2.1
label "observation" at 4.5,2.2
arrow 3.2,1.3 to 5.8,1.3
label "action" at 4.5,0.35
label "camera images, joint positions" at 4.5,2.65
