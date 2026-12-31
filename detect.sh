LOG=/var/log/apache2/access.log
echo "== SQL Injection =="
grep -iE "(%27|')(%20|\+)(or|and)(%20|\+)+[^ &]{0,}(=|%3D)|union(%20|\+)+select" "$LOG"
echo "== Scanning (404 tano au zaidi) =="
awk '$9==404 {c[$1]++} END {for (ip in c) if (c[ip]>=5) print ip, c[ip]}' "$LOG"
