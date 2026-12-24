function gbt --description 'Find Git tasks and switch projects'
    set -l repo (command gbt --print0 $argv | string split0)
    or return $status

    if test (count $repo) -eq 1
        cd -- "$repo"
    end
end
