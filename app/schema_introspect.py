from sqlalchemy import inspect
from sqlalchemy.engine import Engine
def introspect_schema(engine: Engine) -> dict:
    """Return a structured view of all tables, columns, and foreign keys."""
    inspector = inspect(engine)
    schema = {"tables": []}
    for table_name in inspector.get_table_names():
        columns = []
        for col in inspector.get_columns(table_name):
            columns.append(
                {
                    "name": col["name"],
                    "type": str(col["type"]),
                    "nullable": col.get("nullable", True),
                    "primary_key": col.get("primary_key", False),
                }
            )
        foreign_keys = [
            {
                "column": fk["constrained_columns"],
                "references": {
                    "table": fk["referred_table"],
                    "column": fk["referred_columns"],
                },
            }
            for fk in inspector.get_foreign_keys(table_name)
        ]
        schema["tables"].append(
            {
                "name": table_name,
                "columns": columns,
                "foreign_keys": foreign_keys,
            }
        )
    return schema