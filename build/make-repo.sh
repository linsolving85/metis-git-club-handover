#!/bin/sh
# 建置時以 student 身分執行：建立「資訊社網站」的 Git 專案。
# 作者與時間固定，每次建置的提交編號都一樣，提示裡的編號才不會變。
# 答案只存在 Git 的歷史（提交與版本標籤）裡，工作資料夾的檔案都沒有答案，grep 搜不到。
set -e
cd /home/student
mkdir club-website
cd club-website
git init -q -b main

c() {  # c <作者> <日期時間> <訊息>
  mail="$(echo "$1" | tr 'A-Z' 'a-z')@infoclub.example"
  GIT_AUTHOR_NAME="$1" GIT_AUTHOR_EMAIL="$mail" GIT_COMMITTER_NAME="$1" GIT_COMMITTER_EMAIL="$mail" \
  GIT_AUTHOR_DATE="$2" GIT_COMMITTER_DATE="$2" git -c commit.gpgsign=false commit -q -m "$3"
}
t() {  # t <作者> <日期時間> <標籤> <說明>
  mail="$(echo "$1" | tr 'A-Z' 'a-z')@infoclub.example"
  GIT_COMMITTER_NAME="$1" GIT_COMMITTER_EMAIL="$mail" GIT_COMMITTER_DATE="$2" \
  git -c tag.gpgsign=false tag -a "$3" -m "$4"
}

# 1. 建立網站
cat > index.html <<'TXT'
<!doctype html>
<html lang="zh-Hant">
<head><meta charset="utf-8"><title>資訊社</title></head>
<body>
<h1>資訊社</h1>
<p>每週三晚上社課，歡迎來玩！</p>
</body>
</html>
TXT
cat > README.md <<'TXT'
# 資訊社網站
社團官網，介紹社課與活動。
TXT
git add . && c Rayson "2025-09-01T20:00:00+08:00" "建立社團網站"

# 2. 活動頁
cat > events.html <<'TXT'
<h2>活動</h2>
<ul>
<li>9/17 迎新：用 Linux 指令玩尋寶</li>
</ul>
TXT
git add . && c Martina "2025-09-10T21:30:00+08:00" "新增活動頁"

# 3. 後台設定（備援登入碼是第 1 題的答案）
cat > admin.conf <<'TXT'
# 網站後台設定
ADMIN_USER=infoclub
# 備援登入碼：管理員忘記密碼時使用
BACKUP_CODE=metis{dGhlX21pbnVzX2xpbmVfaXNfb2xk}
TXT
git add . && c Rayson "2025-09-15T22:10:00+08:00" "新增後台設定"

# 4. 第一版上線，打上版本標籤（標籤說明裡有第 2 題的答案）
cat >> events.html <<'TXT'
<p>更多活動陸續公布！</p>
TXT
git add . && c Martina "2025-09-16T23:00:00+08:00" "活動頁加上預告"
t Rayson "2025-09-17T09:00:00+08:00" v1.0 "第一版上線！迎新當天正式公開。
社團暗號：metis{dGFnc19tYXJrX3JlbGVhc2Vz}
（新任網管請記下來，社長會問）"

# 5. 一般更新
sed -i 's#<li>9/17 迎新：用 Linux 指令玩尋寶</li>#<li>9/17 迎新：用 Linux 指令玩尋寶</li>\n<li>11/05 校內黑客松</li>#' events.html
git add . && c Martina "2025-10-20T19:40:00+08:00" "新增黑客松活動"
sed -i 's#<p>每週三晚上社課，歡迎來玩！</p>#<p>每週三晚上社課，歡迎來玩！地點：資訊大樓 305。</p>#' index.html
git add . && c Howard "2025-11-02T20:15:00+08:00" "首頁加上社課地點"

# 6. 第二版改版（干擾：說明裡沒有答案）
cat > style.css <<'TXT'
body { font-family: sans-serif; max-width: 720px; margin: auto; }
h1 { color: #2b6cb0; }
TXT
sed -i 's#<title>資訊社</title>#<title>資訊社</title><link rel="stylesheet" href="style.css">#' index.html
git add . && c Howard "2026-02-20T21:00:00+08:00" "加入網站樣式"
t Rayson "2026-02-21T10:00:00+08:00" v2.0 "第二版：換上新樣式。"

# 7. 畢業前把備援登入碼移除（舊值留在這筆提交的 - 行）
sed -i 's#^BACKUP_CODE=.*#BACKUP_CODE=（已移除，請向社長索取新的）#' admin.conf
git add . && c Rayson "2026-06-18T22:30:00+08:00" "移除備援登入碼"
sed -i 's#地點：資訊大樓 305。#地點：資訊大樓 305，請帶筆電。#' index.html
git add . && c Martina "2026-06-19T20:00:00+08:00" "首頁提醒帶筆電"

# 8. 交接說明（線索，不含答案）
cat > 交接.md <<'TXT'
# 網站交接說明（Rayson 學長留）

我要畢業了，網站交給新任網管，有兩件事一定要知道：

1. 後台的「備援登入碼」我畢業前移除了，可是學校的舊系統還在用舊的那組。
   舊的那組要去看「移除備援登入碼」那筆提交，改掉之前寫的是什麼。

2. 第一版上線那天，我在那個版本的「標籤說明」裡寫了社團暗號，
   社長交接時會問，記得去查。

有問題可以問社長 Martina。
TXT
git add . && c Rayson "2026-06-20T21:00:00+08:00" "新增交接說明"
