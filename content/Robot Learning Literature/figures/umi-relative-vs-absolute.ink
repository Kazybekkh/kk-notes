# UMI note: actions are relative trajectories (how the gripper moves from its current pose), not absolute coordinates tied to one setup.
# Setup A: gripper at (1, 0.5), target (3, 1.5). Setup B has a different origin: gripper at (0.5, 2), target (2.5, 3). Both moves are (+2, +1).
size 6.5 3.1
window x 0..13 y 0..6.2
axes none
arrow 0.6,1.1 to 5.6,1.1
arrow 0.6,1.1 to 0.6,4.7
label "$x$" at 5.6,1.2
label "$y$" at 0.7,4.65 right
point 1.75,1.675
point 4.05,2.825 open
arrow 1.75,1.675 to 3.99,2.795
label "now" at 1.75,1.575 below
label "target" at 4.05,2.945
label "setup A" at 3.1,5.65
arrow 7.4,1.1 to 12.4,1.1
arrow 7.4,1.1 to 7.4,4.7
label "$x$" at 12.4,1.2
label "$y$" at 7.5,4.65 right
point 7.975,3.4
point 10.275,4.55 open
arrow 7.975,3.4 to 10.215,4.52
label "now" at 7.975,3.3 below
label "target" at 10.275,4.67
label "setup B" at 9.9,5.65
label "absolute target $(3,\ 1.5)$" at 3.1,0.5
label "absolute target $(2.5,\ 3)$" at 9.9,0.5
label "relative move in both: $(+2,\ +1)$" at 6.5,-0.05
