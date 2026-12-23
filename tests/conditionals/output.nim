let inlineIf = if true: 1 else: 2
let inlineWhen = when true: 1 else: 2

let multiline = if true:
    1
  elif false: 2
  else: 3

var a = if true:
    1
  elif false: 2
  else: 3

proc classify(x: int): string =
  case x
  of 1:
    "one"
  of 2, 3:
    "many"
  else:
    "other"

let classification = case x
  of 1:
    "one"
  else:
    "other"

block finding:
  break finding
