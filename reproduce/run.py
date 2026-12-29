"""공개용 SQLite 검증 예제. 메모리에서만 실행한다."""
from pathlib import Path
import sqlite3

db = sqlite3.connect(":memory:")
db.executescript("""
CREATE TABLE revenue_raw(quarter INT, area TEXT, industry INT, amount INT);
CREATE TABLE stores_raw(quarter INT, area TEXT, industry INT, n INT);
INSERT INTO revenue_raw VALUES (1,'A',1,60),(1,'A',1,40),(1,'B',1,90),(1,'C',1,5);
INSERT INTO stores_raw VALUES (1,'A',1,2),(1,'A',1,2),(1,'B',1,3),(1,'C',1,0);
""")
query = Path(__file__).with_name("metric.sql").read_text(encoding="utf-8")
rows = db.execute(query).fetchall()
assert rows == [("A",50),("B",30)]
print("중복 점포 행에 의한 매출 증식 방지 및 0개 점포 제외 확인")
title = "합성 상권 · 점포당 매출 (임의 단위)"
# 이 실행에서 계산한 두 값만 같은 축에 표시한다.
from pathlib import Path

out = Path(__file__).parent
svg = ['<svg xmlns="http://www.w3.org/2000/svg" width="760" height="190" viewBox="0 0 760 190">',
       '<rect width="760" height="190" fill="#F1F6FB"/>',
       f'<g font-family="sans-serif" font-size="18" fill="#163454"><text x="24" y="36">{title}</text>']
for i, (label, value) in enumerate(rows):
    y = 62 + 56 * i
    width = 370 * value / max(v for _, v in rows)
    print(f"{label}: {value:,.2f}")
    svg.append(f'<text x="24" y="{y+22}">{label}</text>'
               f'<rect x="194" y="{y}" width="{width:.2f}" height="30" rx="4" fill="{["#567092", "#007A71"][i]}"/>'
               f'<text x="{210+width:.2f}" y="{y+22}">{value:,.2f}</text>')
(out / "comparison.svg").write_text("\n".join(svg + ["</g></svg>"]), encoding="utf-8")
