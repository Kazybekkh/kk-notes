# PS 02: natural frequencies for the medical test with 10,000 people.
# Of the 95 + 495 = 590 positives, only 95 are ill: about 16%.
size 4.6 2.6
node s at 0,0 plain "$10{,}000$"
node ill at 1.9,1.2 plain "ill $\;100$"
edge s -- ill "$1\%$"
node hea at 1.9,-1.2 plain "healthy $\;9{,}900$"
edge s -- hea "$99\%$" swap
node ip at 4.6,1.8 plain "positive $\;95$"
edge ill -- ip "$95\%$"
node in at 4.6,0.6 plain "negative $\;5$"
edge ill -- in "$5\%$" swap
node hp at 4.6,-0.6 plain "positive $\;495$"
edge hea -- hp "$5\%$"
node hn at 4.6,-1.8 plain "negative $\;9{,}405$"
edge hea -- hn "$95\%$" swap
