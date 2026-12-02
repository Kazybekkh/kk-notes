# PS 12: the weather chain. Arrows carry transition probabilities; each state's
# outgoing probabilities sum to 1 (S: 0.9 + 0.1, R: 0.5 + 0.5).
size 3.2 1.6
node S at 0,0
node R at 2.6,0
edge S -> R "$0.1$" bend=25
edge R -> S "$0.5$" bend=25
edge S -> S "$0.9$" above
edge R -> R "$0.5$" above
