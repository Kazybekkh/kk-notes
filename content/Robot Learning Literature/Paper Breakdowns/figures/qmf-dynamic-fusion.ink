# QMF (Sec. 4, Eqs. 9, 11-13): each modality has a unimodal classifier f^m. An energy-based uncertainty u^m of its logits gives a weight w^m = alpha^m u^m + beta^m (alpha^m < 0),
# and the decision is the weighted sum f(x) = sum_m w^m f^m(x^(m)). Two modalities shown.
size 8 4.5
window x 0..16 y 0..9
axes none
polygon 0,7.4 2.1,7.4 2.1,8.4 0,8.4
label "$x^{(1)}$" at 1.05,7.77
polygon 2.8,7.3 5.6,7.3 5.6,8.5 2.8,8.5 filled
label "unimodal" at 4.2,7.97
label "classifier $f^1$" at 4.2,7.57
arrow 2.1,7.9 to 2.8,7.9
arrow 5.6,7.9 to 12.5,7.9
label "$f^1(x^{(1)})$" at 9,7.95
arrow 4.2,7.3 to 4.2,6.75
polygon 2.8,5.65 5.6,5.65 5.6,6.75 2.8,6.75
label "energy $u^1$" at 4.2,6.07
arrow 5.6,6.2 to 6.6,6.2
polygon 6.6,5.65 10.6,5.65 10.6,6.75 6.6,6.75
label "$w^1=\alpha^1u^1+\beta^1$" at 8.6,6.07
arrow 10.6,6.2 to 12.5,6.2
label "$w^1$" at 11.55,6.25
polygon 0,3.3 2.1,3.3 2.1,4.3 0,4.3
label "$x^{(2)}$" at 1.05,3.67
polygon 2.8,3.2 5.6,3.2 5.6,4.4 2.8,4.4 filled
label "unimodal" at 4.2,3.87
label "classifier $f^2$" at 4.2,3.47
arrow 2.1,3.8 to 2.8,3.8
arrow 5.6,3.8 to 12.5,3.8
label "$f^2(x^{(2)})$" at 9,3.85
arrow 4.2,3.2 to 4.2,2.65
polygon 2.8,1.55 5.6,1.55 5.6,2.65 2.8,2.65
label "energy $u^2$" at 4.2,1.97
arrow 5.6,2.1 to 6.6,2.1
polygon 6.6,1.55 10.6,1.55 10.6,2.65 6.6,2.65
label "$w^2=\alpha^2u^2+\beta^2$" at 8.6,1.97
arrow 10.6,2.1 to 12.5,2.1
label "$w^2$" at 11.55,2.15
polygon 12.5,1.4 15.8,1.4 15.8,8.5 12.5,8.5 filled
label "decision:" at 14.15,7.5
label "$f(x)=\sum_m w^m f^m(x^{(m)})$" at 14.15,5.7
label "a noisy modality" at 14.15,3.9
label "gets a smaller" at 14.15,3.45
label "weight, per sample" at 14.15,3
