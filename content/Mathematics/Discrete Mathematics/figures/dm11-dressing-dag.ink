# DM 11: getting dressed as a DAG; an arrow u -> v means u must come before v
size 4.4 2.0
node socks at 0,1 plain "socks"
node trousers at 1.6,1 plain "trousers"
node shirt at 3.4,1 plain "shirt"
node shoes at 0.6,0 plain "shoes"
node belt at 2.4,0 plain "belt"
node tie at 4.2,0 plain "tie"
node jacket at 3.3,-1 plain "jacket"
edge socks -> shoes
edge trousers -> shoes
edge trousers -> belt
edge shirt -> belt
edge shirt -> tie
edge tie -> jacket
edge belt -> jacket
