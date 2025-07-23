if exists('b:did_autoload_clang_format')
  finish
endif

let b:did_autoload_clang_format = 1

function! ClangFormat#do_format(is_auto = 0)
  let l:formatdiff = a:is_auto
  py3f /usr/share/clang/clang-format.py
endf
