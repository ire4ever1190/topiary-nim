; Infix expressions
; A + B
(infix_expression
  .
  _
  .
  _ @prepend_space @append_space
  .
  _)

[
  ; Keywords
  "as"
  "when"
  "if"
  "elif"
  "else"
  "is"
  "isnot"
  "type"
  "distinct"
  "enum"
  "type"
  "object"
  "of"
  "using"
  "static"
  "out"
  "ref"
  "return"
  "yield"
  "continue"
  "defer"
  "let"
  "var"
  "const"
  "import"
  "except"
  "for"
  "in"
  "notin"
  ; Exceptions
  "try"
  "except"
  "finally"
  ; Logic
  "and"
  "xor"
  "not"
  ; Callables
  "proc"
  "func"
  "macro"
  "converter"
  "template"
  "iterator"
  "bind"
  "mixin"
  "discard"
  ; Modules
  "include"
  "import"
  "export"
  "from"
  ; Symbols
  "="
] @prepend_space @append_space

(pragma_list) @prepend_space @append_space

; Don't add space between `/` in imports
; Some tokens we only want space after them
[
  ":"
  ","
] @append_space @prepend_antispace

":" @append_space

; Indent after `:` and `=` (if multiline)
(":" @append_spaced_softline
  .
  (statement_list) @prepend_indent_start @append_indent_end @append_hardline)

(_
  (parameter_declaration_list)
  "=" @append_spaced_softline @append_indent_start
  .
  (documentation_comment)?
  .
  (statement_list) @append_indent_end @append_hardline)

; Make sure doc comments dont get merged into statement lists
(documentation_comment
  "##"
  .
  _) @append_hardline

; Make types be broken up
(type_declaration) @allow_blank_line_before

((type_declaration) @append_delimiter
  (#delimiter! "\n"))

[
  (comment)
  (documentation_comment)
] @leaf

; Make sure we are adding spaces for command calls, but not for function/methods
(call
  (_) @append_space
  (argument_list
    .
    "("? @do_nothing))

[
  (comment)
  (documentation_comment)
] @multi_line_indent_all

; Make sure every statement isn't jumbled into one line
(source_file
  _ @allow_blank_line_before @prepend_input_softline)

(statement_list
  _ @allow_blank_line_before @prepend_input_softline)

; Type declarations
; Have the list be indented
(object_declaration
  (field_declaration_list) @prepend_indent_start @append_indent_end)

; Line after every declaration
(field_declaration_list
  (field_declaration) @prepend_empty_softline)

(type_section
  .
  (type_declaration) @prepend_indent_start)

(type_declaration) @prepend_empty_softline

(type_section
  (type_declaration) @append_indent_end .)

; Enums
; Every enum declaration that doesn't have a "," following
; needs a new line
(enum_declaration
  (enum_field_declaration)
  .
  "," @append_space)

(enum_declaration
  (enum_field_declaration) @append_hardline
  .
  ","* @do_nothing)

(enum_declaration
  "enum" @append_indent_start @append_empty_softline) @append_indent_end

; Variable declaration blocks
(_
  [
    "let"
    "var"
    "const"
  ] @append_indent_start @append_hardline
  (variable_declaration) @append_hardline
  .
  (variable_declaration)+ @append_hardline)
