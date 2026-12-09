# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chernev and Chernev’s minimum identifying Cayley-table filling at order 25

## Original statement

    Let $L=\{0,1,\ldots,24\}$. A partial Cayley-table filling assigns a label in $L$ to each specified ordered pair $(i,j)\in L\times L$. A group $G$ realizes the filling if there is a bijection $e\colon L\to G$ such that every specified entry $k$ at $(i,j)$ satisfies $e(i)e(j)=e(k)$.
    
    A filling is identifying if at least one group realizes it and any two groups that realize it are isomorphic. What is the minimum number of specified cells in an identifying filling?

## Source or original work

    Andrey M. Chernev and Nikolay A. Chernev, On the Smallest Cayley Table Fill That Uniquely Determines a Group, arXiv:2611.25532v1 (19 November 2026). DOI 10.48550/arXiv.2611.25532. §6, final paragraph, first research direction, “computation of the minimal filling for higher orders” (printed and PDF p. 7), specialized to order 25. §5, Table 1, on the same page gives values through order 23. The Cayley-table convention is in §2, Definition 2 (p. 2), and the relabeling rule is in §4, steps 3–4 (p. 6).

## Definitions and assumptions

    Each ordered row-column pair has at most one specified entry and contributes one cell when specified. The same bijection labels rows, columns and entries throughout a realization. Each realizing group may use its own bijection, and the identity may carry any label.
