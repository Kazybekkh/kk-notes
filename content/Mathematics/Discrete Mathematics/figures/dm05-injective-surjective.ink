# DM 05: arrow diagrams. Left: injective, not surjective. Middle: surjective,
# not injective. Right: bijective.
size 5.4 2.3
window x -0.6..10.6 y -2.2..1.9
aspect equal
axes none
# panel 1
curve x = 0.45*cos(t), y = 1.25*sin(t) for t 0..2*pi
curve x = 2.4+0.45*cos(t), y = 1.25*sin(t) for t 0..2*pi
node a1 at 0,0.6 dot nolabel
node a2 at 0,0 dot nolabel
node a3 at 0,-0.6 dot nolabel
node b1 at 2.4,0.75 dot nolabel
node b2 at 2.4,0.25 dot nolabel
node b3 at 2.4,-0.25 dot nolabel
node b4 at 2.4,-0.75 dot nolabel
edge a1 -> b1
edge a2 -> b2
edge a3 -> b4
label "injective" at 1.2,-1.75 below
label "not surjective" at 1.2,-2.25 below
# panel 2
curve x = 3.9+0.45*cos(t), y = 1.25*sin(t) for t 0..2*pi
curve x = 6.3+0.45*cos(t), y = 1.25*sin(t) for t 0..2*pi
node c1 at 3.9,0.75 dot nolabel
node c2 at 3.9,0.25 dot nolabel
node c3 at 3.9,-0.25 dot nolabel
node c4 at 3.9,-0.75 dot nolabel
node d1 at 6.3,0.6 dot nolabel
node d2 at 6.3,0 dot nolabel
node d3 at 6.3,-0.6 dot nolabel
edge c1 -> d1
edge c2 -> d2
edge c3 -> d2
edge c4 -> d3
label "surjective" at 5.1,-1.75 below
label "not injective" at 5.1,-2.25 below
# panel 3
curve x = 7.8+0.45*cos(t), y = 1.25*sin(t) for t 0..2*pi
curve x = 10.2+0.45*cos(t), y = 1.25*sin(t) for t 0..2*pi
node e1 at 7.8,0.6 dot nolabel
node e2 at 7.8,0 dot nolabel
node e3 at 7.8,-0.6 dot nolabel
node f1 at 10.2,0.6 dot nolabel
node f2 at 10.2,0 dot nolabel
node f3 at 10.2,-0.6 dot nolabel
edge e1 -> f2
edge e2 -> f1
edge e3 -> f3
label "bijective" at 9.0,-1.75 below
label "$A$" at 0,1.35
label "$B$" at 2.4,1.35
label "$A$" at 3.9,1.35
label "$B$" at 6.3,1.35
label "$A$" at 7.8,1.35
label "$B$" at 10.2,1.35
