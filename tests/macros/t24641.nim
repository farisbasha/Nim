discard """
  action: reject
  errormsg: "'a' is a local symbol of 'p' and cannot be used outside of it; use backticks to insert its value via 'quote'"
  line: 15
"""

# issue #24641: a local of a macro leaked into its output via `quote`

import std/macros

macro p(): untyped =
  result = newStmtList()
  var a: int
  result.add quote do:
    discard a

p()
