; Auto-indent rules.
;
; Each pattern pairs a container node (`@indent`) with its closing
; delimiter (`@end`) in the same match. Zed indents lines between the
; opener and `@end` by one level, then dedents the closing token back to
; the opener line. A bare `@end` without `@indent` does nothing, so the
; pattern must capture the delimiter inside the node.

; Constructs that end with `end` (def, fn, rescue, test, if, match, cond,
; for, while, loop, receive, struct, enum, builtin, protocol, impl, extend).
; The `block` node does not contain `end`. The parent construct does.
(_ "end" @end) @indent

; Parenthesized, bracketed, and braced constructs (parameters,
; argument_list, list, map, struct_construction, enum_construction).
(_ "(" ")" @end) @indent
(_ "[" "]" @end) @indent
(_ "{" "}" @end) @indent
(_ "<<" ">>" @end) @indent

; Angle-bracketed type argument and parameter lists. Match by node type
; so `<` and `>` comparison operators never trigger an indent.
(type_arguments ">" @end) @indent
(type_parameters ">" @end) @indent
