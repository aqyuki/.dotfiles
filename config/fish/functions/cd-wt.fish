function cd-wt --description "fzfを用いてgit worktreeを選択し移動する"
    set -l json (command git wt --json | string collect)
    or return 1

    set -l worktrees (printf '%s' $json | jq --raw-output '.[] | select((.current or .bare) | not) | [.branch, .path] | @tsv')
    if test (count $worktrees) -eq 0
        echo "cd-wt: 移動先のworktreeがありません" >&2
        return 1
    end

    set -l selected (printf '%s\n' $worktrees | fzf \
        --delimiter \t \
        --query "$argv" \
        --preview 'git -C {2} -c color.ui=always status --short --branch; echo; git -C {2} log --color=always --oneline -20')
    or return

    cd (string split --fields 2 \t -- $selected)
end
