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

แอปแสดงข้อความแนะนำตัว ชื่อ และรหัสตามที่กำหนดไว้ใน `app.py` ไม่ต้องใช้ฐานข้อมูล

