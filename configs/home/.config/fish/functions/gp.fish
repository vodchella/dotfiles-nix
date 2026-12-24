function gp --description 'Find and switch projects'
    set -l project (command gp --print0 $argv | string split0)
    or return $status

    if test (count $project) -eq 1
        cd -- "$project"
    end
end
