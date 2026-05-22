from fastapi import FastAPI, Depends
from sqlalchemy.orm import Session
from sqlalchemy import text
from app.database import engine, get_db
from app.schema_introspect import introspect_schema
app = FastAPI(
    title="QueryGuard",
    description="Natural-language SQL with multi-layer safety.",
    version="0.1.0",
    )

@app.get("/health")
def health():
    return {"status":"ok"}

@app.get("/db/ping")
def db_ping(db: Session=Depends(get_db)):
    result=db.execute(text("SELECT 1 AS one")).scalar()
    return {"db":"ok","result":result}

@app.get("/schema")
def get_schema():
    return introspect_schema(engine)