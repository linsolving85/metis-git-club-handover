# METIS Linux 主機關卡：社團網站交接。平台會讓容器保持運作，所以不需要 CMD。
FROM debian:stable-slim

# UTF-8 讓中文正常顯示；LESS=-FRX 讓 git 輸出不滿一頁時直接印出，離開後也留在畫面上
ENV LANG=C.UTF-8 LC_ALL=C.UTF-8 LESSCHARSET=utf-8 LESS=-FRX

RUN apt-get update && apt-get install -y --no-install-recommends git less \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -s /bin/bash student \
    && echo 'cd ~/club-website' >> /home/student/.bashrc \
    && echo "bind 'set enable-bracketed-paste off'" >> /home/student/.bashrc \
    && echo 'export LANG=C.UTF-8 LC_ALL=C.UTF-8 LESSCHARSET=utf-8 LESS=-FRX' >> /home/student/.bashrc

# 任務說明、判讀說明（不會自動印出，需要時再 cat）
COPY --chown=student:student --chmod=0644 home/notes.txt home/guide /home/student/

# 以 student 身分建立社團網站的 Git 專案（答案只存在 Git 歷史裡）
COPY --chmod=0755 build/make-repo.sh /tmp/make-repo.sh
USER student
RUN /tmp/make-repo.sh
USER root
RUN rm /tmp/make-repo.sh