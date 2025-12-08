# ~/.jskim.bashrc
# ============================================
# Personal bash config for Junsup
# ============================================

########## Personal env ##########

[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

########## Aliases ##########

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias sb="source ~/.bashrc"
alias nb="nano ~/.bashrc"

########## Functions ##########

# 경로 축약: 홈은 ~, 마지막 디렉토리만 full, 나머진 앞글자
short_path() {
  local pwd_path="$PWD"
  local home_path="$HOME"
  local path=""

  if [[ "$pwd_path" == "$home_path" ]]; then
    path="~"
  elif [[ "$pwd_path" == "$home_path/"* ]]; then
    path="~${pwd_path#$home_path}"
  else
    path="$pwd_path"
  fi

  local IFS="/"
  local parts=($path)
  local result=""

  for ((i=0; i<${#parts[@]}; i++)); do
    if [[ $i -eq $((${#parts[@]}-1)) ]]; then
      result+="${parts[i]}"       # 마지막 디렉토리 full
    elif [[ ${parts[i]} == "~" ]]; then
      result="~/"
    else
      result+="${parts[i]:0:1}/"  # 나머지는 앞글자만
    fi
  done

  echo "$result"
}

# git 브랜치가 있을 때만 " main*" 출력 (색 없음!)
git_segment() {
  local branch dirty
  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || return
  git diff --quiet --ignore-submodules HEAD 2>/dev/null || dirty="*"
  printf '⎇ %s%s' "$branch" "$dirty"
}

########## Prompt ##########

# 인터랙티브 쉘에서만 프롬프트 설정
if [[ $- == *i* ]]; then
  # user@host [경로] [git] ❯  (oh-my-zsh vibe)
  PS1="\[\e[32m\]\u\[\e[0m\]@\[\e[36m\]\h \[\e[33m\]\$(short_path)\[\e[0m\] \[\e[45m\]\[\e[97m\]\$(git_segment)\[\e[0m\] \[\e[34m\]❯\[\e[0m\] "
fi
