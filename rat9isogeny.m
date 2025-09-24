Q := Rationals();
R<t> := FunctionField(Q);

// curve coefficients given in Ingram's Appendix
// for an EC E with a rational 9-isogeny
// (more precisely: E can be a twist of this E_t)

A := -3*t*(t^3 - 24);
B :=  2*(t^6 - 36*t^3 + 216);
E_t := EllipticCurve([0,0,0,A,B]);


jInvariant(E_t);
//(t^12 - 72*t^9 + 1728*t^6 - 13824*t^3)/(t^3 - 27)
// = t^3*(t^3-24)^3 / (t^3-27)

Discriminant(E_t);
//2985984*t^3 - 80621568
// = 2^12 * 3^6 * (t^3-27)

// specialize at t = -6
E1 := EllipticCurve([0,0,0, Evaluate(A,-6), Evaluate(B,-6)]);
HasComplexMultiplication(E1);
//true -27

// specialize at t = 0
E2 := EllipticCurve([0,0,0, Evaluate(A,0), Evaluate(B,0)]);
HasComplexMultiplication(E2);
//true -3



C := EllipticCurve([0, 0, 0, 0, -27]);
RankBounds(C);
//0 0

TorsionSubgroup(C);
//Abelian Group isomorphic to Z/2
//Defined on 1 generator
//Relations:
//    2*$.1 = 0

// Hence C has only two rational points:
// [3 : 0 : 1] and a point at infinity