function update --description 開発ツール類の更新を行う
    # Homebrew
    brew update
    brew upgrade --no-ask
    brew cleanup
    brew autoremove

    # mise
    mise self-update --yes
    mise up --yes
    mise prune --yes

    # Agents
    agy update
    claude update
    codex update

    # Agent Skills
    skills update --global
end
