type Foo = int

type
  Bar = string
  A = string

type
  Foo = enum
    A,B
    C = 3
    D = (4, "test")

type
  A = distinct int

  IDs = seq[int]



type
  Something = enum
    A
    # These are some
    # comments we've attached
    B
    C
