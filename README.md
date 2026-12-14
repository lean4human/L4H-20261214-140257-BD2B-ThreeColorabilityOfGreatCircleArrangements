# Three-coloring the crossing points of great circles

## Original statement

In every finite family of distinct great circles on the unit sphere with no three concurrent, can one assign three colors to the intersection points so that consecutive crossings along each circle receive different colors?

## Source or original work

Felsner, Hurtado, Noy and Streinu posed the arrangement graph question. Stan Wagon posed the equivalent face coloring question for zonohedra. The Open Problems Project records both as Problem 44.

## Definitions and assumptions

Colors come from a palette of three. Two distinct crossings are consecutive if one of the arcs joining them on a common circle has no crossing in its interior. Antipodal crossings are distinct vertices and may receive different colors.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Three-Colorability of Arrangements of Great Circles

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000044

File SHA-256: e8b6279e4a3f8933a017752c7207c3f56c4a9f83b6b61bc704294b91eee10156

Problem 44, Statement, arrangement graph formulation

Is every zonohedron face $3$-colorable when viewed as a planar map?
An equivalent question, under a different guise, is the following:
is the arrangement graph of great circles on the sphere always
vertex $3$-colorable?
(The \emph{arrangement graph} has a vertex for each intersection point,
and an edge for each arc directly connecting two intersection points.)
Assume that no three circles meet at a point,
so that this arrangement graph is $4$-regular.
