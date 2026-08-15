# my shell 1
cnt=1
while read -r line
do
    if [ $cnt -lt 10 ]
    then
        ((cnt++))
        continue
    fi
    echo -e "$line"
    break;
done < file.txt

# others shell 1
awk 'NR==10 {print}' file.txt

awk 'NR==10' file.txt

sed -n '10p' file.txt

tail -n +10 file.txt | head -n 1

# others shell 3
if [ "$(wc -l < file.txt)" -ge 10 ]; then
    head -n 10 file.txt | tail -n 1
fi
