#!/usr/bin/env bash
# ==========================================
# 04_shell_tools_summary.sh
# シェルにおけるテキスト処理コマンド集 (awk 以外の主要ツール)
# (grep, sed, cut, tr, sort, uniq, head/tail, paste)
# ==========================================

# ------------------------------------------
# テスト用ファイルの作成
# ------------------------------------------
LOG_FILE="sample_app.log"
CSV_FILE="sample_data.csv"
NAMES_FILE="names.txt"
SCORES_FILE="scores.txt"

cat << 'EOF' > "$LOG_FILE"
2026-08-10 10:00:00 [INFO] User-101 login success
2026-08-10 10:05:12 [WARN] User-102 failed password
2026-08-10 10:10:03 [ERROR] User-103 database timeout
2026-08-10 10:15:45 [WARN] User-102 failed password
2026-08-10 10:20:11 [INFO] User-104 logout success
2026-08-10 10:25:30 [WARN] User-105 failed password
2026-08-10 10:30:00 [ERROR] User-106 disk full
EOF

cat << 'EOF' > "$CSV_FILE"
id,name,role,status
101,Alice,Admin,Active
102,Bob,User,Inactive
103,Charlie,User,Active
EOF

cat << 'EOF' > "$NAMES_FILE"
Alice
Bob
Charlie
EOF

cat << 'EOF' > "$SCORES_FILE"
85
62
95
EOF

echo "=========================================="
echo " 1. grep: 正規表現検索・フィルタリング"
echo "=========================================="
echo "[1-1] WARN または ERROR の行のみ抽出 (-E オプション):"
grep -E "WARN|ERROR" "$LOG_FILE"
echo ""

echo "=========================================="
echo " 2. sed: 文字列の置換・抽出 (Stream Editor)"
echo "=========================================="
echo "[2-1] [WARN] を [WARNING] に全置換 (s/old/new/g):"
sed 's/\[WARN\]/\[WARNING\]/g' "$LOG_FILE" | head -n 4
echo ""

echo "[2-2] 3行目だけを表示 (sed -n '3p'):"
sed -n '3p' "$LOG_FILE"
echo ""

echo "=========================================="
echo " 3. cut: 単純区切りでの列抽出"
echo "=========================================="
echo "[3-1] カンマ区切りCSVの 2列目(name) と 4列目(status) を抽出:"
cut -d',' -f2,4 "$CSV_FILE"
echo ""

echo "=========================================="
echo " 4. tr: 文字変換・文字削除"
echo "=========================================="
echo "[4-1] アルファベット小文字を大文字に変換:"
echo "hello shell scripting" | tr 'a-z' 'A-Z'
echo ""

echo "[4-2] 空白を改行 '\\n' に置換して縦に並べる:"
echo "apple banana orange" | tr ' ' '\n'
echo ""

echo "=========================================="
echo " 5. sort & uniq: ソートと重複集計"
echo "=========================================="
echo "[5-1] ログレベル([INFO], [WARN], [ERROR]) の出現回数をカウント:"
# 3列目を抽出 -> ソート -> 出現数カウント -> カウントの大きい順に並べ替え
cut -d' ' -f3 "$LOG_FILE" | sort | uniq -c | sort -nr
echo ""

echo "=========================================="
echo " 6. head & tail: 行数制限・部分切り出し"
echo "=========================================="
echo "[6-1] ログの先頭 2 行を表示 (head -n 2):"
head -n 2 "$LOG_FILE"
echo ""

echo "[6-2] ログの末尾 2 行を表示 (tail -n 2):"
tail -n 2 "$LOG_FILE"
echo ""

echo "=========================================="
echo " 7. paste: 複数ファイルの横方向連結"
echo "=========================================="
echo "[7-1] 名前ファイル と 点数ファイル をタブ区切りで横結合:"
paste "$NAMES_FILE" "$SCORES_FILE"
echo ""

# クリーンアップ
rm -f "$LOG_FILE" "$CSV_FILE" "$NAMES_FILE" "$SCORES_FILE"
echo "処理が完了しました。"
