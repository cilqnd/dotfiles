let SessionLoad = 1
if &cp | set nocp | endif
let s:so_save = &so | let s:siso_save = &siso | set so=0 siso=0
let v:this_session=expand("<sfile>:p")
silent only
silent tabonly
cd ~/Dev/puulio
if expand('%') == '' && !&modified && line('$') <= 1 && getline(1) == ''
  let s:wipebuf = bufnr('%')
endif
set shortmess=aoO
argglobal
%argdel
set lines=58 columns=238
edit TODO.md
set splitbelow splitright
wincmd _ | wincmd |
vsplit
1wincmd h
wincmd w
wincmd t
set winminheight=0
set winheight=1
set winminwidth=0
set winwidth=1
exe 'vert 1resize ' . ((&columns * 118 + 119) / 238)
exe 'vert 2resize ' . ((&columns * 119 + 119) / 238)
argglobal
setlocal fdm=marker
setlocal fde=0
setlocal fmr={{{,}}}
setlocal fdi=#
setlocal fdl=0
setlocal fml=1
setlocal fdn=20
setlocal nofen
let s:l = 22 - ((21 * winheight(0) + 27) / 54)
if s:l < 1 | let s:l = 1 | endif
exe s:l
normal! zt
22
normal! 0
wincmd w
argglobal
if bufexists("MEMO.md") | buffer MEMO.md | else | edit MEMO.md | endif
setlocal fdm=marker
setlocal fde=0
setlocal fmr={{{,}}}
setlocal fdi=#
setlocal fdl=0
setlocal fml=1
setlocal fdn=20
setlocal nofen
let s:l = 1340 - ((45 * winheight(0) + 27) / 54)
if s:l < 1 | let s:l = 1 | endif
exe s:l
normal! zt
1340
normal! 0
wincmd w
2wincmd w
exe 'vert 1resize ' . ((&columns * 118 + 119) / 238)
exe 'vert 2resize ' . ((&columns * 119 + 119) / 238)
tabnext 1
badd +20 TODO.md
badd +1 MEMO.md
badd +1 packages/client/app.yaml
badd +1 packages/client/babel.config.js
badd +1 packages/client/environments/.env.example
badd +1 packages/client/next-env.d.ts
badd +1 packages/client/next.config.js
badd +1 packages/client/package.json
badd +1 packages/client/public/robots.txt
badd +111 packages/client/src/adapters/repository/post.ts
badd +11 packages/client/src/adapters/repository/session.ts
badd +4 packages/client/src/adapters/repository/types.ts
badd +28 packages/client/src/adapters/repository/user.ts
badd +8 packages/client/src/components/hocs/withAuth.tsx
badd +1 packages/client/src/components/hocs/withLayout.tsx
badd +1 packages/client/src/components/organisms/GlobalStyle.tsx
badd +1 packages/client/src/components/organisms/Layout.tsx
badd +9 packages/client/src/components/organisms/Login.tsx
badd +1 packages/client/src/components/organisms/Logout.tsx
badd +23 packages/client/src/components/organisms/Navigations.tsx
badd +1 .firebaserc
badd +13 packages/client/src/domains/helpers.ts
badd +11 ~/Dev/puulio/packages/client/src/configs.ts
badd +0 test.ts
if exists('s:wipebuf') && len(win_findbuf(s:wipebuf)) == 0
  silent exe 'bwipe ' . s:wipebuf
endif
unlet! s:wipebuf
set winheight=1 winwidth=20 shortmess=filnxtToOSI
set winminheight=1 winminwidth=1
let s:sx = expand("<sfile>:p:r")."x.vim"
if filereadable(s:sx)
  exe "source " . fnameescape(s:sx)
endif
let &so = s:so_save | let &siso = s:siso_save
nohlsearch
let g:this_session = v:this_session
let g:this_obsession = v:this_session
doautoall SessionLoadPost
unlet SessionLoad
" vim: set ft=vim :
