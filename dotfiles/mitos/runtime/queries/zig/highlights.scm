; Variables
(identifier) @variable

; Parameters
(parameter
  name: (identifier) @variable.parameter)

(payload
  (identifier) @variable.parameter)

; Type Parameter
(parameter
  name: (identifier) @type
  type: (builtin_type) @_parameter_type
  (#eq? @_parameter_type "type"))

; Types
(parameter
  type: (identifier) @type)

((identifier) @type
  (#match? @type "^[A-Z_][a-zA-Z0-9_]*"))

(variable_declaration
  (identifier) @type
  "="
  [
    (struct_declaration)
    (enum_declaration)
    (union_declaration)
    (opaque_declaration)
    (error_set_declaration)
  ])

[
  (builtin_type)
  "anyframe"
  "anytype"
] @type.builtin

; Constants
((identifier) @constant
  (#match? @constant "^[A-Z][A-Z_0-9]+$"))

[
  "null"
  "unreachable"
  "undefined"
] @constant.builtin

; Labels
(block_label
  (identifier) @label)

(break_label
  (identifier) @label)

; Fields
(field_identifier) @variable.other.member

(field_expression
  (field_identifier) @type
  (#match? @type "^[A-Z_][a-zA-Z0-9_]*"))

(field_expression
  (field_identifier) @constant
  (#match? @constant "^[A-Z][A-Z_0-9]+$"))

(dot_expression
  (field_identifier) @constant)

(enum_declaration
  (container_field
    name: (identifier) @constant))

; Functions
(builtin_identifier) @function.builtin

(suffix_expression
  head: (identifier) @function.call
  .
  arguments: (arguments))

(suffix_expression
  (field_expression
    (field_identifier) @function.method.call)
  .
  arguments: (arguments))

(function_declaration
  name: (identifier) @function.definition)

; Modules
(builtin_function
  (builtin_identifier) @keyword.control.import
  (#any-of? @keyword.control.import "@import" "@cImport"))

; Builtins
[
  "c"
  "..."
] @variable.builtin

((identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

(calling_convention
  (identifier) @variable.builtin)

; Keywords
[
  "asm"
  "test"
] @keyword

[
  "error"
  "const"
  "var"
  "struct"
  "union"
  "enum"
  "opaque"
] @keyword.storage.type

; todo: keyword.coroutine
[
  "suspend"
  "nosuspend"
  "resume"
] @keyword

"fn" @keyword.function

[
  "and"
  "or"
  "orelse"
] @keyword.operator

[
  "try"
  "unreachable"
  "return"
] @keyword.control.return

[
  "if"
  "else"
  "switch"
  "catch"
] @keyword.control.conditional

[
  "for"
  "while"
  "break"
  "continue"
] @keyword.control.repeat

"export" @keyword.control.import

[
  "defer"
  "errdefer"
] @keyword.control.exception

[
  "volatile"
  "allowzero"
  "noalias"
  "addrspace"
  "align"
  "callconv"
  "linksection"
  "pub"
  "inline"
  "noinline"
  "extern"
  "comptime"
  "packed"
  "threadlocal"
] @keyword.storage.modifier

; Operator
[
  "="
  "*="
  "*%="
  "*|="
  "/="
  "%="
  "+="
  "+%="
  "+|="
  "-="
  "-%="
  "-|="
  "<<="
  "<<|="
  ">>="
  "&="
  "^="
  "|="
  "!"
  "~"
  "-"
  "-%"
  "&"
  "=="
  "!="
  ">"
  ">="
  "<="
  "<"
  "^"
  "|"
  "<<"
  ">>"
  "<<|"
  "+"
  "++"
  "+%"
  "+|"
  "-|"
  "*"
  "/"
  "%"
  "**"
  "*%"
  "*|"
  "||"
  ".*"
  ".?"
  "?"
  ".."
] @operator

; Literals
(character) @constant.character

[
  (string)
  (multiline_string)
] @string

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(escape_sequence) @constant.character.escape

; Punctuation
[
  "["
  "]"
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

[
  ";"
  "."
  ","
  ":"
  "=>"
  "->"
] @punctuation.delimiter

(payload
  "|" @punctuation.bracket)

; Comments
(comment) @comment.line

[
  (container_doc_comment)
  (doc_comment)
] @comment.block.documentation

(function_declaration
  name: (identifier) @function.declaration
  !body)
