# PS 02: worked example 2.5. P(defect) = 0.6(0.02) + 0.4(0.05) = 0.032;
# the defective paths are 0.012 and 0.020.
size 4.4 2.6
node s at 0,0 plain "part"
node m1 at 1.8,1.2 plain "$M_1$"
edge s -- m1 "$0.6$"
node m2 at 1.8,-1.2 plain "$M_2$"
edge s -- m2 "$0.4$" swap
node d1 at 4.4,1.8 plain "defect $\;0.012$"
edge m1 -- d1 "$0.02$"
node o1 at 4.4,0.6 plain "fine $\;0.588$"
edge m1 -- o1 "$0.98$" swap
node d2 at 4.4,-0.6 plain "defect $\;0.020$"
edge m2 -- d2 "$0.05$"
node o2 at 4.4,-1.8 plain "fine $\;0.380$"
edge m2 -- o2 "$0.95$" swap
