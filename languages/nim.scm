; Infix expressions
; A + B
(infix_expression . _ . _ @prepend_space @append_space . _)
; A + B:
;   C
(infix_expression ":" . (statement_list) @prepend_indent_start)

[
  ; Keywords
  "if"
  "when"
  "elif"
  "return"
  "let"
  "var"
  "const"
  ; Callables
  "proc"
  "func"
  "macro"
  "converter"
  "template"
  ; Symbols
  "="
] @prepend_space @append_space
; Some keywords we only want spacing before it
[
  "else"
] @prepend_space

; Random rules
(":" @append_space)
("," @append_space)

; Have proc declarations have indention
(proc_declaration (statement_list) @prepend_indent_start @prepend_empty_softline @append_indent_end .)

; Declaration list e.g. a, b: string
(parameter_declaration_list ((parameter_declaration) . "," @append_space)+)
(symbol_declaration_list ((symbol_declaration) . "," @append_space)+)

; if/when
(if (statement_list) @prepend_indent_start @prepend_empty_softline @append_indent_end .)
(if (else_branch) @prepend_empty_softline)
; We can't tell the difference between
; echo ""
; echo("")
[(call) (comment)] @leaf

; For loop
(for "for" @append_space _ @append_space "in" @append_space ":" @append_spaced_softline @append_indent_start _ @append_indent_end)

; Variable declarations
; Remove strange indention when this gets merged
; https://github.com/tweag/topiary/issues/170
(variable_declaration _ @prepend_indent_start @append_indent_end .)

; Make sure every statement isn't jumbled into one line
(source_file _ @allow_blank_line_before @append_empty_softline)
(statement_list _ @allow_blank_line_before @append_empty_softline)

; Type declarations
; Have the list be indented
(object_declaration (field_declaration_list) @prepend_indent_start @append_indent_end)
; Line after every declaration
(field_declaration_list (field_declaration) @prepend_empty_softline)
(type_section . (type_declaration) @prepend_indent_start)

(type_declaration) @prepend_empty_softline
(type_section (type_declaration) @append_indent_end .)

; Enums
; Every enum declaration that doesn't have a "," following
; needs a new line
(enum_declaration (enum_field_declaration) . "," @append_space)
(enum_declaration (enum_field_declaration) @append_hardline . ","* @do_nothing)

(enum_declaration "enum" @append_indent_start @append_empty_softline) @append_indent_end
