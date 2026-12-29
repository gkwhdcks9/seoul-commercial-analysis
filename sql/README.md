# BigQuery SQL 발췌

노트북의 세 뷰 정의에서 프로젝트와 데이터세트 식별자를 바꿨다. 각 파일은 서로 다른 입력 뷰를 참조한다. 순서대로 실행해도 전체 파이프라인이 완성되지는 않는다.

- [점포당 매출](v_sales_per_store.sql) — v_sales_all과 v_stores_all에 분기·상권·업종 코드가 필요하다. 매출 쪽은 상권명·업종명과 current_month_sales_amount, 점포 쪽은 store_count가 필요하다.
- [업종별 분포](dash_store_statistics.sql) — 별도 입력 dash_store_efficiency의 service_industry_code, service_industry_name, sales_per_store를 사용한다.

실행한다면 YOUR_PROJECT.YOUR_DATASET을 본인의 테스트 데이터세트로 변경한다. CREATE OR REPLACE VIEW는 같은 이름의 기존 뷰를 교체하므로 먼저 대상 이름을 확인한다. 입력 뷰와 원자료는 제공하지 않는다.

<!--new-->
- [분기별 상권 집계](dash_area_quarter.sql) — 셀 3. v_sales_all에서 분기·상권 코드, 상권명, 매출액과 거래 건수를 읽는다.
