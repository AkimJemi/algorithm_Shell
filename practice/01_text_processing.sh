#!/usr/bin/env bash
# ==========================================
# 01_text_processing.sh
# シェルにおけるテキスト処理とパイプライン活用
# ==========================================

# テスト用データファイルの作成
DATA_FILE="sample_log.txt"
cat << 'EOF' > "$DATA_FILE"
2026-08-10 10:00:00 [INFO] User-101 login success from 192.168.1.10
2026-08-10 10:05:12 [WARN] User-102 failed password for user admin from 192.168.1.15
2026-08-10 10:10:03 [ERROR] User-103 database connection timeout
2026-08-10 10:15:45 [WARN] User-102 failed password for user admin from 192.168.1.15
2026-08-10 10:20:11 [INFO] User-104 logout success
2026-08-10 10:25:30 [WARN] User-105 failed password for user root from 192.168.1.20
2026-08-10 10:30:00 [ERROR] User-106 disk space full on /dev/sda1
EOF

echo "=== サンプルログファイル ($DATA_FILE) の内容 ==="
cat "$DATA_FILE"
echo ""

# ------------------------------------------
# 1. grep: 特定パターンの抽出
# ------------------------------------------
echo "--- [1. grep] ERROR または WARN の行のみ抽出 ---"
grep -E "ERROR|WARN" "$DATA_FILE"
echo ""

# ------------------------------------------
# 2. sed: 文字列置換・加工
# ------------------------------------------
echo "--- [2. sed] [WARN] を [WARNING] に置換 ---"
sed 's/\[WARN\]/\[WARNING\]/g' "$DATA_FILE" | head -n 4
echo ""

# ------------------------------------------
# 3. awk: フィールド指定での抽出と集計
# ------------------------------------------
echo "--- [3. awk] ログレベルごとの件数を集計 ---"
# 3列目 [INFO], [WARN], [ERROR] をキーにしてカウント
awk '{count[$3]++} END {for (level in count) print level, count[level]}' "$DATA_FILE"
echo ""

# ------------------------------------------
# 4. パイプライン連携 (cut, sort, uniq)
# ------------------------------------------
echo "--- [4. パイプライン] 警告(WARN)を出したIPアドレスの頻出ランキング ---"
grep "WARN" "$DATA_FILE" | awk '{print $NF}' | sort | uniq -c | sort -nr
echo ""

# クリーンアップ
rm -f "$DATA_FILE"
