set-option -g @sysstat_cpu_view_tmpl '#[fg=magenta]C:#[default] #[fg=#{cpu.color}]#{cpu.pused}#[default]'
set-option -g @sysstat_mem_view_tmpl '#[fg=magenta]M:#[default] #[fg=#{mem.color}]#{mem.pused}#[default]'
set-option -g @sysstat_swap_view_tmpl '#[fg=magenta]S:#[default] #[fg=#{swap.color}]#{swap.pused}#[default]'

# vim: set filetype=tmux :
