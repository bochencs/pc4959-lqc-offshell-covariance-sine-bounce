# A local canonical completion of the flat sine bounce with one scalar

> **Scope and Literature Comparison (Existence in Enlarged Canonical Class + Minimal-Class Obstruction):** This submission establishes a **partial result**: (i) an off-shell covariant local canonical existence theorem within an **enlarged canonical class**, together with (ii) a **minimal-class obstruction** ruling out off-shell covariance with standard untwisted matter couplings. Specifically, the inhomogeneous constraints are obtained by carrying a classical kinetic gravity braiding (KGB) theory through a homogeneous point canonical transformation mixing the volume pair with the scalar pair; consequently, the emergent spacetime metric depends on the connection variable and the scalar momentum, the matter coupling is nonminimal, and the traditional sine bounce is realized on a single holonomy period. This provides an effective LQC extension in real canonical variables only in this enlarged nonminimal/mixed-variable sense, not a full resolution of minimal-coupling perturbed LQC.
>
> **Explicit Comparison with Prior Covariant Sine-Bounce Models:** In `arXiv:2507.08116` Sec. 4 (eqs. 62–65, detailed in `arXiv:2507.14358`), Bojowald–Díaz–Duque construct a covariant sine-bounce model with traditional sine background dynamics, classical-form background metric, no signature change, and finite curvature; likewise, Langlois–Liu–Noui–Wilson-Ewing (`arXiv:1703.10812`) realize the effective LQC background via covariant scalar-tensor (mimetic/Horndeski) theories. What the present construction adds beyond those works is: (a) an explicit **non-perturbative off-shell Dirac hypersurface-deformation algebra closure** in local canonical variables whose constraint coefficients remain globally smooth across the bounce (without singular roots or piecewise gluing at the turnaround), paired with (b) an explicit proof of Lorentzian completeness and the complementary **minimal-class obstruction**.

## Result

**Theorem.** On an open neighborhood of the entire family of flat isotropic bouncing trajectories with positive scalar momentum in one holonomy period, there exist smooth local constraints \(H,D\) with the following properties.

* On homogeneous flat isotropic data the Hamiltonian density is exactly the improved sine constraint (1) below, including off its zero set in that neighborhood, with the original lapse.
* \(D\) generates ordinary spatial diffeomorphisms. The full hypersurface deformation brackets hold off shell with positive definite inverse metric \(Q^{ij}\). The associated spacetime metric transforms by spacetime diffeomorphisms with the usual identification of velocities. There is no restriction to scalar, vector or tensor modes.
* On the specified homogeneous zero-energy trajectories the metric volume equals the triad volume. The metric is Lorentzian throughout, causally geodesically complete and has bounded comoving orthonormal curvature components and scalar polynomial curvature invariants.

**Class.** The spatial metric and the spacetime scalar representative may depend ultralocally on canonical momenta. The coupling in the metric chart is shift-symmetric kinetic gravity braiding, specified below. No extra dynamical field is used. We retain spatial jets through order two in reduced canonical variables, allowing nonlinear dependence on those jets. This bounds the highest derivative of each field, without truncating products by total derivative count. Time evolution is canonical and first order. We impose the bounded periodic sine square in (1) and allow other coefficients smooth on the stated domain.

The assertion concerns covariance and background geometry. It gives neither a derivation from a quantum operator nor minimal matter coupling for perturbations. There is no assumption of a two-sided Einstein plus free scalar limit for inhomogeneous fields. In particular the scalar perturbations have a gradient instability, discussed below.

## 1. Canonical variables

Take smooth periodic data on the spatial three-torus of unit coordinate volume, or use compactly supported smearings on its flat cover. Work on the internal rotation quotient. Write the spatial metric variable and its conjugate density as \(q_{ij},\pi^{ij}\). The real connection interpretation is as follows. For a co-triad \(e_i^a\) and \(v=\sqrt{\det q}\), set
\[
 E^i_a=v e^i_a,\quad \mathcal A_i^a=\Gamma_i^a(e)+\gamma K_i^a,\qquad
 \pi^{ij}=\frac{v}{16\pi G_N}(K^{ij}-q^{ij}K^k_k),
 \quad K_{ij}=K_i^a e_{ja},\qquad \gamma\ne0\ \text{real}.
\]
Here \(G_N>0\), \(\Gamma\) is the torsion-free spin connection and the Gauss constraint is \(K_{[ij]}=0\). In these definitions \(K\) labels canonical data. Its physical interpretation as a velocity is not assumed. The integrated symplectic potential \(\int E^i_a\delta\mathcal A_i^a/(8\pi G_N\gamma)\) differs from \(\int\pi^{ij}\delta q_{ij}\) by an exact variation and a boundary term. Indeed, wedging the variation of \(D_\Gamma e=0\) with \(e\) gives \(2E^i_a\delta\Gamma_i^a\,d^3x\) as a spatial exterior derivative, and
\[
 E^i_a\delta K_i^a=\delta(v K^i_i)+\tfrac v2(K^{ij}-K^k_k q^{ij})\delta q_{ij}.
\]
This identifies the real reduced phase space locally since the metric fixes a triad up to a rotation at fixed orientation and the momentum determines the symmetric \(K\). Substitution of the unreduced connection may increase spatial jet order to three in \(E\), through differentiation of \(\Gamma\). The derivative count above uses \(K,E\) or the reduced variables.

Split off the trace pair by
\[
 b=\frac{2 q_{ij}\pi^{ij}}{3v},\qquad
 \pi^{ij}\delta q_{ij}= b\,\delta v+
 v^{2/3}\pi_{\rm tf}^{ij}\delta(v^{-2/3}q_{ij}),
\]
where the subscript means the traceless part. This is a canonical split into the volume pair and the cotangent bundle of unit determinant shapes. We leave the shape pair fixed.

Add one scalar pair \((\phi,p)\), where \(p>0\) is a density. For \(\ell>0\) take
\[
 A=6\pi G_N,\qquad c=A/\ell^2,\qquad C=-cv\sin^2(\ell b)+\frac{p^2}{2v}.
 \tag{1}
\]
In flat isotropy \(b=-K^i_i/(12\pi G_N)\) is proportional to the real connection component divided by the scale factor. The ordinary kinetic trace term is \(-Av b^2\). We use \(0<\ell b<\pi\).
In unit lapse and zero shift, put the bounce at time zero. Define
\[
 \omega=2\sqrt{Ac},\quad x=\omega t,\quad d=\sqrt{1+x^2},\quad
 w=d+x,\quad m=\sqrt{2c},\quad z=m/d,\quad h=\omega x/d^2 .
\]
Here \(w>0,\ d=(w+w^{-1})/2,\ x=(w-w^{-1})/2,\ \dot w=\omega w/d\).
Equation (1) gives \(\dot p=0,\ \dot\phi=p/v,\ \dot b=c\sin^2(\ell b)+p^2/(2v^2)\) and \(\dot v/v=-c\ell\sin(2\ell b)\). On \(C=0\) these integrate to
\[
 -\cot(\ell b)=x,\qquad v=p/z,\qquad \dot v/v=h,\qquad
 \phi=\phi_*+\int_0^t z(s)\,ds.                                           \tag{2}
\]
The canonical density \(p^2/(2v^2)\) reaches \(c\). The physical metric remains to be derived.

## 2. Constructing a regular metric Hamiltonian

Use a second canonical chart with spatial metric \(Q\), volume \(V\), volume momentum \(B\), scalar \(\Phi\) and momentum \(p\). First specify a spacetime action with signature \((-+++)\) in this chart. We will independently recover its metric from the brackets. Write
\[
 S=\int\sqrt{-g}\left(\frac{R^{(4)}}{16\pi G_N}
          +P(X)+G(X)\Box\Phi\right)d^4x,\qquad
 X=-g^{\mu\nu}\partial_\mu\Phi\partial_\nu\Phi>0 .
\]
Choose future normal velocity \(u=n^\mu\partial_\mu\Phi>0\). Define functions of a positive argument \(u\) by the following parametrization using the \(t\)-functions above and \(u(t)=2mw(t)\).
\[
 \mathcal P(u)=P(u^2)=zu-\frac{h^2}{4A},\qquad
 F'(u)=\frac{zu+\dot h/(2A)}{\dot u},\qquad
 G'(u^2)=-\frac{F'(u)}{2u^2}.                                             \tag{3}
\]
Take \(F(2m)=G(4m^2)=0\). The prime on \(G\) differentiates in \(X\). This defines smooth functions on the whole positive axis since \(u\) is a diffeomorphism from the real line onto that axis. There is no time dependence in the action's coefficients.

### Elimination of higher time derivatives

Write \(N>0,\ N^i\) for lapse and shift, \(D_i\) for the spatial covariant derivative, and in this chart only use \(K_{ij}\) for \((\dot Q_{ij}-{\cal L}_{\vec N}Q_{ij})/(2N)\). Set \(k_0=Q^{ij}K_{ij}\), \(s_i=D_i\Phi,\ y=s_i s^i,\ a_i=D_i\log N\). Thus \(X=u^2-y\). The Einstein term per \(NV\) is \((R[Q]+K_{ij}K^{ij}-k_0^2)/(16\pi G_N)\) up to divergence. Contracting the tangential Gauss identity gives \(R[Q]+k_0^2-K_{ij}K^{ij}\) for the spatial contraction of spacetime curvature. Subtracting twice \(R_{nn}=-n(k_0)-K_{ij}K^{ij}+\nabla_\mu a^\mu\) gives the stated result plus the divergence of \(2(k_0 n^\mu-a^\mu)\) before normalization.

Take \(I_u(u,y)=G(u^2-y)\) with \(I(2m,0)=0\), for example by integrating from \(\sqrt{4m^2+y}\) to \(u\). Put \(J=G(u^2-y)+2u I_y\), so \(J_u=2I_y\). Direct differentiation gives
\[
 \Box\Phi=-n(u)-k_0u+D_i s^i+a_i s^i,\qquad
 n(y)=-2K^{ij}s_i s_j+2s^i D_i u+2u a_i s^i .
\]
In the action replace \(-G n(u)\) by \(-n(I)+I_y n(y)\), integrate the normal divergence and use \(2I_y D_i u=D_i J-J_y D_i y\). Integrating \(s^iD_iJ\) with measure \(NV\) cancels the acceleration term \(J a_i s^i\). The scalar Lagrangian per \(NV\) is consequently
\[
 P(X)+(I-uG)k_0-2I_yK^{ij}s_i s_j+(G-J)D_i s^i-J_y s^iD_i y .             \tag{4}
\]
There are no derivatives of velocities or of the lapse. At \(y=0,\ I-uG=F(u)\) by (3) and the normalization. All boundary manipulations use variations compact in time and spatially periodic or supported away from the boundary.

### Homogeneous Legendre map

On homogeneous flat isotropic data the total Lagrangian per \(NV\) is
\[
 -k_0^2/(4A)+k_0F(u)+\mathcal P(u).
\]
Here \(k_0=\dot V/(NV)\) for zero shift. Consequently
\[
 B=F(u)-k_0/(2A),\qquad p/V=\mathcal P'(u)+k_0 F'(u).
\]
The Legendre transform in this sector is the stationary value
\[
 C_* = V[-A(B-F(u))^2+(p/V)u-\mathcal P(u)] .                            \tag{5}
\]
For \(V=p/z,\ k_0=h,\ u=2mw\) the second momentum equation follows by differentiating (3) and using \(\dot z=-hz\). Equation (5) vanishes and
\[
 B=F(u)-h/(2A),\qquad \dot B=zu>0 .
\]
These are Hamilton trajectories since \(\partial_B C_*=Vk_0,\ -\partial_V C_*=(p/V)u-C_*/V,\ \partial_p C_*=u\) at stationarity. In particular \(\Phi=\Phi_*+\int_0^t u(s)ds\).

The decisive test is invertibility at the bounce and at both extrema of the Hubble rate. The Schur complement of the trace entry \(-1/(2A)\) in the velocity Hessian is
\[
 M=\mathcal P''+h F''+2A(F')^2.
\]
Differentiating \(z=\mathcal P'+hF'\) along the orbit and using \(F'\dot u=zu+\dot h/(2A)\) gives
\[
 M=\frac{z}{\dot u^2}\big(-h\dot u+u\dot h+2Azu^2\big)
  =\frac{w^6+w^4+9w^2+1}{(1+w^2)^3}>0 .                                 \tag{6}
\]
For the last step use \(\dot h=\omega^2(1-x^2)/d^4,\ \dot u=\omega u/d\) and
\(4w^2(1-x^2-xd+2wd^3)=w^6+w^4+9w^2+1\).
The five trace-free velocities have a separate nondegenerate quadratic form at these data. Thus (4) and the gravitational term have a smooth full Legendre inverse in an open jet neighborhood of every such point. The branch is unambiguous along the orbit since \(B\) is strictly increasing. More explicitly one may use \(B\) as the parameter of the homogeneous branch, taking transverse neighborhoods around its graph and shrinking on overlaps by local uniqueness. A locally finite cover by relatively compact parameter intervals permits this shrinking also on the noncompact branch. No bound on the neighborhood radius uniform out to infinite time is needed.

## 3. Off-shell algebra in the metric chart

Let \(L\) be (4) plus the gravitational term per \(NV\). Solve \(2\Pi^{ij}=V L_{K_{ij}},\ p=V L_u\) on the branch just constructed. Define
\[
 H_*[N]=\int N(2\Pi^{ij}K_{ij}+pu-VL),\qquad
 D_*[\xi]=\int(\Pi^{ij}{\cal L}_\xi Q_{ij}+p{\cal L}_\xi\Phi).
\]
These definitions specify functions of spatial jets alone. The two generators give the Legendre transform because the velocities are \(2NK+{\cal L}_{\vec N}Q\) and \(Nu+{\cal L}_{\vec N}\Phi\). Differentiating at stationarity gives
\(\{Q,H_*[N]\}=2NK,\ \{\Phi,H_*[N]\}=Nu\), without derivatives of \(N\).
The cotangent action of \(D_*\) and the scalar-density weight of the Hamiltonian integrand give
\[
 \{D_*[\xi],D_*[\eta]\}=D_*[[\xi,\eta]],\qquad
 \{D_*[\xi],H_*[N]\}=H_*[{\cal L}_\xi N].
\]

Here is an off-shell derivation of the remaining bracket. It avoids inferring a constraint algebra just from a background action. Take **arbitrary histories** in the regular Legendre domain at zero shift and positive lapse. Apply the spacetime Lie derivative along \(\alpha n\) for a compactly supported descriptor \(\alpha\). Inserting \(g_{00}=-N^2,\ g_{0i}=0,\ g_{ij}=Q_{ij}\) gives
\[
 \delta Q=2\alpha K,\quad \delta\Phi=\alpha u,\quad
 \delta N=\dot\alpha,\qquad
 \delta N^i=Q^{ij}(\alpha\partial_jN-N\partial_j\alpha).
\]
The action variation vanishes by the scalar-density transformation of the original integrand. Evaluate the variation using the first-order action on the Legendre graph. The coefficients of all momentum variations vanish identically there, so we may take those variations to be the ones generated by \(H_*[\alpha]\) as well. For a canonical pair \(q,p_q\), varying \(p_q\dot q\) gives \(\delta p_q\dot q-\dot p_q\delta q\) up to an endpoint. Summing for these canonical variations gives \(-dH_*[\alpha]/dt+H_*[\dot\alpha]\), including integrations by parts in space. The explicit lapse variation cancels the second term. Hence
\[
 0=\int dt\,\big(-\{H_*[N],H_*[\alpha]\}-D_*[\delta\vec N]\big).
\]
There are no time derivatives of \(\alpha\) left. Localize in time. Every instantaneous phase point in this open domain can be realized this way by prescribing the velocities from its Legendre inverse at that instant and extending smoothly for a short time. Neither the constraints nor evolution equations for momenta have been used. Linearity extends from positive lapses to arbitrary smearings by differences on compact sets. We obtain
\[
 \{H_*[N],H_*[M]\}
 =D_*[Q^{ij}(N\partial_j M-M\partial_j N)] .                              \tag{7}
\]
The zero shift was merely a choice of multiplier for evaluating an identity independent of that multiplier.

For general shift \(S\) and deformation \(\alpha n+\xi\) with spatial \(\xi\), take
\[
 \delta N=\dot\alpha+\xi^i\partial_i N-S^i\partial_i\alpha,\qquad
 \delta S^i=\dot\xi^i+[\xi,S]^i+Q^{ij}(\alpha\partial_jN-N\partial_j\alpha).
\]
These are also the multiplier variations obtained by canceling the brackets in the canonical action. The spatial variation is \(2\alpha K+{\cal L}_\xi Q\). Substitution in
\[
 ds^2=-N^2 dt^2+Q_{ij}(dx^i+S^i dt)(dx^j+S^j dt)                        \tag{8}
\]
gives \(\delta g={\cal L}_{(\alpha/N,\,\xi-\alpha S/N)}g\) by the product rule and the velocity definition of \(K\). Likewise \(\delta\Phi=\alpha u+{\cal L}_\xi\Phi\). Thus the inverse metric in (7) has the required geometric transformation law. Identifying velocities in this statement is distinct from imposing field equations to close the brackets.

## 4. A pointwise symplectic map on an open set

Matching two Friedmann equations alone would not suffice. We now identify (1) and (5) as Hamiltonians on open sets, using the **same** parameter of Hamiltonian flow. For this step use only the two finite-dimensional volume and scalar pairs at a point. Use \(dv\wedge db+d\phi\wedge dp\) and the corresponding capitalized form, so contraction with a Hamilton vector field gives the differential of its Hamiltonian.

For energy \(e\) close to zero relative to \(p\), use the sections
\[
 \begin{array}{llll}
 C=e, & b=\pi/(2\ell), &\phi=\psi,&p=p,\\
 C_*=e, & B=0, &\Phi=\psi,&p=p .
 \end{array}
\]
At \(e=0\) the two volumes are \(p/m\). Both sections are transverse, since \(\dot b=2c,\ \dot B=zu=4c\) there. Thus the volumes are determined smoothly near the sections. Starting from these respective points flow by the respective Hamiltonian for time \(\tau\). Denote the maps from \((\tau,e,\psi,p)\) by \(T,T_*\). This uses ordinary differential equations in an auxiliary finite-dimensional space only. Evaluating either map at a spatial point calls for no spatial integration, no knowledge of a solution of the field equations and no chosen background time.

Both pullbacks of the symplectic forms are precisely
\[
 d\tau\wedge de+d\psi\wedge dp .                                         \tag{9}
\]
In fact contraction with \(\partial_\tau\) gives \(de\). At fixed \(\tau\) symplecticity of Hamilton flow reduces the other components to the section, where the volume term vanishes since the corresponding momentum is constant. This proves (9) and local invertibility. Use the common open domain of parameters on which both flows from their sections remain in the regular charts with \(\dot b,\dot B>0\) throughout the interval from zero to \(\tau\). It contains every \(e=0,\ \tau\in\mathbb R,\ \psi\in\mathbb R,\ p>0\) by (2), (3) and (6), with openness following by continuous dependence on each compact time segment. Each map is injective there. Tracing any endpoint back to its section is unique by strict monotonicity along the admitted segment and uniqueness of flow. Choose the initial section branches on a sufficiently small interval of \(e/p\) as above.

The change \({\cal T}=T_*\circ T^{-1}\) therefore satisfies \(C_*\circ{\cal T}=C\) exactly, and fixes \(p\). For \(e=0\), \(V=v=p/z\) at every time, while \(\Phi-\phi=\int_0^t(u-z)\,ds\). The spacetime scalar is generally different from the original canonical coordinate. In particular \(u/z=1+w^2\) becomes large on the expanding low-density limb.

Extend \({\cal T}\) pointwise, fixing the unit determinant shape and its conjugate. In particular
\[
 Q_{ij}=(V/v)^{2/3}q_{ij}.
\]
The change commutes with spatial diffeomorphisms. Indeed \(v,p,e\) all scale by a common positive Jacobian at a point. Both Hamiltonians have degree one in the density variables, so the section volumes and flowed volumes scale the same way while \(b,B\), scalar coordinates and time parameter are invariant under this rescaling. The unchanged shape pair has its natural tensor density transformation. The map preserves the field symplectic form by integration of (9). It also preserves the spatial generator exactly. Contract the volume and scalar symplectic form with the Euler field \(v\partial_v+p\partial_p\), which is carried to \(V\partial_V+p\partial_p\). This gives the invariant primitive \(v\,db-p\,d\phi\) and its counterpart. Evaluating its negative on a spatial Lie derivative yields the canonical integrand \(b{\cal L}_\xi v+p{\cal L}_\xi\phi\) modulo \({\cal L}_\xi(vb)\), which integrates to zero. The shape contribution is unchanged.

Finally take \(H=H_*\circ{\cal T}\), \(D=D_*\circ{\cal T}\). These formulas specify the extension for arbitrary smooth data whose jets lie in the open domain. In flat isotropy the shape momentum is zero, all spatial derivatives vanish and (5) pulls back to (1). Constant lapse evolution preserves that sector since derivative terms vary there by spatial divergences or zero, and the isotropic algebraic terms have zero traceless variation. The spatial constraint vanishes there. No truncation of a Poisson bracket has been made. Pulling back (7) and the transformations of (8) proves the asserted closure and covariance, including inhomogeneous perturbations at and through both zeros of \(\cos(2\ell b)\).

## 5. Geometry and the scope of the holonomy restriction

The sign and positive definiteness in (7) give Lorentzian normal deformations with (8) across the whole high-curvature region. On (2), \(Q=q\). Up to constant spatial normalization the proper-time line element has scale factor
\[
 a=(p/m)^{1/3}(1+\omega^2t^2)^{1/6},\qquad
 {\cal H}=\dot a/a=h/3,\qquad {\cal H}^2=\tfrac{8\pi G_N}{3}\rho(1-\rho/c),
 \quad \rho=z^2/2 .
\]
Here \(\rho\) is the density in (1). It need not be the stress energy density of a minimally coupled field in the metric chart. In the comoving orthonormal frame the independent curvature components are
\[
 R_{0i0j}=-(\dot{\cal H}+{\cal H}^2)\delta_{ij},\qquad
 R_{ijkl}={\cal H}^2(\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk}).
\]
These follow from \(\Gamma^0_{ij}=a\dot a\delta_{ij}\) and \(\Gamma^i_{0j}={\cal H}\delta^i_j\) in coordinate components. Both \(h,\dot h\) are bounded and tend to zero at either end. For any nonconstant causal geodesic, spatial translations give constants \(P_i=a^2 dx^i/d\lambda\), and
\[
 (dt/d\lambda)^2=\epsilon+|P|^2/a^2
\]
with \(\epsilon=1\) in timelike proper time and \(\epsilon=0,\ |P|>0\) for affine null time. Finite \(t\) endpoints are regular by these equations, also on the torus by lifting. The right hand side is bounded above by a finite constant because \(a\ge(p/m)^{1/3}>0\). Infinite positive and negative time thus require infinite affine length.

**A restricted obstruction, derived from the bracket.** Consider the smaller class with ordinary \(D\), no derivatives of momenta, pure curvature term \(-v R[q]/(16\pi G_N)\), and otherwise ultralocal gravitational kinetic density reducing to \(-Av f(b)\) at pure trace. Assume rotational invariance, so the first shear variation there vanishes. Couple an ordinary minimally coupled scalar with Hamiltonian \(p^2/(2v)+v q^{ij}\partial_i\phi\partial_j\phi/2\). Suppose the bracket has the pure form (7) with a smooth structure function.

Test it on spatially flat constant \(q\), constant \(\phi,p\), and \(\pi^{ij}=vb(\mathbf x)q^{ij}/2\) with arbitrary smooth \(b\) near a constant. Scalar gradient variations vanish. The momentum derivative of the kinetic part is \(-2A N f'(b)q_{ij}/3\). The part of the curvature variation with derivatives of the lapse is
\(-v(D^iD^jN-q^{ij}\Delta N)/(16\pi G_N)\), by varying the scalar curvature and integrating twice. All algebraic terms proportional to \(NM\) cancel. Thus
\[
 \begin{aligned}
 \{H[N],H[M]\}
 &=-\tfrac12\int v f'(b)(M\Delta N-N\Delta M)\\
 &=-\tfrac12\int v f''(b)\,\partial^i b\,(N\partial_i M-M\partial_i N).
 \end{aligned}
\]
On these data \(D_i=-2q_{ij}D_k\pi^{jk}=-v\partial_i b\), where the derivative on the momentum density is the metric covariant derivative. Linearize at constant \(b=b_0\) with \(b=b_0+\epsilon l\). Since the diffeomorphism density vanishes at zeroth order, only the background \(Q^{ij}_0\) occurs at first order on the right of (7). Consequently
\[
 Q^{ij}_0=\tfrac12 f''(b_0)q^{ij}.
\]
Indeed, the contraction of the difference with \(\partial_i l\) pairs to zero with every one-form \(N\,dM-M\,dN\). These span the test one-forms since \(2N\,dM=(N\,dM-M\,dN)+d(NM)\) and locally one may cut off the coordinate functions. The gradient of \(l\) is arbitrary at a point.

With nonzero scalar momentum the usual minimal gradient term would also require the undeformed coefficient on flat pure-trace data. To see this, instead vary just \(\phi\) around a constant at constant \(b\). The scalar bracket to first order is \(\int p\,\partial^i\phi\,(N\partial_iM-M\partial_iN)\) by one integration by parts. The same test gives \(Q^{ij}_0=q^{ij}\), hence \(f''=2\). This already precludes the sine on an open interval. Even if the minimal scalar-gradient condition is relaxed, the first test alone obstructs a positive structure function whenever its other hypotheses still hold and \(f''\le0\).


**Which restrictions matter?** Bounded periodicity of the homogeneous replacement does not itself imply a signature change. For comparison, in a class additionally enforcing \(Q^{ij}=\beta q^{ij}\) on the background with \(\beta=f''(b)/2\) for \(f=\sin^2(\ell b)/\ell^2\), one has \(\beta=\cos(2\ell b)=(x^2-1)/(x^2+1)\). This extra relation would give zeros at \(x=\pm1\) and opposite signature sign inside. With the same lapse the exterior metric scale \(a/\sqrt{\beta}\) has logarithmic derivative \({\cal H}-\dot\beta/(2\beta)\) with a pole. Its spatial curvature components in the spacetime orthonormal frame diverge and even comoving proper time to the pole is finite. A bounded extra multiplier cannot remove the zeros. Enforcing a constant unit factor by compensation would require poles. More generally a nonconstant twice continuously differentiable periodic \(f\) has second derivative of both signs since its integral over a period vanishes and it cannot be identically zero. The obstruction in this comparison uses the additional second-derivative relation. Our pulled-back gradient and matter terms do not obey it. There is no division by \(f''\) in the construction. The chart can be copied on disjoint translated open periods by constant translations of \(b\), which are canonical and change the integrated diffeomorphism generator only by a boundary term. We claim no smooth bounded periodic extension of all inhomogeneous coefficients across the missing period endpoints.

The result therefore answers an existence question with a specified nonminimal coupling and spatial derivative class. The background metric tests concern geodesics of (8). The scalar characteristic speed is a different test, which we calculate next.

## Appendix. The scalar gradient on the flat sine bounce

**Result.** The spacetime metric stays Lorentzian. The scalar perturbation has positive kinetic coefficient and a squared sound speed that passes through zero once before the bounce, equals \(-1/3\) at the bounce, and stays negative on the expanding limb. In particular, regularity of the time evolution of each fixed Fourier mode does not imply stability at high spatial frequency.

### Model and conventions

Use signature \((-+++)\) and the action
\[
 S=\int\sqrt{-g}\big[\tfrac12 M^2R^{(4)}+P(X)+G(X)\Box\Phi\big]\,d^4x,
 \qquad X=-\partial_\mu\Phi\,\partial^\mu\Phi,\qquad M^2=\frac{3}{4A}.
\]
Here \(M^2\) denotes the squared reduced Planck mass. The velocity Hessian's Schur complement is denoted by \(D\) below. With \(A=6\pi G_N>0\) and critical density \(c>0\), set
\[
 \omega=2\sqrt{Ac},\qquad x=\omega t,\quad d=\sqrt{1+x^2},\quad
 w=d+x,\quad m=\sqrt{2c},\quad z=m/d.
\]
On the background with positive scalar momentum \(p\), take
\[
 a^3=p/z,\qquad h=3H=3\dot a/a=\omega x/d^2,\qquad
 u=\dot\Phi=2mw,\qquad \dot u=\omega u/d.
\]
Define the coupling through this parametrization of \(u>0\),
\[
 \mathcal P(u)=P(u^2)=zu-\frac{h^2}{4A},\qquad
 F'(u)=\frac{zu+\dot h/(2A)}{\dot u},\qquad
 G'(u^2)=-\frac{F'(u)}{2u^2}.
\]
All primes on \(F,\mathcal P\) differentiate in the velocity argument. The prime on \(G\) differentiates in \(X\). Differentiating \(\mathcal P\) and using \(\dot z=-hz\) gives
\[
 z=\mathcal P'(u)+hF'(u).
 \tag{S1}
\]

### Reduction in uniform scalar gauge

Work on the flat three-torus and consider nonzero wave vectors. Since \(u>0\) we can use a time diffeomorphism to set the scalar field perturbation to zero. The scalar spatial gauge removes the longitudinal Hessian from the spatial metric. Write
\[
 Q_{ij}=a^2e^{2\zeta}\delta_{ij},\qquad N=1+\alpha,\qquad
 S^i=a^{-2}\delta^{ij}\partial_j\beta,\qquad T=\partial_i S^i .
\]
Here \(S^i\) denotes the shift. The physical normal velocity is \(U=u/N\). With \(K_{ij}=(\dot Q_{ij}-\mathcal L_S Q_{ij})/(2N)\), \(K=K^i_i\), and normal \(n\), one has \(\Box\Phi=-n(U)-KU\). For a primitive \(J'(U)=G(U^2)\), integration of \(-n(J)\) gives \(KJ\) up to a divergence. The braiding term thus contributes \(KF(U)\), since \(F(U)=J(U)-UG(U^2)\) up to an additive constant that contributes a boundary term. The Einstein scalar curvature in the action contributes \({}^{(3)}R+K^i_jK^j_i-K^2\) up to a divergence.

Define \(Y=H+\dot\zeta-S^i\partial_i\zeta\) and \(B^i_j=a^{-2}\delta^{ik}\partial_k\partial_j\beta\). Then
\[
 NK^i_j=Y\delta^i_j-B^i_j,\qquad
 N^2(K^i_jK^j_i-K^2)=-6Y^2+4YT+\operatorname{tr}(B^2)-T^2 .
\]
The spatial integral of the last two terms with background coefficients vanishes by integration by parts. Only those coefficients enter at quadratic order. Thus up to cubic terms and boundary contributions the action density becomes
\[
 a^3 e^{3\zeta}\left[
 L(N,Y)-\tfrac13 L_Y(N,Y) T +\tfrac12 M^2 N\,{}^{(3)}R\right],
 \quad
 L(N,Y)=-3M^2Y^2/N+3F(u/N)Y+N\mathcal P(u/N).
\]
The background identities \(L_N=0\) and \(\frac{d}{dt}(a^3 L_Y)=3a^3 L\) at \(N=1,Y=H\) follow from (S1) and the defining equations of \(F,\mathcal P\). The first eliminates the term \(\zeta\alpha\). The second cancels \(\zeta^2\) against the integration by parts of \(3\zeta L_Y\dot\zeta\). The terms \(-L_Y(S^i\partial_i\zeta+\zeta T)\) likewise integrate to zero. The conformal curvature
\[
 {}^{(3)}R=a^{-2} e^{-2\zeta}(-4\Delta\zeta-2|\nabla\zeta|^2)
\]
uses flat coordinate derivatives. Set
\[
 \begin{aligned}
 \Theta&=L_{NY}/6=M^2 H-uF'/2,\\
 \Sigma&=L_{NN}/2=-3M^2H^2+3H(uF'+u^2F''/2)+u^2\mathcal P''/2.
 \end{aligned}
\]
Expanding the remaining terms, including the curvature term, yields the complete quadratic scalar action
\[
 S^{(2)}=\int a^3\left[
 -3M^2\dot\zeta^2+6\Theta\alpha\dot\zeta+\Sigma\alpha^2
 +2(M^2\dot\zeta-\Theta\alpha)T
 +\frac{M^2}{a^2}\big(|\nabla\zeta|^2-2\alpha\Delta\zeta\big)
 \right]\,d^3x\,dt .
\]
For nonzero wave vectors variation of \(\beta\) forces \(\alpha=M^2\dot\zeta/\Theta\) whenever \(\Theta\ne0\). Variation of \(\alpha\) then fixes \(T\). Substituting this lapse and integrating the mixed spatial derivative term by parts in space and time gives
\[
 S^{(2)}=\int a^3\left[\mathcal G_S\dot\zeta^2-\frac{\mathcal F_S}{a^2}|\nabla\zeta|^2\right]d^3x\,dt,\qquad
 \mathcal G_S=3M^2+\frac{M^4\Sigma}{\Theta^2},\qquad
 \mathcal F_S=\frac1a\frac{d}{dt}\left(\frac{aM^4}{\Theta}\right)-M^2 .
 \tag{S2}
\]
This calculation uses the field equations of the background for a physical stability test. It requires no gauge condition on the unreduced constraint algebra.

### Coefficients and change of sign

Define
\[
 D=\mathcal P''+hF''+2A(F')^2 .
\]
Direct substitution gives \(\Sigma+3\Theta^2/M^2=u^2D/2\). Also differentiating (S1) gives
\[
 D\dot u=-hz-\dot h F'+2AF'(zu+\dot h/(2A))=-4Az\Theta.
\]
For \(r=w^2\) and \(J_0(r)=r^3+r^2+9r+1\), put \(y=-\omega\Theta/c\). From the formula for \(F'\),
\[
 y=2w+\frac{1-x^2}{d^3}-\frac{x}{d^2}
   =\frac{2w J_0(r)}{(1+r)^3},\qquad
 D=\frac{y}{2w}=\frac{J_0(r)}{(1+r)^3}.
\]
In particular \(\Theta<0\) and \(D>0\) at every finite time. Equation (S2) reduces to
\[
 \frac{\mathcal G_S}{M^2}=\frac{3}{D},\qquad
 \frac{\mathcal F_S}{M^2}=3\,\frac{dy/dx}{y^2}-\frac{x}{d^2 y}-1 .
\]
Using \(dw/dx=w/d\), the squared sound speed becomes
\[
 \begin{aligned}
 c_s^2=\frac{\mathcal F_S}{\mathcal G_S}
 &=\frac{1}{1+r}+\frac{2r}{(1+r)D}\frac{dD}{dr}
      -\frac{r-1}{3(1+r)^2}-\frac D3\\
 &=\frac{3+60r-83r^2-76r^3+r^4-r^6}
          {3(1+r)^3 J_0(r)} .
 \end{aligned}
\]
The numerator divided by \(r>0\) has derivative \(-3/r^2-83-152r+3r^2-5r^4<0\), since \(3r^2-5r^4\le9/20\). The numerator is positive at \(r=1/4\) and negative at \(r=1\). As time increases, \(r\) rises strictly from zero to infinity and reaches one at the bounce. At that event \(\mathcal G_S=2M^2\), \(\mathcal F_S=-2M^2/3\) and \(c_s^2=-1/3\).

For each wave vector \(k\), the linearized equation is
\[
 \frac{d}{dt}(a^3\mathcal G_S\dot\zeta_k)+a\mathcal F_S |k|^2\zeta_k=0 .
\]
Its coefficients are regular on compact time intervals. On any closed interval of positive length with \(\mathcal F_S<0\), set \(d\tau=dt/(a^3\mathcal G_S)\). The equation becomes \(\partial_\tau^2\zeta_k=|k|^2(-a^4\mathcal G_S\mathcal F_S)\zeta_k\) with the coefficient in parentheses bounded below by some \(\delta>0\). Initial value one and zero initial derivative give a positive solution bounded below by \(\cosh(|k|\sqrt\delta\,(\tau-\tau_0))\) forward from the left endpoint, by the integral equation and iteration. Thus high frequencies are exponentially amplified. This scalar instability concerns the reduced field equation. Spacetime signature and background causal geodesics are determined separately by the metric in the deformation algebra.

## Supplement. A hyperbolic comparison with an extra matter field

One may additionally want a hyperbolic linear initial-value problem for smooth perturbations. The following alternative gives real, nonzero propagation speeds for both scalar fields. Its price is a negative kinetic energy, so it supplies no positive-energy or quantum stability assertion. It is independent of the scalar-gradient calculation above.

Use the same real variables and two homogeneous massless scalars with coordinates \(\varphi=(\phi_1,\phi_2)\) and momenta \(p=(p_1,p_2)\). Take \(p_1>0,\ |p_2|<p_1\) and
\[
 C_2=-cv\sin^2(\ell b)+(p_1^2+p_2^2)/(2v).
\]
Select the family with \(p_2=0\) to reproduce exactly the one-scalar bounce with a constant spectator in this chart. Both scalar pairs are retained off shell. Write \(P=\sqrt{p_1^2+p_2^2}\), \(Z=p_1+p_2\). This map \(g:p\mapsto(P,Z)\) is homogeneous of degree one and invertible on the cone. Its determinant is \((p_1-p_2)/P>0\), and \(p_1-p_2=\sqrt{2P^2-Z^2}\).

In the metric chart take the same Einstein action and replace all scalar terms by
\[
 \tfrac12 X_\Psi-\tfrac34 c^{1/3} X_\chi^{2/3},\qquad
 X_f=-\partial_\mu f\,\partial^\mu f ,
\]
with \(\chi\) timelike and negative normal velocity. At zero spatial gradient the momenta are \(P=V\dot\Psi\), \(Z=V c^{1/3}(-\dot\chi)^{1/3}\) in unit lapse. The velocity derivatives divided by volume are \(1\) and \(-c^{1/3}(-\dot\chi)^{-2/3}/3\), both nonzero for every finite strictly negative \(\dot\chi\). The full local Legendre transform thus exists near the orbit. It gives
\[
 C_{2*}=-AVB^2+\frac{P^2}{2V}-\frac{Z^4}{4cV^3}.                          \tag{10}
\]
Indeed \(\dot\chi=-(Z/V)^3/c\). With the full spatial-gradient dependence of the displayed action, the argument in Section 3 applies verbatim, summing over the two scalar pairs. It requires only invariance of the action, regularity of the velocity map and absence of lapse derivatives and velocity derivatives in the integrated Lagrangian.

For clarity, the zero-energy solution of (10) at unit lapse is
\[
 V^2=V_0^2+2AP^2 t^2,\qquad V_0^2=\frac{Z^4}{2cP^2},\qquad
 B=-\frac{P^2t}{V^2}.
\]
It solves \(\dot V=-2AVB,\ \dot B=AB^2+P^2/(2V^2)-3Z^4/(4cV^4)\) by substitution, with the two scalar velocities just given. Conversely the zero-energy constraint implies \(V\ge V_0\) and determines \(B\) up to the sign of time, giving this whole orbit. On it,
\[
 \frac{d(VB)}{dt}=-\frac{Z^4}{2cV^3}<0.                                 \tag{11}
\]
For the source use (2) with \(p\) there replaced by \(P\) in the volume formula and scalar velocities \(p_i/v\). Thus \(V=v\) for \(p_2=0\) since \(P=Z=p_1\).

To implement the full symplectic identification, on the section \(b=\pi/(2\ell)\) take \(\varphi=\psi\), and on \(B=0\) take \((\Psi,\chi)=(Dg_p)^{-{\mathsf T}}\psi\), as column vectors. Use equal energy \(e\) and corresponding momenta \(p,g(p)\). The section one-forms \(\psi^{\mathsf T}dp\) and \((\Psi,\chi)^{\mathsf T}d(P,Z)\) agree, hence the section symplectic forms agree. Section volumes vary smoothly near zero energy because \(\dot b>0\) and (11) gives \(\dot B<0\) there. Use the same flow construction as in Section 4, with monotonicity of \(VB\) replacing monotonicity of \(B\) for return to the section. On every compact zero-energy time segment the strict inequalities persist in an open neighborhood. The pullbacks are \(d\tau\wedge de+\sum_i d\psi_i\wedge dp_i\). Density rescaling commutes with the sections since \(Dg_p\) has degree zero. The primitive and shape arguments of Section 4 now give the ordinary spatial generator and an exact, off-shell extension of \(C_2\). Again the spatial jet order is at most two in the reduced variables. The metric and holonomy conclusions on the selected orbit are exactly those of Section 5. In fact the other orbits in the cone also give a regular positive minimum scale and complete causal geodesics by the same estimates applied to \(V^2\).

Finally for a scalar term \(J(X_f)\), the scalar equation is \(\nabla_\mu(J'\nabla^\mu f)=0\) and its principal tensor is
\[
 J' g^{\mu\nu}-2J''\partial^\mu f\partial^\nu f .
\]
In a frame normal to its homogeneous levels the diagonal entries are \(-(J'+2X_fJ''),J',J',J'\). The squared wave speeds are therefore \(1\) and \(3\), since for the second field \(J'+2XJ''=J'/3<0\). The second cone is wider than the metric cone. This does not alter the signature in (7).

To see explicitly the linear hyperbolicity in the metric chart use generalized harmonic coordinates with prescribed contracted Christoffel symbols equal to their background values as functions of the coordinates. Subtraction of the symmetrized covariant derivative of the lowered gauge discrepancy from the Ricci tensor cancels its mixed second derivatives, leaving principal part \(-g^{\mu\nu}\partial_\mu\partial_\nu g_{\alpha\beta}/2\). Indeed the other second derivatives in the coordinate Ricci formula are the symmetrized derivatives of \(g_{\alpha\lambda}g^{\mu\nu}\Gamma^\lambda_{\mu\nu}\), modulo first derivatives. The stress tensor uses first derivatives only, and the scalar equations differentiate the metric at most once. Gauge discrepancy \(C_\nu\) propagates homogeneously by \(\Box C_\nu+R_\nu{}^\mu C_\mu=0\), obtained by taking the divergence of the trace-reversed reduced equation using the contracted Bianchi identity and the scalar equations. Vanishing initial discrepancy and the normal Einstein constraints give zero normal derivative as well, since the normal projections of \(\nabla_{(\mu}C_{\nu)}-g_{\mu\nu}\nabla_\lambda C^\lambda/2\) then vanish and tangential derivatives are zero.

On a compact background time interval, after division by the nonzero time coefficients, the linearized system has diagonal principal operators \(\partial_t^2-v_j^2 a^{-2}\Delta\) with \(v_j^2=1\) or \(3\), and smooth bounded lower-order coefficients depending only on time. For a Fourier vector \(k\) and component amplitudes \(U_j\), differentiate
\[
 \sum_j\big(|\dot U_j|^2+(1+v_j^2 |k|^2/a^2)|U_j|^2\big).
\]
The leading terms cancel and the remaining terms are bounded in absolute value by a constant times this sum, independent of \(k\), by \(2|ab|\le |a|^2+|b|^2\). Integration preserves rapid decay of smooth initial Fourier data in both time directions. This also gives uniqueness for the homogeneous gauge propagation equation. The local metric-chart conversion to momenta and the smooth pointwise canonical transformation carry these smooth perturbations through the bounce. This positive estimate is for the linear PDE and does not change the negative sign of the second field's kinetic energy.

