#!/bin/zsh
# 바탕화면 임산부_종합지침서.html 을 고친 뒤 이걸 실행하면 와이프 폰 주소에도 반영된다.
cd "$(dirname "$0")" || exit 1
cp "../임산부_종합지침서.html" index.html
B=$(date '+%Y-%m-%d %H:%M'); sed -i '' "s|<meta name=\"build\" content=\"[^\"]*\">|<meta name=\"build\" content=\"$B\">|" index.html
git add -A && git commit -qm "지침서 수정 $(date '+%Y-%m-%d %H:%M')" && \
GH_TOKEN=$(gh auth token --user holybullyshit-design) git -c credential.helper= -c "credential.helper=!f(){ echo username=x-access-token; echo password=\$(gh auth token --user holybullyshit-design); };f" push -q origin main && echo "올렸어. 1~2분 뒤 반영돼."
