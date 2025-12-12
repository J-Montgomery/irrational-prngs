# Irrational Cannon PRNGs

----

Irrational Cannon PRNGs are a class of remarkably simple RNGs that seem to give good results. An irrational cannon consists of a state $S_n$ and a round function of this form:
$$
\begin{align*}
x_n &= f(S_n) \\
S_{n+1} &= \lfloor(x_n-\lfloor x_n \rfloor) \cdot 2^L \rfloor
\end{align*}
$$
The first part turns the state $S_n$ into an irrational number $x_n$. The second line extracts L digits from the fractional part of $x_n$, which become the new state.



### sqrt-rng

### Natural Log Cannon

### How to implement?



###  
