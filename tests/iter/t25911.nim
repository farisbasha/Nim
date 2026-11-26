discard """
  matrix: "--mm:refc; --mm:orc"
  output: '''
0 ("a", 1)
0 ("b", 2)
0 ("c", 3)
'''
"""

# issue #25911: unpacking a `lent` tuple element of an iterator must not
# change the iterator's return type for later loops

iterator y(a: (string, int)): (int, lent (string, int)) = yield (0, a)

for _, (_, _) in y(("", 0)): discard
for r in [("a", 1)]:
  for i, x in y(r): echo i, " ", x

iterator z(a: array[1, (string, int)]): (int, lent (string, int)) = yield (0, a[0])

for _, (_, _) in z([("", 0)]): discard
for r in [[("b", 2)]]:
  for i, x in z(r): echo i, " ", x

proc main =
  for _, (_, _) in y(("", 0)): discard
  for r in [("c", 3)]:
    for i, x in y(r): echo i, " ", x

main()
