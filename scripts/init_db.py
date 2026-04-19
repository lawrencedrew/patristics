#!/usr/bin/env python3
"""Initialize the Orthodox Patristics SQLite database."""

import sqlite3
import os

DB_PATH = os.path.join(os.path.dirname(__file__), '..', 'data', 'patristics.db')
SCHEMA_PATH = os.path.join(os.path.dirname(__file__), '..', 'database', 'schemas', 'schema.sql')
SEED_PATH = os.path.join(os.path.dirname(__file__), '..', 'database', 'seed_data.sql')


def init_database():
    os.makedirs(os.path.dirname(DB_PATH), exist_ok=True)

    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()

    # Create schema
    with open(SCHEMA_PATH, 'r') as f:
        cursor.executescript(f.read())
    print("Schema created.")

    # Seed data
    with open(SEED_PATH, 'r') as f:
        cursor.executescript(f.read())
    print("Seed data loaded.")

    # Summary
    tables = ['authors', 'texts', 'councils', 'heresies', 'theological_concepts', 'qa_pairs']
    for table in tables:
        cursor.execute(f"SELECT COUNT(*) FROM {table}")
        count = cursor.fetchone()[0]
        print(f"  {table}: {count} records")

    conn.commit()
    conn.close()
    print(f"\nDatabase created at: {os.path.abspath(DB_PATH)}")


if __name__ == '__main__':
    init_database()
