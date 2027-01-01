function cp --wraps cp
    if command cp --version >/dev/null 2>&1
        command cp -i -v --reflink=auto --sparse=always $argv
    else if test (uname -s) = Darwin
        command cp -i -v -c $argv
    else
        command cp -i -v $argv
    end
end
