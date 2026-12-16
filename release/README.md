# EMS 다운로드

[JF3-EMS-20261216.tar 내려받기](https://github.com/mrdy-lee-ess/dyTools/releases/download/untagged-8f54812bf7ff1f07ecf6/JF3-EMS-20261216.tar) · 570 MiB · GitHub 초안 접근 권한 필요

WSL에서 아래 명령을 실행하면 홈 폴더에 TAR를 받고 SHA-256을 확인한 뒤 풉니다.

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/mrdy-lee-ess/dyTools/main/release/ems.sh)
```

로그인된 GitHub CLI가 없으면 Windows 브라우저가 열립니다. 권한이 있는 계정으로 로그인한 채 Windows 기본 다운로드 폴더에 저장하세요. 스크립트가 최대 10분 동안 기다립니다. 404가 뜨면 로그인 후 위 링크를 다시 여세요.

- 소스는 `~/JF3-EMS-20261216/ems`에 있습니다.
- Windows에서는 `ems-portable` 폴더를 Windows 디스크로 복사한 뒤 `ems.bat`를 실행하세요.

TAR는 미게시 릴리즈에 보관됩니다. 전송 후 저장소 관리자가 [초안](https://github.com/mrdy-lee-ess/dyTools/releases/tag/untagged-8f54812bf7ff1f07ecf6)을 삭제하면 다운로드가 종료됩니다. 이 폴더만 삭제하면 첨부 파일은 남습니다.
