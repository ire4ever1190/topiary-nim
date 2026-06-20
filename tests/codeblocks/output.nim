import std / unittest

suite "Some tests":
  # Everything in here is a test

  test "Basic":
    # Some check
    check 1 + 1 == 2
  # Test
  test("another"):
    check false

  test("Do syntax") do:
    check true
