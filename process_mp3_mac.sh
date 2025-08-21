#!/bin/bash

# Đường dẫn tới ffmpeg (nếu đã cài trong PATH thì không cần đổi)
# FFMPEG="ffmpeg"
FFMPEG="$(dirname "$0")/ffmpeg"

# Thư mục chứa mp3 đầu vào
INPUT_DIR="input"
# Thư mục chứa mp3 đầu ra
OUTPUT_DIR="output"

# Tạo thư mục đầu ra nếu chưa tồn tại
if [ ! -d "$OUTPUT_DIR" ]; then
    mkdir "$OUTPUT_DIR"
fi

# Duyệt qua các file MP3 trong thư mục đầu vào
for file in "$INPUT_DIR"/*.mp3; do
    if [ -f "$file" ]; then
        echo "Đang xử lý: $(basename "$file")"

        # Tạo timestamp (yyyyMMdd_HHmmss)
        timestamp=$(date +%Y%m%d_%H%M%S)

        # Random tempo (0.98–1.05)
        tempo_rand=$((RANDOM % 8 + 98))
        tempo="1.$tempo_rand"
        if (( $(echo "$tempo < 0.98" | bc -l) )); then
            tempo="0.98"
        fi
        if (( $(echo "$tempo > 1.05" | bc -l) )); then
            tempo="1.05"
        fi

        # Random pitch (0.99–1.02)
        pitch_rand=$((RANDOM % 4 + 99))
        pitch="1.0$pitch_rand"
        if (( $(echo "$pitch < 0.99" | bc -l) )); then
            pitch="0.99"
        fi
        if (( $(echo "$pitch > 1.02" | bc -l) )); then
            pitch="1.02"
        fi

        # Random volume (0.95–1.05)
        vol_rand=$((RANDOM % 11 + 95))
        volume="1.$vol_rand"
        if (( $(echo "$volume < 0.95" | bc -l) )); then
            volume="0.95"
        fi
        if (( $(echo "$volume > 1.05" | bc -l) )); then
            volume="1.05"
        fi

        echo "Tempo=$tempo, Pitch=$pitch, Volume=$volume"

        # Xử lý file với ffmpeg
        "$FFMPEG" -y -i "$file" \
            -map_metadata -1 -vn \
            -filter_complex "[0:a]atempo=$tempo,asetrate=44100*$pitch,aresample=44100,volume=$volume[main];anoisesrc=d=3600:a=0.001[noise];[main][noise]amix=inputs=2:duration=first:dropout_transition=2[out]" \
            -map "[out]" -c:a libmp3lame -ar 44100 -ac 2 -b:a 192k \
            -write_xing 0 \
            "$OUTPUT_DIR/$(basename "${file%.*}")_${timestamp}_clean.mp3"
    fi
done

echo "==== Hoàn tất! ===="
exit 0