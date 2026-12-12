# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Degeneration of nearby regular fibers in the rational quintic Benenti system

## Original statement

    How do nearby regular fibers of the momentum map degenerate as their values approach the critical value of a point from Problem Seventeen?
    
    Show that for every admissible $c$ and every critical point $x_*$ of $\Phi$ in $T^*U$, there are an open neighborhood $B$ of $\Phi(x_*)$, a radius $\varepsilon>0$, and homeomorphisms
    $$
    \beta:B\longrightarrow D_\varepsilon,\qquad
    \Psi:\Phi^{-1}(B)\longrightarrow \{(u,v)\in\mathbb C^2:uv\in D_\varepsilon\},
    \qquad D_\varepsilon=\{t\in\mathbb C:|t|<\varepsilon\}.
    $$
    They must satisfy $\beta(\Phi(x_*))=0$ and $\Psi(x_*)=(0,0)$. For every $x\in\Phi^{-1}(B)$ with $\Psi(x)=(u,v)$, require $uv=\beta(\Phi(x))$. Use the whole preimage in $T^*U$, with its subspace topology. Every value in $B$ other than $\Phi(x_*)$ is a regular value of the momentum map on $T^*U$.
    
    This model describes all nearby fibers in the complex-eigenvalue region. For $t\ne0$, the fiber $uv=t$ is a cylinder parametrized by $u\in\mathbb C\setminus\{0\}$. The circle $|u|=|v|=\sqrt{|t|}$ collapses to the intersection of the two coordinate planes in the fiber at $t=0$.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. Preprint, 2026. Section Four, subsection Three, page thirty-two, Problem Eighteen, second sentence, with the critical points from Problem Seventeen.

## Definitions and assumptions

    Use the two-degree-of-freedom system of Section Four, subsection Three, with $N=2$, $n=d=1$ and $m(\lambda)=\lambda$. Let $c\in\mathbb R[\lambda]$ be monic of degree five, with five distinct real roots and $c(0)>0$. Take the real cotangent phase space $T^*U$ over $U=\{(w,z)\in\mathbb R^2:w^2-4z<0\}$, with momenta $p_w,p_z$. In this region $z>0$. Define
    $$
    M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad c(M)M^{-1}=g_1M+g_2 I.
    $$
    The momentum map is $\Phi=(h,f)=(h_0+g_1,f_0-g_2)$, where
    $$
    h_0=\frac{2p_w p_z+w p_z^2}{2},\qquad
    f_0=\frac{-p_w^2-2w p_w p_z+(z-w^2)p_z^2}{2}.
    $$
    Equivalently, use the coordinates $\lambda=(-w+i\sqrt{4z-w^2})/2$ and $p=-p_w+\bar\lambda p_z$ on $\mathbb H\times\mathbb C$, with $\mathbb H=\{\lambda\in\mathbb C:\operatorname{Im}\lambda>0\}$. With $R=p^2/2+c(\lambda)/\lambda$, the map is
    $$
    h=\frac{\operatorname{Im}R}{\operatorname{Im}\lambda},\qquad
    f=(\operatorname{Re}\lambda)h-\operatorname{Re}R.
    $$
    A point is critical when the real differential of $\Phi$ there has rank less than two.
