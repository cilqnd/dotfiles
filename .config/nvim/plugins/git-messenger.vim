UsePlugin 'git-messenger.vim'

highlight link gitmessengerHash Special

let g:git_messenger_always_into_popup = v:true
let g:git_messenger_date_format = "%Y %b %d %X"
let g:git_messenger_no_default_mappings = v:true

nmap <Leader>gm <Plug>(git-messenger)

let g:which_key_map.g = { 'name': '+git' }
