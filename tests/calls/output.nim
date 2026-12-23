# Command calls
echo "hello"
stdout.writeline "hello"

# Function calls
echo("hello")
stdout.writeline("hello")

# Attached to string
fmt"hello world"

# In nimscript, this is common and I want it formatted like this
--define:ssl

raise (ref ValueError)(msg: "Idk")

foo(proc (x: int): int = x)

let slice = values[0 ..^ 1]
let spacedSlice = values[0 .. ^1]
let mixedSlice = values[0 .. ^1]
let prefixSlice = values[..^1]
let json = $ %*value
let pointer = cast[ptr int](addr value)
