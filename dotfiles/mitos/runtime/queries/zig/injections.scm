((comment) @injection.content
  (#not-match? @injection.content "^//(!|/([^/]|$))")
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^//(!|/([^/]|$))")
  (#set! injection.language "markdown")
  (#set! injection.combined))
