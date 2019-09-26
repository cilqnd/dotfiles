function fish_user_key_bindings
    fish_vi_key_bindings

    for mode in insert default visual
        fish_default_key_bindings -M $mode
    end
    fish_vi_key_bindings --no-erase

    #bind -M insert -m default jj 'commandline -f repaint'
    bind -M insert -m default jj backward-char force-repaint
end
