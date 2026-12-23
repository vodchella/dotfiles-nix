function gbp
    set -l root ~/projects
    set -l branch $argv[1]
    set -l description ""
    set -l projects

    if test -z "$branch"
        set branch (git branch --show-current 2>/dev/null)
    end

    if test -z "$branch"
        echo "Укажите название ветки" >&2
        return 1
    end

    for gitdir in (find "$root" -name .git -prune -print0 | string split0)
        set -l repo (dirname "$gitdir")

        if git -C "$repo" show-ref --verify --quiet "refs/heads/$branch"
            set -a projects (string replace -- "$root/" "" "$repo")

            if test -z "$description"
                set description (git -C "$repo" config --get "branch.$branch.description" | string collect)
            end
        end
    end

    if test -n "$description"
        printf '%s\n\n' "$description"
    end

    if set -q projects[1]
        printf '%s\n' $projects
    end
end
