(function_declaration
  body: (_) @function.inside) @function.around

(test_declaration
  (block) @test.inside) @test.around

(variable_declaration
  (identifier)
  [
    (struct_declaration "{" . ((_) @class.inside ","?)* . "}")
    (enum_declaration "{" . ((_) @class.inside ","?)* . "}")
    (union_declaration "{" . ((_) @class.inside ","?)* . "}")
    (opaque_declaration "{" . ((_) @class.inside ","?)* . "}")
    (error_set_declaration "{" . ((_) @class.inside ","?)* . "}")
  ]) @class.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
