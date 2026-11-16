#!/bin/bash

read -p "폴더 이름: " name

mkdir -p "$name"
cd "$name"

for i in 0 1 2 3 4
do
    touch "file$i.txt"
done

echo "생성된 파일 목록:"
ls

for i in 0 1 2 3 4
do
    mkdir -p "file$i"
    ln -s "../file$i.txt" "file$i/file$i.txt"
done

echo "폴더별 링크 확인:"
for i in 0 1 2 3 4
do
    ls -l "file$i"
done
