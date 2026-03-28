import os
from typing import Any

from dotenv import load_dotenv
from fastapi import FastAPI, HTTPException
from psycopg import connect
from psycopg.rows import dict_row

load_dotenv()

app = FastAPI(title="Track 3 AlloyDB Support Ticket Query API")


def get_db_connection():
    required = ["DB_HOST", "DB_PORT", "DB_NAME", "DB_USER", "DB_PASSWORD"]
    missing = [key for key in required if not os.getenv(key)]
    if missing:
        raise RuntimeError(f"Missing environment variables: {', '.join(missing)}")

    return connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", "5432")),
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        row_factory=dict_row,
    )


@app.get("/")
def root() -> dict[str, str]:
    return {"message": "Track 3 AlloyDB Support Ticket Query API is running"}


@app.get("/health")
def health() -> dict[str, Any]:
    try:
        with get_db_connection() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT 1 AS ok;")
                row = cur.fetchone()
        return {"status": "ok", "db": row}
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc)) from exc


@app.get("/sample/open-high-priority")
def open_high_priority() -> dict[str, Any]:
    sql = """
        SELECT ticket_id, resident_name, property_name, category, priority, status, created_at, issue_summary
        FROM support_tickets
        WHERE priority = 'High'
          AND status != 'Resolved'
          AND created_at >= NOW() - INTERVAL '7 days'
        ORDER BY created_at DESC;
    """
    try:
        with get_db_connection() as conn:
            with conn.cursor() as cur:
                cur.execute(sql)
                rows = cur.fetchall()
        return {"sql": sql.strip(), "count": len(rows), "data": rows}
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc)) from exc
