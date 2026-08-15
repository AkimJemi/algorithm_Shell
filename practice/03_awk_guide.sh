#!/usr/bin/env bash
# ==========================================
# 03_awk_guide.sh
# awk コマンドの基礎から実践・ワンライナー集
# (Java Stream API との対比理解)
# ==========================================

# ------------------------------------------
# テストデータの作成
# ------------------------------------------
SAMPLE_LOG="sample_awk_log.txt"
CSV_FILE="sample_scores.csv"

cat << 'EOF' > "$SAMPLE_LOG"
2026-08-10 10:00:00 [INFO] User-101 login success from 192.168.1.10
2026-08-10 10:05:12 [WARN] User-102 failed password from 192.168.1.15
2026-08-10 10:10:03 [ERROR] User-103 database connection timeout
2026-08-10 10:15:45 [WARN] User-102 failed password from 192.168.1.15
2026-08-10 10:20:11 [INFO] User-104 logout success
2026-08-10 10:25:30 [WARN] User-105 failed password from 192.168.1.20
2026-08-10 10:30:00 [ERROR] User-106 disk space full
2026-08-10 10:35:00 [INFO] User-101 login success from 192.168.1.10
2026-08-10 10:40:00 [WARN] User-102 failed password from 192.168.1.15
2026-08-10 10:45:00 [INFO] User-107 login success from 192.168.1.30
EOF

cat << 'EOF' > "$CSV_FILE"
Name,Math,English,Science
Alice,85,90,78
Bob,62,75,80
Charlie,95,88,92
David,70,65,72
EOF

echo "=========================================="
echo " 1. 基本変数の活用 (\$0, \$1, \$NF, NR, NF)"
echo "=========================================="
echo "[1-1] 各行の 1列目 (日付), 3列目 (ログレベル), 最後の列 (末尾単語) を抽出:"
awk '{print "行:" NR, "日付:" $1, "レベル:" $3, "末尾:" $NF}' "$SAMPLE_LOG" | head -n 4
echo ""

echo "[1-2] 行番号指定抽出 (例: 5行目のみ抽出 - LeetCode 195. Tenth Line 応用):"
awk 'NR == 5' "$SAMPLE_LOG"
echo ""

echo "=========================================="
echo " 2. 条件フィルタ (Java Stream .filter 相当)"
echo "=========================================="
echo "[2-1] 3列目が [ERROR] の行のみ抽出:"
awk '$3 == "[ERROR]" {print $0}' "$SAMPLE_LOG"
echo ""

echo "=========================================="
echo " 3. 区切り文字の変更 -F (CSVデータの処理)"
echo "=========================================="
echo "[3-1] カンマ区切りCSVの 名前(\$1) と 数学の点数(\$2) を抽出:"
awk -F',' 'NR > 1 {print $1 "の数学の点数:", $2}' "$CSV_FILE"
echo ""

echo "=========================================="
echo " 4. BEGIN / END ブロックによる集計 (Java Stream .reduce / .collect 相当)"
echo "=========================================="
echo "[4-1] 数学の平均点を計算 (BEGINで初期化, ENDで平均出力):"
awk -F',' '
BEGIN { total = 0; count = 0 }
NR > 1 { total += $2; count++ }
END { print "生徒数:", count, "人 | 数学の平均点:", total / count }
' "$CSV_FILE"
echo ""

echo "=========================================="
echo " 5. 連想配列によるグループ集計 (Java Stream Collectors.groupingBy 相当)"
echo "=========================================="
echo "[5-1] ログレベル([INFO], [WARN], [ERROR])ごとの出現件数を集計:"
awk '{count[$3]++} END {for (level in count) print level, "->", count[level], "件"}' "$SAMPLE_LOG"
echo ""

echo "=========================================="
echo " 6. 強力なワンライナー集 (実践テクニック)"
echo "=========================================="
echo "[6-1] 単語の出現頻度カウント (Word Frequency):"
echo "apple banana apple orange banana apple" | awk '{for(i=1;i<=NF;i++) a[$i]++} END {for(w in a) print w, a[w]}' | sort -k2,2nr
echo ""

echo "[6-2] 順序を保持したまま重複行を除去 (!seen[\$0]++):"
awk '!seen[$3]++ {print "最初に現れたログレベル:", $3}' "$SAMPLE_LOG"
echo ""

# クリーンアップ
rm -f "$SAMPLE_LOG" "$CSV_FILE"
echo "処理が完了しました。"
