# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chu et al., §5 item 5: the Schreier multiset recurrence for (s,p,q) = (2,3,2)

## Original statement

    For each positive integer $n$, let $a_n=|A^{(2)}_{3,2,n}|$ count the admissible submultisets defined below. Show that
    
    $$
    (a_1,\ldots,a_7)=(0,1,1,2,3,5,8).
    $$
    
    and that for every integer $n\ge 8$,
    
    $$
    a_n=a_{n-1}+2a_{n-4}+a_{n-5}+a_{n-6}+a_{n-7}.
    $$

## Source or original work

    Hùng Việt Chu, Yubo Geng, Julian King, Steven J. Miller, Garrett Tresch, Zachary Louis Vasseur, Linear Recurrences from Counting Schreier-Type Multisets, INTEGERS 26 (2026), #A53, published 1 May 2026. Section 5, “Further Investigations,” pp. 19–20. The definition is on p. 19 and item 5 on p. 20 lists sample counts and conjectures the recurrence. arXiv:2509.05158v1, §5 item (5), gives the same conjecture and sample counts.

## Definitions and assumptions

    For $n\ge 1$, the ground multiset contains two copies of each integer $1$ through $n-1$ and one copy of $n$. The family $A^{(2)}_{3,2,n}$ consists of its distinct submultisets $F$ containing $n$ and satisfying $2\min F\ge 3|F|$. The size $|F|$ counts multiplicity, and identical copies of a value are indistinguishable. The sequence starts at index $1$.
