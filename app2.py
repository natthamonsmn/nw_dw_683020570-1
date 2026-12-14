from pathlib import Path

import streamlit as st
import pandas as pd
import numpy as np
import duckdb

st.markdown(
    '<h1>Hello world : This is my first streamlit app : '
    '<span style="color: #FFBBDA;">Miss Natthamon Sanmano</span> '
    "ID : 683020570-1</h1>",
    unsafe_allow_html=True,
)

st.subheader("ตารางในคลังข้อมูล แบ่งตามชั้นข้อมูล")

database_path = Path(__file__).resolve().parent / "northwind_dw.duckdb"
if not database_path.exists():
    st.error("ไม่พบไฟล์ฐานข้อมูล northwind_dw.duckdb")
    st.stop()

try:
    connection = duckdb.connect(str(database_path), read_only=True)
    try:
        tables = connection.execute(
            """
            SELECT
                CASE
                    WHEN table_schema = 'raw' THEN 'raw'
                    WHEN table_schema = 'staging'
                      OR regexp_matches(table_schema, '(^|_)staging$') THEN 'staging'
                    WHEN table_schema = 'warehouse'
                      OR regexp_matches(table_schema, '(^|_)warehouse$') THEN 'warehouse'
                END AS layer,
                table_name
            FROM information_schema.tables
            WHERE table_type IN ('BASE TABLE', 'VIEW')
              AND table_schema NOT IN ('information_schema', 'pg_catalog')
              AND (
                    table_schema = 'raw'
                    OR regexp_matches(table_schema, '(^|_)staging$')
                    OR regexp_matches(table_schema, '(^|_)warehouse$')
              )
            ORDER BY layer, table_name
            """
        ).fetchdf()
    finally:
        connection.close()
except duckdb.Error as error:
    st.error(f"อ่านรายชื่อตารางจากฐานข้อมูลไม่สำเร็จ: {error}")
    st.stop()

layer_columns = st.columns(3)
for column, layer in zip(layer_columns, ("raw", "staging", "warehouse")):
    layer_tables = tables.loc[tables["layer"] == layer, ["table_name"]]
    with column:
        st.metric(f"{layer} — จำนวนตาราง", len(layer_tables))
        if layer_tables.empty:
            st.caption("ยังไม่มีตาราง")
        else:
            st.dataframe(layer_tables, hide_index=True, width="stretch")

