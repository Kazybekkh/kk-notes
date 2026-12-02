# Thermo-VLA Eq. (2): k = clip(x_t - b + mu, 0, Imax). x_cold = Imax*min(k,mu)/mu and x_hot = Imax*(Imax - max(k,mu))/(Imax - mu).
# Plotted with Imax = 1 and an illustrative mu = 0.4 (the paper does not fix mu in the text). At the background k = mu both views are white (1).
size 5.5 3.4
window x 0..11 y 0..6.8
axes none
arrow 0.9,1.2 to 10.7,1.2
arrow 0.9,1.2 to 0.9,5.6
label "$k$" at 10.7,1.35
label "view intensity $/I_{\max}$" at 1.05,6.35 right
line 0.9,1.2 to 4.5,4.8
line 4.5,4.8 to 9.9,4.8
line 0.9,4.8 to 4.5,4.8 dashed
line 4.5,4.8 to 9.9,1.2 dashed
line 4.5,1.2 to 4.5,4.8 dashed
label "$k=\mu$ (background)" at 4.5,0.7
label "$1$" at 0.75,4.8 left
label "$0$" at 0.75,1.2 left
label "$x_{\mathrm{cold}}$" at 1.8,2.46 left
label "$x_{\mathrm{hot}}$" at 7.92,2.712 right
label "colder than background" at 2.7,5.2
label "hotter than background" at 7.2,5.2
label "$I_{\max}$" at 9.9,0.7
label "$0$" at 0.9,0.7
