# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp two-contrast envelope for the extended Young inequality in even dimensions

## Original statement

    Fix a positive even integer $n$, a density contrast $0\leq\delta<1$ and a modulus contrast $0\leq\eta\leq1$. On $M_n(\mathbb C)$, write $\phi_\rho(X)=\operatorname{Tr}(\rho X)$ and $|X|=(X^*X)^{1/2}$. For a nonzero positive semidefinite matrix $T$, its Michelson contrast is
    $$
    \operatorname{OMC}(T)=\frac{\lambda_{\max}(T)-\lambda_{\min}(T)}{\lambda_{\max}(T)+\lambda_{\min}(T)}.
    $$
    
    Let $\rho$ range over positive definite matrices with $\operatorname{OMC}(\rho)=\delta$, and let $A,B$ range independently over nonzero complex matrices with $\operatorname{OMC}(|A|)=\operatorname{OMC}(|B|)=\eta$. Set
    $$
    L=\phi_\rho(|AB^*|),\qquad
    R=\tfrac12\bigl(\phi_\rho(A^*A)+\phi_\rho(B^*B)\bigr).
    $$
    The conjecture states that the supremum of $(L-R)/R$ over all these triples is
    $$
    V_n(\delta,\eta)=\frac{4\delta\eta}{1+\eta^2-2\delta\eta}.
    $$

## Source or original work

    Abed, Nikolaeva and Novikov, arXiv:2610.34388v1 (25 October 2026). Conjecture 11.1, final clause, p. 57, “the lower bound of Proposition 5.22 is the two-contrast envelope of item 8 for even n.” The same claim follows Proposition 5.22 on p. 23.

## Definitions and assumptions

    All three matrices have complex entries and size $n\times n$. The trace is the ordinary unnormalized matrix trace, and $\rho$ may have any positive scale. Both $L$ and $R$ are real, and $R>0$ by positive definiteness of $\rho$ and nonzero inputs. The endpoint $\eta=1$ allows singular inputs. In the Lean statement, $n=2r$ with $r\geq1$, and nonemptiness and boundedness above of the quotient set are included in the conclusion.
