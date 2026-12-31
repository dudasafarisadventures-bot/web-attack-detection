# 3113Tech Web Attack Detection Lab

## Incident Report (simulated attack in my own lab)
- Date/time: 31 Dec 2026, 14:31:45-14:31:46 (UTC+3)
- Source IP: ::1 (localhost)
- Target: Apache 2.4.72 on Kali Linux
- Severity: Low (lab test)

## Findings
1. SQL injection attempt: /?id=1' OR '1'='1 (HTTP 200, same size as normal page, no sign of data exposure)
2. Directory scanning: 5 requests returned 404 (/admin, /login, /backup, /.env, /phpmyadmin)

## Detection
detect.sh searches the Apache access log. Output: matokeo.txt

## Recommendations
- Hide the server version (ServerTokens Prod)
- Validate input and use parameterized queries
- Block repeated 404s with fail2ban

## Limitations
- The script does not check time windows
- It detects only a few SQL injection patterns
- Tested false positives: v1 flagged a normal search (boys and girls with an apostrophe). v2 requires an equals sign after or, and. Trade-off: attacks without an equals sign are missed.
