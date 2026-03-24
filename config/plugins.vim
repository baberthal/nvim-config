"=============================================================================="
" Plugin Settings
"=============================================================================="
"
" This file simply sources the files in the ./plugins/ directory. It is here to
" ease sourcing of files in my vimrc, so I only have to do
"
"   source ~/.vim/config/plugins.vim
"
" and not source every single file in the directory.
"
"=============================================================================="

" BufExplorer Settings {{{ "

" bufExplorer option
let g:bufExplorerShowRelativePath=1

" }}} BufExplorer Settings "

" coc.nvim settings {{{ "

" source $HOME/.vim/config/coc-config.vim

" }}} coc.nvim settings "

" Closetag Settings {{{ "

let g:closetag_filenames = '*.html,*.xhtml,*.phtml,*.xml,*.modinfo'
let g:closetag_xhtml_filenames = '*.xml,*.xhtml,*.modinfo'
let g:closetag_filetypes = 'html,xhtml,phtml,xml'
let g:closetag_xhtml_filetypes = 'xhtml,xml'

" let g:closetag_

" }}} Closetag Settings "

" CtrlP Settings {{{ "

if executable('rg')
  let g:ctrlp_user_command = 'rg %s --files --color=never --glob ""' " Use RipGrep
endif
let g:ctrlp_use_caching = 0 " RipGrep is so fast, caching slows it down
" let g:ctrlp_match_func = {'match': 'cpsm#CtrlPMatch'} " Better matches with CPSM
let g:ctrlp_funky_syntax_highlight = 1 " Simple highlights w/o ctags

" }}} CtrlP Settings "

" Dash Integration {{{ "

" This disables dash from autofocusing when searching (saves lots of <Cmd>-Tab)
let g:dash_activate = 0

" }}} Dash Integration "

" Gutentags Settings {{{ "

" Set up project info for gutentags
let g:gutentags_project_info = []
call add(g:gutentags_project_info, { 'type': 'typescript', 'file': 'tsconfig.json' })
call add(g:gutentags_project_info, { 'type': 'graphql', 'glob': '*.graphql'})

" Tell gutentags how to list files
let g:gutentags_file_list_command = {
      \   'markers': {
      \     '.git': 'git ls-files',
      \   },
      \ }


" }}} Gutentags Settings "

" NERDTree Settings {{{ "
let g:NERDTreeCaseSensitiveSort = 1
let g:NERDTreeRespectWildIgnore = 0
" }}} NERDTree Settings "

" Taboo Settings {{{ "

let g:taboo_tabline = 0
let g:taboo_modified_tab_flag = "+"
let g:taboo_renamed_tab_format = "%lm"

" }}} Taboo Settings "

" Tagbar Settings {{{ "

if 0 " executable('ripper-tags')
  let g:tagbar_type_ruby = {
        \   'kinds': [
        \     'm:modules',
        \     'c:classes',
        \     'C:constants',
        \     'F:singleton methods',
        \     'f:methods',
        \     'a:aliases'
        \   ],
        \   'kind2scope': {
        \     'c': 'class',
        \     'm': 'class'
        \   },
        \   'scope2kind': { 'class' : 'c' },
        \   'ctagsbin': 'ripper-tags',
        \   'ctagsargs': ['-f', '-']
        \ }
else
  let g:tagbar_type_ruby = {
        \   'kinds': [
        \     'm:modules',
        \     'c:classes',
        \     'd:describes',
        \     'C:contexts',
        \     'f:methods',
        \     'F:singleton methods'
        \   ]
        \ }
endif

let g:tagbar_type_typescript = {
    \ 'ctagstype': 'typescript',
    \ 'kinds': [
      \ 'c:class',
      \ 'n:namespace',
      \ 'f:function',
      \ 'G:generator',
      \ 'v:variable',
      \ 'm:method',
      \ 'p:property',
      \ 'i:interface',
      \ 'g:enum',
      \ 't:type',
      \ 'a:alias',
    \ ],
    \'sro': '.',
      \ 'kind2scope' : {
      \ 'c' : 'class',
      \ 'n' : 'namespace',
      \ 'i' : 'interface',
      \ 'f' : 'function',
      \ 'G' : 'generator',
      \ 'm' : 'method',
      \ 'p' : 'property',
      \},
\ }
" let g:tagbar_type_typescript = {
"   \ 'ctagstype': 'typescript',
"   \ 'kinds': [
"     \ 'c:classes',
"     \ 'n:modules',
"     \ 'f:functions',
"     \ 'v:variables',
"     \ 'v:varlambdas',
"     \ 'm:members',
"     \ 'i:interfaces',
"     \ 'e:enums',
"   \ ]
" \ }

" let g:tagbar_type_typescript = {
"       \  'ctagstype': 'typescript',
"       \  'kinds': [
"       \    'c:classes',
"       \    'a:abstract classes',
"       \    't:types',
"       \    'n:modules',
"       \    'f:functions',
"       \    'v:variables',
"       \    'l:varlambdas',
"       \    'm:members',
"       \    'i:interfaces',
"       \    'e:enums'
"       \  ],
"       \  'sro': '.',
"       \  'kind2scope': {
"       \    'c': 'classes',
"       \    'a': 'abstract classes',
"       \    't': 'types',
"       \    'f': 'functions',
"       \    'v': 'variables',
"       \    'l': 'varlambdas',
"       \    'm': 'members',
"       \    'i': 'interfaces',
"       \    'e': 'enums'
"       \  },
"       \  'scope2kind': {
"       \    'classes': 'c',
"       \    'abstract classes': 'a',
"       \    'types': 't',
"       \    'functions': 'f',
"       \    'variables': 'v',
"       \    'varlambdas': 'l',
"       \    'members': 'm',
"       \    'interfaces': 'i',
"       \    'enums': 'e'
"       \  }
"       \ }

" }}} Tagbar Settings "

" Ultisnips Settings {{{ "

" :UltiSnipsEdit opens a horizontal split
let g:UltiSnipsEditSplit = "context"

" Automatically parse any snipmate snippets found
let g:UltiSnipsEnableSnipMate = 0

" Expand snippets with <tab>
" let g:UltiSnipsExpandTrigger = "<tab>"

" Jump to next placeholder with <tab>
let g:UltiSnipsJumpForwardTrigger = "<tab>"

" Jump to previous placeholder with <s-tab>
let g:UltiSnipsJumpBackwardTrigger = "<s-tab>"

" List snippets with <C-l> (insert mode only)
" let g:UltiSnipsListSnippets = "<C-l>"

" Load custom snippets from ../UltiSnips
let g:UltiSnipsSnippetsDir = stdpath("config") . "/UltiSnips"

" Use jedi-style docstrings for python
let g:ultisnips_python_style = 'jedi'

" Default settings for javascript

" }}} Ultisnips Settings "
