# Long calls, I like over multiple lines
app.addCORS(
  origins = ["http://localhost:8080", "https://example.com"],
  methods = {HttpGet, HttpPost, HttpPut},
  headers = ["Content-Type", "X-Custom-Header"],
  credentials = true,
  exposeHeaders = ["X-Custom-Header"],
  maxAge = 10.minutes
)

const something = {
  "Foo": "bar",
  "Hello": "world"
}

const arrays = [
  1,
  2,
  3
]
