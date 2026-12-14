# nw_dw_683020570-1
# **Command Lines**

- Create python env. with the name : .venv
`python -m venv .venv`
```python
# Run these every time for CODESPACE
python -m venv .venv # create python env.
source .venv/bin/activate # activate python env
pip install -r requirements.txt # install libary
python scripts/data_extract.py # Run for create duckdb

print('Hello World')
```

## รัน Streamlit

เปิด virtual environment แล้วเริ่มแอป:

```bash
source .venv/bin/activate
streamlit run app.py
```

แอปอ่านข้อมูลยอดขายจาก `northwind_dw.duckdb` โดยตรง หากยังไม่มีฐานข้อมูล ให้โหลดข้อมูลก่อนด้วย `python scripts/load_raw.py`

