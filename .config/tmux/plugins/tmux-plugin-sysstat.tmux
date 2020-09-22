set-option -g @sysstat_cpu_view_tmpl '#[fg=magenta,bg=#3B4252] C#[fg=default]:#[fg=#{cpu.color}]#{cpu.pused} '
set-option -g @sysstat_mem_view_tmpl '#[fg=magenta,bg=#3B4252] M#[fg=default]:#[fg=#{mem.color}]#{mem.pused} '
set-option -g @sysstat_swap_view_tmpl '#[fg=magenta,bg=#3B4252] S#[fg=default]:#[fg=#{swap.color}]#{swap.pused} '

# vim: set filetype=tmux :
