if exists('g:did_plugin_clang_format') || &cp
  finish
endif
let g:did_plugin_clang_format = 1

command! -range=% -nargs=0 ClangFormat call ClangFormat#do_format()

aug PluginClangFormatAuto
  au!
  au BufWritePre *.h,*.c,*.hpp,*.cc,*.cpp call ClangFormat#do_format(1)
aug END
