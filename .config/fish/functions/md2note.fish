function md2note --wraps markitdown
    if not type -q markitdown
        echo 'markitdown not found in PATH' >&2
        return 1
    end
    markitdown $argv --charset utf-8
end
