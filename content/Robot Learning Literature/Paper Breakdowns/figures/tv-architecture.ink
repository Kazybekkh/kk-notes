# Thermo-VLA (Fig. 2, Eqs. 2-4): the RGB head tokens are kept as an identity path. Thermal is split into cold and hot views, encoded, and added as residuals
# weighted by [alpha, beta] = softmax(MLP(...)) from a text-conditioned gate. The modulated head tokens, the wrist RGB tokens and the text token form the prefix of the pi0.5-based policy.
size 8.3 4.5
window x 0..16.6 y 0..9
axes none
polygon 0,7 2.3,7 2.3,8.1 0,8.1
label "head RGB" at 1.15,7.62
label "image" at 1.15,7.22
polygon 2.9,7 5.9,7 5.9,8.1 2.9,8.1
label "RGB encoder" at 4.4,7.62
label "+ projector" at 4.4,7.22
arrow 2.3,7.55 to 2.9,7.55
line 5.9,7.55 to 11.3,7.55
arrow 11.3,7.55 to 11.3,6.6
label "$Z^{\mathrm{head}}_{\mathrm{rgb}}$: identity path" at 8.6,7.65
polygon 0,4.3 2.3,4.3 2.3,5.4 0,5.4
label "thermal" at 1.15,4.92
label "image" at 1.15,4.52
polygon 2.9,4.3 5.9,4.3 5.9,5.4 2.9,5.4
label "cold / hot split," at 4.4,4.92
label "thermal encoder" at 4.4,4.52
arrow 2.3,4.85 to 2.9,4.85
polygon 6.5,4.3 8.7,4.3 8.7,5.4 6.5,5.4
label "$Z_{\mathrm{cold}}$," at 7.6,4.92
label "$Z_{\mathrm{hot}}$" at 7.6,4.52
arrow 5.9,4.85 to 6.5,4.85
arrow 8.7,4.85 to 9.4,4.85
polygon 0,1.2 2.3,1.2 2.3,2.3 0,2.3
label "instruction," at 1.15,1.82
label "robot state" at 1.15,1.42
polygon 2.9,1.2 8,1.2 8,2.3 2.9,2.3
label "gate: cross-attention" at 5.45,1.82
label "+ MLP + softmax" at 5.45,1.42
arrow 2.3,1.75 to 2.9,1.75
arrow 7.6,4.3 to 7.6,2.3
label "keys, values" at 7.75,3.3 right
line 8,1.75 to 11.3,1.75
arrow 11.3,1.75 to 11.3,4
label "$\alpha,\ \beta$" at 9.65,1.85
polygon 9.4,4 13.2,4 13.2,6.6 9.4,6.6 filled
label "head tokens with" at 11.3,5.77
label "thermal residuals:" at 11.3,5.37
label "$Z^{\mathrm{head}}_{\mathrm{rgb}}+\alpha Z_{\mathrm{cold}}$" at 11.3,4.97
label "$Z^{\mathrm{head}}_{\mathrm{rgb}}+\beta Z_{\mathrm{hot}}$" at 11.3,4.57
polygon 13.9,4 16.3,4 16.3,6.6 13.9,6.6
label "VLM" at 15.1,5.77
label "backbone +" at 15.1,5.37
label "action" at 15.1,4.97
label "expert" at 15.1,4.57
arrow 13.2,5.3 to 13.9,5.3
polygon 13.9,1 16.3,1 16.3,2.7 13.9,2.7
label "wrist RGB" at 15.1,2.12
label "tokens, text" at 15.1,1.72
label "token" at 15.1,1.32
arrow 15.1,2.7 to 15.1,4
