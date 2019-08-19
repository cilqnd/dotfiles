augroup VimStartup
  autocmd!
  autocmd VimEnter * if expand("%") == "" | e . | endif
augroup END

augroup FileTypeDetect
  autocmd!
  autocmd BufRead,BufNewFile *.py setfiletype python
  autocmd BufRead,BufNewFile *.go setfiletype go
  autocmd BufRead,BufNewFile *.rs setfiletype rust
  autocmd BufRead,BufNewFile *.js,*.jsx,*.ts,*.tsx,*.json setfiletype javascript
  autocmd BufRead,BufNewFile *.md setfiletype markdown
  autocmd BufRead,BufNewFile Makefile setfiletype make
  autocmd BufRead,BufNewFile *.yml,*.yaml setfiletype yaml
  " FIXME
  autocmd FileType netrw setlocal bufhidden=wipe
augroup END
