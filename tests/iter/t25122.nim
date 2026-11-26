discard """
  output: '''
1 1
1 2
2 1
2 2
6 6
'''
"""

# issues #25122, #15353, #16417: a lambda in an inlined loop body that is duplicated
# must refer to the duplicated loop variables

iterator v(): int =
  when nimvm:
    yield 0
  else:
    yield 0
for _ in v():
  for c in v():
    (; let _: proc() = proc() = discard c)

iterator w(): int =
  yield 1
  yield 2
for a in w():
  for c in w():
    let x: proc() = proc() = echo a, " ", c
    x()

# bug #15353
import std/os
for unusedVar in walkDir("."):
  let outside = "x"
  let closure = proc(): string = outside

# bug #16417
proc all(s: openArray[int], pred: proc(x: int): bool): bool =
  for i in s:
    if not pred(i):
      return false
  return true

proc f(t: seq[bool]): seq[bool] =
  result = t

iterator getMatrixVariants(t: seq[bool]): seq[bool] =
  for v in [t, f(t)]:
    yield v

iterator getMatrixVariantsUnrolled(t: seq[bool]): seq[bool] =
  yield t
  yield f(t)

let matrix = @[true, true, false, true]

var countGood = 0
for v in getMatrixVariants(matrix):
  for b in v:
    if [0].all(proc(d: int): bool = b):
      inc countGood

var countUnrolled = 0
for v in getMatrixVariantsUnrolled(matrix):
  for b in v:
    if [0].all(proc(d: int): bool = b):
      inc countUnrolled

echo countGood, " ", countUnrolled
