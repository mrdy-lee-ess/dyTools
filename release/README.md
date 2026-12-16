# EMS 드론 뷰 다운로드

[JF3-EMS-20261217.tar 내려받기](https://github.com/mrdy-lee-ess/dyTools/releases/download/untagged-d28f399bfb951be69bbe/JF3-EMS-20261217.tar) · 약 571 MiB · GitHub 미게시 릴리즈 접근 권한 필요

WSL에서 아래 명령을 실행하면 홈 폴더에 TAR를 받고 SHA-256을 확인한 뒤 풉니다. 기존 폴더는 그대로 둡니다.

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/mrdy-lee-ess/dyTools/main/release/ems.sh)
```

GitHub CLI로 다운로드할 수 없으면 스크립트가 Windows 브라우저를 열고 최대 10분간 기다립니다. 권한이 있는 GitHub 계정으로 로그인하고 Windows의 기본 다운로드 폴더에 저장하세요. 404가 뜨면 로그인 후 위 링크를 다시 여세요.

- 소스는 `~/JF3-EMS-20261217/ems`에 있습니다.
- Windows 디스크에 `ems-portable`을 복사하고 `ems.bat`를 실행하세요. [로컬 화면](http://127.0.0.1:3010/ess-twin)에서 **외피 온도 → 드론 뷰**를 선택하세요.
- 오프라인에서 바로 사용할 수 있습니다. 개인 지도 설정과 사용 기록은 포함하지 않았습니다.

SHA-256은 `263bf6f95f1f35d243cf70cc554ad466e4a80d8f97682015c40e03c47d4010a8`입니다.

TAR는 [미게시 초안](https://github.com/mrdy-lee-ess/dyTools/releases/tag/untagged-d28f399bfb951be69bbe)에 보관됩니다. 다운로드를 종료하려면 관리자가 해당 초안과 이 안내 폴더를 모두 삭제해야 합니다.
