#!/bin/bash

echo "x 값을 2개 이상 입력하세요 (한 줄씩, 끝내려면 빈 줄 입력)"

while read -p "x = " x
do
    if [ -z "$x" ]; then
        break
    fi
    y=$(echo "scale=4; 0.5 * $x * $x" | bc)
    echo "y = 0.5 * $x^2 = $y"
done
