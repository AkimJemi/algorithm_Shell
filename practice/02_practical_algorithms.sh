#!/usr/bin/env bash
# ==========================================
# 02_practical_algorithms.sh
# 実践スクリプト・アルゴリズム解法テクニック
# ==========================================

# ------------------------------------------
# 例題1: 文字列の頻度カウント (Associative Array)
# Bash 4+ の連想配列を活用した語彙カウントアルゴリズム
# ------------------------------------------
echo "=== 1. 文字列・単語の出現頻度カウント (連想配列) ==="

text="apple banana apple orange banana apple grape"

declare -A word_counts

for word in $text; do
    ((word_counts["$word"]++))
done

for word in "${!word_counts[@]}"; do
    echo "  $word : ${word_counts[$word]} 回"
done
echo ""

# ------------------------------------------
# 例題2: 回文判定 (Palindrome Check)
# 高速な文字列操作 (スライス・反転)
# ------------------------------------------
echo "=== 2. 回文判定アルゴリズム ==="

is_palindrome() {
    local str="$1"
    local len=${#str}
    local reversed_str=""

    # 末尾から1文字ずつ取得して反転文字列を作成
    # Bashの標準機能ではマルチバイト文字（日本語等）の反転はサポートされていません。
    # 確実に日本語を扱う場合は Python などを呼び出す必要があります。
    for (( i=len-1; i>=0; i-- )); do
        reversed_str="${reversed_str}${str:$i:1}"
    done

    if [[ "$str" == "$reversed_str" ]]; then
        echo "  '$str' -> 回文です (Palindrome)"
    else
        echo "  '$str' -> 回文ではありません (Not Palindrome)"
    fi
}

is_palindrome "racecar"
is_palindrome "hello"
is_palindrome "たけやぶやけた"
echo ""

# ------------------------------------------
# 例題3: ファイルの一括リネーム・自動化
# 拡張子変更や連番付与などの実践自動化処理
# ------------------------------------------
echo "=== 3. 実践自動化: ログファイルの一括アーカイブ処理 (シミュレーション) ==="

# 一時的なダミーファイルの作成
mkdir -p ./tmp_logs
touch ./tmp_logs/app_20260801.log ./tmp_logs/app_20260802.log ./tmp_logs/system.txt

echo "  処理前ファイル一覧:"
ls ./tmp_logs

echo "  .log ファイルを .log.bak に一括リネーム中..."
for file in ./tmp_logs/*.log; do
    if [[ -f "$file" ]]; then
        mv "$file" "${file}.bak"
    fi
done

echo "  処理後ファイル一覧:"
ls ./tmp_logs

# 後片付け
rm -rf ./tmp_logs
echo "  クリーンアップ完了"
