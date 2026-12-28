(function_declaration
  body: (_) @function.inside) @function.around

(test_declaration
  (_)
  (block) @test.inside) @test.around

(variable_declaration
  (identifier)
  [
    (struct_declaration (_) @class.inside)
    (enum_declaration (_) @class.inside)
    (union_declaration (_) @class.inside)
  ]) @class.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[(comment) (doc_comment) (container_doc_comment)] @comment.inside

[(comment) (doc_comment) (container_doc_comment)]+ @comment.around
