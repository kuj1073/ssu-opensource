#!/bin/bash

run_cmd() {
    case $1 in
        1) whoami; id ;;
        2)
            if command -v nvidia-smi &> /dev/null; then
                nvidia-smi
            else
                top -bn1 | head -5
            fi
            ;;
        3) free -h ;;
        4) df -h ;;
    esac
}

while true
do
    echo "==================="
    echo "1) 사용자 정보"
    echo "2) GPU 또는 CPU 사용률 확인"
    echo "3) 메모리 사용량 확인"
    echo "4) 디스크 사용량 확인"
    echo "5) 종료"
    echo "==================="
    read -p "선택: " menu

    if [ "$menu" = "5" ]; then
        echo "프로그램을 종료합니다."
        break
    fi

    run_cmd "$menu"
done
