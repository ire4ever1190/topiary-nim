##[
  Literal   spacing
    and code-like text: type # not code
]##
runnableExamples:
  echo "example"

proc documented() =
  ## First doc line
  ## Second doc line
  # Ordinary comment
  echo "body"

proc inlineDoc() = ## Inline doc
  echo "inline"

if true: # Inline condition comment
  echo "yes"

type
  First = object
    ## Object docs
    field: string
      ## Field docs

type
  # Leading type comment
  Second = int

type
  Collapsed = int
    ## Collapsed docs

let
  # Leading variable comment
  value = 1
  first = 1 # Inline first
  second = 2

type InlineEnum = enum
  A = "a" # Inline A
  # Standalone comment
  B = "b"
