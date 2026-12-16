import json, re

KEYS = {
    "Event ID": "event_id",
    "Severity": "severity",
    "Category-Module": "category_module",
    "Message": "message",
    "1st Line Message": "first_line_message",
    "Cause": "cause",
    "Action": "action",
}
# 以「欄位名 + tab 或空白」判斷是否為新欄位，其餘視為上一欄位的續行
pat = re.compile(r"^(Event ID|Severity|Category-Module|Message|1st Line Message|Cause|Action)\s+(.*)$")


RAW_FILE="event_id_raw.txt"

rows, cur, last = [], {}, None
with open(RAW_FILE, encoding="utf-8") as f:
    for line in f:
        line = line.rstrip("\r\n")
        m = pat.match(line)
        if m:
            key, val = KEYS[m.group(1)], m.group(2).strip()
            if key == "event_id" and cur:
                rows.append(cur); cur = {}
            cur[key] = val; last = key
        elif line.strip() and last:           # 多行 Action 的續行
            cur[last] += "\n" + line.strip()
if cur: rows.append(cur)

# 簡單清理
for r in rows:
    r["event_id"] = "0x" + re.sub(r"(?i)^0x", "", r["event_id"]).upper()
    for k in ("cause", "action"):
        r[k] = r.get(k, "").replace("spport", "support")

with open("event_id_raw.ndjson", "w", encoding="utf-8") as f:
    for r in rows:
        f.write(json.dumps(r, ensure_ascii=False) + "\n")

print(f"共解析 {len(rows)} 筆")  
