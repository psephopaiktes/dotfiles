export LANG=ja_JP.UTF-8

export EDITOR='code --wait'
export VISUAL='code --wait'

# PATH
export PATH="/opt/homebrew/opt/curl/bin:/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
export PATH="$PATH:$HOME/bin"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/share/mise/shims:$PATH"
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
export PATH="$PATH:$HOME/Library/Android/sdk/platform-tools"

# Formulaが必要とするHomebrew管理のPython/Nodeは依存関係として許可する
export UV_PYTHON_PREFERENCE="${UV_PYTHON_PREFERENCE:-only-system}"
export UV_PYTHON_SEARCH_PATH="${UV_PYTHON_SEARCH_PATH:-$HOME/.local/share/mise/shims}"

# Claude (env only)
# export ANTHROPIC_BASE_URL="${ANTHROPIC_BASE_URL:-https://litellm.unext.dev}"
export CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS="${CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS:-1}"
export DISABLE_AUTOUPDATER="${DISABLE_AUTOUPDATER:-1}"
