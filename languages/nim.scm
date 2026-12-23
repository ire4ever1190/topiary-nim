; Literal contents must never be reformatted.
[
  (char_literal)
  (interpreted_string_literal)
  (long_string_literal)
  (raw_string_literal)
  (generalized_string)
] @leaf

; Infix expressions
; A + B
(infix_expression
  .
  _
  .
  (operator) @prepend_space @append_space
  .
  _)

; Module paths use `/` as a separator, not as an arithmetic operator.
(import_statement
  (expression_list
    (infix_expression
      (operator) @prepend_antispace @append_antispace)))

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
  "return"
  "raise"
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

(ref_type
  "ref" @append_space)

(pragma_list) @prepend_space @append_space

; Don't add space between `/` in imports
; Some tokens we only want space after them
[
  ":"
  ","
] @append_space @prepend_antispace

":" @append_space

; NimScript options such as `--define:ssl` do not have a space after `:`.
(prefix_expression
  (operator) @leaf
  ":" @append_antispace
  .
  (statement_list) @prepend_antispace
  (#eq? @leaf "--"))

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

;
; Calls
;
; Make sure we are adding spaces for command calls, but not for function/methods
(call
  (_) @append_space
  (argument_list
    .
    "("? @do_nothing))

; Leading comments prevent the generic `:` rule above from matching.
; Only indent those here; direct statement lists are already handled above.
(call
  (argument_list
    ":" @append_input_softline @append_indent_start
    .
    [
      (comment)
      (documentation_comment)
    ] @append_hardline @allow_blank_line_before
    .
    _+ @append_hardline @allow_blank_line_before) @append_indent_end)

; do blocks are passed as arguments
(do_block) @prepend_space

(do_block
  "do" @append_space
  (parameter_declaration_list))

(do_block
  "->" @prepend_space @append_space)

; Keep delimited expressions multiline when their input was multiline.
; Scopes are necessary because an argument_list can also contain a do body.
(argument_list
  "(" @append_begin_scope @append_empty_scoped_softline @append_indent_start
  ")" @prepend_end_scope @prepend_empty_scoped_softline @prepend_indent_end
  (#scope_id! "nim_arguments"))

(argument_list
  "," @append_empty_scoped_softline
  (#scope_id! "nim_arguments"))

(array_construction
  "[" @append_begin_scope @append_empty_scoped_softline @append_indent_start
  "]" @prepend_end_scope @prepend_empty_scoped_softline @prepend_indent_end
  (#scope_id! "nim_arrays"))

(array_construction
  "," @append_empty_scoped_softline
  (#scope_id! "nim_arrays"))

(curly_construction
  "{" @append_begin_scope @append_empty_scoped_softline @append_indent_start
  "}" @prepend_end_scope @prepend_empty_scoped_softline @prepend_indent_end
  (#scope_id! "nim_curly"))

(curly_construction
  "," @append_empty_scoped_softline
  (#scope_id! "nim_curly"))

;
; Comments
;
[
  (comment)
  (documentation_comment)
] @multi_line_indent_all

; Make sure comments dont get merged into statement lists
([
  (comment)
  (documentation_comment)
]
  _
  .
  _) @append_hardline

[
  (comment)
  (documentation_comment)
] @leaf

; Some declarations have documentation comments as following siblings rather
; than children. Give each comment line its own balanced indentation block.
(source_file
  (_)*
  [
    (template_declaration)
    (let_section)
    (var_section)
    (const_section)
  ]
  .
  (documentation_comment)+ @prepend_indent_start @append_indent_end)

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

;
; Type section
(type_section
  .
  "type" @append_indent_start @append_hardline
  .
  (type_declaration) @append_hardline
  (type_declaration)+ @allow_blank_line_before @append_hardline) @append_indent_end

; Make types be broken up
(type_declaration) @allow_blank_line_before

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

; Variable declaration blocks. The measuring scope only covers the gap between
; the keyword and first declaration, so a multiline value in a single
; declaration does not incorrectly count as a declaration block.
(
  (_
    .
    [
      "let"
      "var"
      "const"
    ] @prepend_begin_scope @append_begin_measuring_scope
    .
    (variable_declaration) @prepend_end_measuring_scope
  ) @append_end_scope
  (#scope_id! "nim_variable_section")
)

(_
  .
  [
    "let"
    "var"
    "const"
  ] @append_input_softline
  .
  (variable_declaration))

(
  (_
    .
    [
      "let"
      "var"
      "const"
    ] @append_indent_start
    .
    (variable_declaration)
  ) @append_indent_end
  (#multi_line_scope_only! "nim_variable_section")
)

(_
  (variable_declaration) @append_hardline
  .
  (variable_declaration))

(exported_symbol
  "*" @prepend_antispace)
