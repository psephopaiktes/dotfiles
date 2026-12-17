# /etc/zprofileのpath_helper後にユーザー管理のコマンドを優先する
typeset -U path PATH
path=(
  "$HOME/.local/share/mise/shims"
  "$HOME/.local/bin"
  /opt/homebrew/opt/curl/bin
  /opt/homebrew/bin
  /opt/homebrew/sbin
  $path
)
