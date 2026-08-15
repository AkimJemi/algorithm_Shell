#!/usr/bin/env bash
# ==========================================
# 02_word_frequency.sh
# 課題: 単語の出現頻度カウントとソート (LeetCode 192 相当)
#
# 要件:
# テキストファイル内の単語出現頻度をカウントし、
# 出現回数の多い順（降順）に出力する。
# ==========================================

DATA_FILE="words.txt"

# 1. テストデータの生成
cat << 'EOF' > "$DATA_FILE"
the day is sunny the the
the sunny is is
cloudy rainy sunny
rainy day
EOF

echo "=== テストデータ ($DATA_FILE) ==="
cat "$DATA_FILE"
echo ""

# ------------------------------------------
# 解法 1: tr + sort + uniq + awk パイプライン
# ------------------------------------------
echo "--- [解法 1] tr + sort + uniq + awk ---"
# 1) tr で空白や連続する空白を改行に変換
# 2) 空行を削除
# 3) sort して uniq -c で各単語のカウント
# 4) カウント順に降順ソート (sort -nr)
# 5) awk で 「単語 カウント」 のフォーマットに整形
tr -s ' ' '\n' < "$DATA_FILE" | grep -v '^$' | sort | uniq -c | sort -nr | awk '{print $2, $1}'
echo ""

# ------------------------------------------
# 解法 2: awk の連想配列を活用
# ------------------------------------------
echo "--- [解法 2] awk 連想配列 + sort ---"
# 行ごと・単語ごとに連想配列でカウントし、ENDブロックで出力後ソート
awk '{
    for (i = 1; i <= NF; i++) {
        count[$i]++
    }
}
END {
    for (w in count) {
        print w, count[w]
    }
}' "$DATA_FILE" | sort -k2 -nr
echo ""

# ------------------------------------------
# 解法 3: xargs を利用した単語分割
# ------------------------------------------
echo "--- [解法 3] xargs + sort + uniq ---"
xargs -n 1 < "$DATA_FILE" | sort | uniq -c | sort -nr | awk '{print $2, $1}'
echo ""

# クリーンアップ
rm -f "$DATA_FILE"
