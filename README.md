# metis-git-club-handover

METIS 關卡：**社團網站交接**（Git 主題關卡 #1）

- 負責人：Patty
- 觀念：Git 的提交紀錄和版本標籤，保存了專案每個時間點的樣子
- 練什麼：`git log`、`git show`（看提交的變更、看版本標籤）
- 大小：2 題、4 步、新指令 2 個，新手約 5 分鐘

## 映像

```
ghcr.io/<你的GitHub帳號>/metis-git-club-handover:v1.0.0
```

推 `v*` tag 時由 GitHub Actions 建置並推到 ghcr。**第一次建置後，到 GitHub 的 Packages 把套件設成 Public。**

## 在關卡編輯器怎麼填

| 欄位 | 填什麼 |
|---|---|
| 關卡代碼 | git-club-handover |
| 標題 | 社團網站交接 |
| 難度／預估時間 | 簡單／5m |
| 標籤 | git, 版本控制, 入門 |
| 主機名稱／類型 | club-pc.local／Linux 主機 |
| 映像 | ghcr.io/<你的GitHub帳號>/metis-git-club-handover:v1.0.0 |
| 登入使用者／shell | student／/bin/bash（sudo、攻擊機都不勾） |

**任務說明**
```
資訊社的學長 Rayson 畢業了，把社團網站交給新任網管。他在交接說明裡留下兩件事：舊的備援登入碼、第一版上線時的社團暗號，但都沒有直接寫出來，只說「去 Git 的歷史裡找」。

Git 是程式碼的「版本紀錄」，每次提交（commit）都會存一份快照，重要的版本還會貼上標籤（tag）。

請連線到社團電腦 club-pc.local，進入 /home/student/club-website，從 Git 的歷史找出這兩件事。

操作：走到電腦前開啟終端機，先輸入 cat notes.txt。打指令前請切換成英文輸入法；畫面停住按 q，指令卡住按 Ctrl+C。
答案格式：metis{...}
```

**題目 01：找回舊的備援登入碼（40 分）**
- 說明：`先看交接說明：cat ~/club-website/交接.md。學長說舊的備援登入碼要看「移除備援登入碼」那筆提交，改掉之前寫的是什麼。`
- 答案：`metis{dGhlX21pbnVzX2xpbmVfaXNfb2xk}`
- 提示 1（0.1）：`輸入 cd ~/club-website 進入專案，再輸入 git log --oneline，找到「移除備援登入碼」那一行最前面的編號。`
- 提示 2（0.3）：`輸入 git show 38b7663。- 開頭的那行是被刪掉的舊內容，答案在 BACKUP_CODE= 後面。`

**題目 02：找出社團暗號（60 分）**
- 說明：`學長說第一版上線那天，他在那個版本的「標籤說明」裡寫了社團暗號。`
- 答案：`metis{dGFnc19tYXJrX3JlbGVhc2Vz}`
- 提示 1（0.1）：`git log --oneline 裡，括號中 tag: 開頭的就是版本標籤。第一版是哪一個？`
- 提示 2（0.3）：`輸入 git show v1.0，最上面的標籤說明裡就有社團暗號。`

**參考解法**
```
cd ~/club-website
cat 交接.md
git log --oneline
git show 38b7663      # 第 1 題：- 那行是舊的備援登入碼
git show v1.0         # 第 2 題：標籤說明裡的社團暗號
cat ~/guide
```
干擾：`v2.0` 的標籤說明沒有暗號；「新增後台設定」那筆也看得到登入碼（也算對，但提示引導學生看移除那筆、學會看 - 行）。

**破關學習點**：Git 會記住每一次修改和重要版本，改掉的舊值還查得到，所以密碼不該寫進 Git。

## 地圖建議
- 兩個房間：「社辦」（起點）＋「機房」。
- 社辦：起點旁放操作說明；開啟入口電腦（連 club-pc.local）；便利貼寫「學長說交接資料都在 Git 裡」。
- 題目 01 綁社辦通往機房的門；題目 02 綁機房裡的作答電腦。

## 映像裡有什麼

| 路徑 | 用途 |
|---|---|
| `/home/student/banner.txt` | 開終端機時的歡迎畫面 |
| `/home/student/notes.txt` | 任務單、名詞解釋、常用指令 |
| `/home/student/guide` | 查完後的判讀說明，不含答案 |
| `/home/student/club-website/` | 社團網站的 Git 專案，由 `build/make-repo.sh` 建置時產生 |

- 沒有 CMD：Linux 主機目標會讓容器保持運作。
- 答案只在 Git 的歷史（提交與標籤）裡，工作資料夾裡的檔案沒有答案，`grep -r metis` 找不到。
- 作者與時間固定，每次建置的提交編號都相同。**改了 `build/make-repo.sh` 的內容，提交編號會變，提示裡的 `38b7663` 要跟著改。**

## 本機確認

```
docker build -t metis-git-club-handover:dev .
docker run --rm -it -u student -w /home/student metis-git-club-handover:dev bash
```
