# PS 02: worked example 2.3, two draws without replacement from 3 red and
# 2 blue balls. Multiply along a path; the four paths sum to 1.
size 4.6 2.6
node s at 0,0 plain "start"
node r1 at 1.8,1.2 plain "$R$"
edge s -- r1 "$\frac{3}{5}$"
node b1 at 1.8,-1.2 plain "$B$"
edge s -- b1 "$\frac{2}{5}$" swap
node rr at 4.6,1.8 plain "$R \quad \frac{3}{5}\cdot\frac{2}{4} = \frac{6}{20}$"
edge r1 -- rr "$\frac{2}{4}$"
node rb at 4.6,0.6 plain "$B \quad \frac{3}{5}\cdot\frac{2}{4} = \frac{6}{20}$"
edge r1 -- rb "$\frac{2}{4}$" swap
node br at 4.6,-0.6 plain "$R \quad \frac{2}{5}\cdot\frac{3}{4} = \frac{6}{20}$"
edge b1 -- br "$\frac{3}{4}$"
node bb at 4.6,-1.8 plain "$B \quad \frac{2}{5}\cdot\frac{1}{4} = \frac{2}{20}$"
edge b1 -- bb "$\frac{1}{4}$" swap
