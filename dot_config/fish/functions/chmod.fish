function chmod --wraps chmod
    if command chmod --version >/dev/null 2>&1
        command chmod --changes --preserve-root $argv
    else
        command chmod -v $argv
    end
end
