;; extends

; sql<T>`...`
((call_expression
  function: (non_null_expression
    (instantiation_expression
      (identifier) @_name
      type_arguments: (type_arguments)))
  arguments: (template_string) @injection.content)
 (#eq? @_name "sql")
 (#set! injection.language "sql")
 (#offset! @injection.content 0 1 0 -1)
 (#set! injection.include-children))
