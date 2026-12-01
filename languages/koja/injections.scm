; Language injections.
;
; Inject Markdown into `@doc` annotations that use a multiline string.

(annotation
  name: (identifier) @_name
  value: (multiline_string) @injection.content
  (#eq? @_name "doc")
  (#set! injection.language "markdown"))
