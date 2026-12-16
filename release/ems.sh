#!/usr/bin/env bash
# Download the EMS handoff to the WSL home directory. No elevated privileges.
set -euo pipefail
umask 077
name=JF3-EMS-20261217
file="$name.tar"
url='https://github.com/mrdy-lee-ess/dyTools/releases/download/untagged-d28f399bfb951be69bbe/JF3-EMS-20261217.tar'
sha='263bf6f95f1f35d243cf70cc554ad466e4a80d8f97682015c40e03c47d4010a8'
cd "$HOME"

valid() {
  [[ -f "$1" && ! -L "$1" ]] &&
    [[ $(wc -c < "$1") -eq 598865920 ]] &&
    [[ $(sha256sum < "$1") == "$sha "* ]]
}

from_windows() {
  command -v powershell.exe >/dev/null && command -v wslpath >/dev/null || return 1
  local win dir path start opened=0
  win=$(powershell.exe -NoProfile -NonInteractive -Command \
    '[Console]::OutputEncoding = [Text.Encoding]::UTF8; (New-Object -ComObject Shell.Application).NameSpace("shell:Downloads").Self.Path' | tr -d '\r') || return 1
  [[ -n "$win" ]] || return 1
  dir=$(wslpath -u "$win") || return 1
  [[ -d "$dir" ]] || return 1
  start=$SECONDS
  while (( SECONDS - start < 600 )); do
    for path in "$dir/$file" "$dir/$name ("*").tar"; do
      if valid "$path"; then
        cp -- "$path" "$part" || return 1
        return 0
      fi
    done
    if (( !opened )); then
      echo "Windows 브라우저에서 권한이 있는 GitHub 계정으로 로그인하고 다운로드 폴더에 저장하세요."
      echo "404가 나오면 로그인 후 이 주소를 다시 여세요. $url"
      powershell.exe -NoProfile -NonInteractive -Command "Start-Process '$url'" || return 1
      opened=1
    fi
    sleep 3
  done
  return 1
}

if [[ ! -e "$file" && ! -L "$file" ]]; then
  part=$(mktemp "./.$file.XXXXXXXX")
  trap 'rm -f -- "$part"' EXIT
  echo "EMS 파일을 확인하고 있습니다."
  if ! { command -v gh >/dev/null &&
         gh api -H 'Accept: application/octet-stream' repos/mrdy-lee-ess/dyTools/releases/assets/891135087 >"$part" 2>/dev/null &&
         valid "$part"; }; then
    if ! from_windows || ! valid "$part"; then
      echo "다운로드 실패. GitHub 접근 권한과 Windows 다운로드 폴더를 확인하세요." >&2
      exit 1
    fi
  fi
  ln "$part" "$file"
elif ! valid "$file"; then
  echo "기존 $HOME/$file 파일이 원본과 다릅니다. 다른 이름으로 옮긴 후 다시 실행하세요." >&2
  exit 1
fi

echo "검증 완료  $HOME/$file"
if [[ -e "$name" || -L "$name" ]]; then
  echo "기존 $HOME/$name 폴더는 그대로 두었습니다."
else
  tar -xkf "$file"
  echo "소스  $HOME/$name/ems"
  echo "실행본  $HOME/$name/ems-portable"
  echo "Windows 로컬 디스크에 ems-portable을 복사한 후 ems.bat를 실행하세요."
fi
