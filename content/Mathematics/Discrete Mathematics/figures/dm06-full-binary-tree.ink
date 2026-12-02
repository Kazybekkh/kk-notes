# DM 06: a binary tree in which every internal node has two children.
# 3 internal nodes (circles) and 4 leaves (dots): one more leaf than internal nodes.
size 3.0 2.1
node r at 0,0 nolabel
node a at -1,-1 nolabel
node b at 1,-1 dot nolabel
node c at -1.6,-2 nolabel
node l1 at -0.4,-2 dot nolabel
node l2 at -2.1,-3 dot nolabel
node l3 at -1.1,-3 dot nolabel
edges r--a r--b a--c a--l1 c--l2 c--l3
label "internal: $3$" at 0.9,-2.3 right
label "leaves: $4$" at 0.9,-2.8 right
