#!/bin/bash

scores=()

while true
do
    echo "==================="
    echo "1) 과목 성적 추가"
    echo "2) 입력된 모든 점수 보기"
    echo "3) 평균 점수 확인"
    echo "4) 평균 등급 (GPA) 변환"
    echo "5) 종료"
    echo "==================="
    read -p "선택: " menu

    case $menu in
        1)
            read -p "추가할 점수: " s
            scores+=($s)
            ;;
        2)
            for s in "${scores[@]}"
            do
                echo "$s"
            done
            ;;
        3)
            total=0
            count=0
            for s in "${scores[@]}"
            do
                total=$((total + s))
                count=$((count + 1))
            done
            if [ "$count" -eq 0 ]; then
                echo "입력된 점수가 없습니다"
            else
                avg=$((total / count))
                echo "평균 점수: $avg"
            fi
            ;;
        4)
            total=0
            count=0
            for s in "${scores[@]}"
            do
                total=$((total + s))
                count=$((count + 1))
            done
            if [ "$count" -eq 0 ]; then
                echo "입력된 점수가 없습니다"
            else
                avg=$((total / count))
                if [ "$avg" -ge 90 ]; then
                    echo "평균 등급: A"
                else
                    echo "평균 등급: B"
                fi
            fi
            ;;
        5)
            echo "프로그램을 종료합니다."
            break
            ;;
        *)
            echo "1~5 중에서 선택하세요"
            ;;
    esac
done
