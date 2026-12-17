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

For Windows PowerShell, run dbt from the project virtual environment:

```powershell
.\.venv\Scripts\dbt.exe test
```

In a new VS Code integrated terminal, the workspace uses the `PowerShell (project dbt)` profile, which adds `.venv\Scripts` to `PATH`, so `dbt test` works directly. Existing terminals must be closed and reopened.

dbt debug ใช้ตรวจสอบ connection
roll-up หาผลรวม

