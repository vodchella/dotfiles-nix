function gbl --description 'List git branches with descriptions'
    set -l current (git branch --show-current)

    for branch in (git branch --format='%(refname:short)')
        set -l description (git config --get "branch.$branch.description" | string collect)

        if test "$branch" = "$current"
            printf '* '
            set_color green
            printf '%-30s' "$branch"
            set_color normal
        else
            printf '  %-30s' "$branch"
        end

        printf ' %s\n' "$description"
    end
end
