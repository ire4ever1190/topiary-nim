import std/[
  macros,
  strutils,
  asyncdispatch
]
import bar

## test
type
  Foo = enum
    A, B
    C = 3
    D = (4, "test")
  L = enum
    Test
  Str = string
  Person = ref object of RootObj
    name: string
    age: int
# a
var a, b: int = 9
## a
proc hello(a: int, b: int): string =
  echo "hello"
## a
func test(a: int) =
  debugEcho "9"
  discard
# d

## a
app -> get:
  echo 1
  echo 2
  echo 3

template noExcept(body: untyped) =
  try:
    body
  except Exception as e:
    echo "No exceptions please"

macro debug(body: untyped) =
  ## Prints the body
  echo body.treeRepr
  return newStmtList()

converter toInt(x: string): int =
  let num = x.parseInt()

  echo "Got ", num

  return num

proc handleNum(x: proc (x: int)) =
  x(9)

#d

##d
proc test(): Future[int] {.async.} =
  ## Does nothing
  9

proc randomNum(): int = 6

handleNum do (num: int):
  echo num

when defined(debug):
  echo "Debug mode"
  echo("Call")
else:
  echo "Not debug"

for i in 0 ..< 30:
  echo i
block:
  if foo:
    9
  else:
    echo 9
discard 3 # Does nothing

when false:
  echo "Do nothing"

echo "test" #[
     ^ Warning ]#

block:
  echo "test" #[
         ^ Errpr ]#
