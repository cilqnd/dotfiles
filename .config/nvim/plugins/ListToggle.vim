if !IsPlugged('ListToggle')
  finish
endif

let g:lt_height = 10

let g:lt_quickfix_list_toggle_map = '<Leader>q'
let g:which_key_map.q = 'toggle quickfix-list'

let g:lt_location_list_toggle_map = '<Leader>Q'
let g:which_key_map.Q = 'toggle location-list'
