function gbd --wraps='git branch --edit-description' --description 'alias gbd git branch --edit-description'
    git branch --edit-description $argv
end
