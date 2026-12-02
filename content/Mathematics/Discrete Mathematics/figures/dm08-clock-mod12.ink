# DM 08: arithmetic mod 12 on a clock face; 38 hours after 12 o'clock it shows 2,
# because 38 = 3*12 + 2
size 2.4 2.4
nodes c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 around 0,0 r=1.2 start=90 dot nolabel
circle 0,0 r=1.2
label "$0$" at 0,1.32
label "$1$" at 1.4*cos(pi/3),1.4*sin(pi/3)-0.1
label "$2$" at 1.4*cos(pi/6),1.4*sin(pi/6)-0.1
label "$3$" at 1.32,0 right
label "$4$" at 1.4*cos(-pi/6),1.4*sin(-pi/6)-0.1
label "$5$" at 1.4*cos(-pi/3),1.4*sin(-pi/3)-0.1
label "$6$" at 0,-1.32 below
label "$7$" at 1.4*cos(-2*pi/3),1.4*sin(-2*pi/3)-0.1
label "$8$" at 1.4*cos(-5*pi/6),1.4*sin(-5*pi/6)-0.1
label "$9$" at -1.32,0 left
label "$10$" at 1.45*cos(5*pi/6),1.45*sin(5*pi/6)-0.1
label "$11$" at 1.45*cos(2*pi/3),1.45*sin(2*pi/3)-0.1
arrow 0,0 to 0.95*cos(pi/6),0.95*sin(pi/6)
point 0,0
label "$38 \equiv 2$" at 0,-0.55
