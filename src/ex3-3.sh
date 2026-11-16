#!/bin/bash

scores=()

echo "과목 점수를 입력하세요 (0~100, 끝내려면 빈 줄 입력, 2개 이상 입력)"

while read -p "score = " s
do
    if [ -z "$s" ]; then
        break
    fi
    scores+=($s)
    if [ "$s" -ge 90 ]; then
        echo "  -> A"
    else
        echo "  -> B"
    fi
done

total=0
count=0
for s in "${scores[@]}"
do
    total=$((total + s))
    count=$((count + 1))
done

avg=$((total / count))
echo "평균 점수: $avg"

if [ "$avg" -ge 90 ]; then
    echo "평균 등급: A"
else
    echo "평균 등급: B"
fi
