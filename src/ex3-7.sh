#!/bin/bash

read -p "폴더 이름: " name

if [ -d "$name" ]; then
    echo "이미 존재하는 폴더입니다"
else
    mkdir "$name"
    echo "폴더 생성: $name"
fi

cd "$name"

for i in 0 1 2 3 4
do
    touch "file$i.txt"
done

echo "생성된 파일 목록:"
ls

tar -cvf "$name.tar" file*.txt

mkdir -p "unpacked"
tar -xvf "$name.tar" -C "unpacked"

echo "압축 해제된 파일 목록:"
ls unpacked
