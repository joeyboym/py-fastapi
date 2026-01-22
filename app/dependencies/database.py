from sqlalchemy import create_engine
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker
import os

# Support both MySQL and PostgreSQL via environment variable
# Default to PostgreSQL if DATABASE_URL is not set
DATABASE_URL = os.getenv(
    "DATABASE_URL",
    "mysql+pymysql://root:glowglow@localhost:3306/test"
)

# MySQL example: mysql+pymysql://user:password@localhost:3306/database
# PostgreSQL example: postgresql://user:password@localhost:5432/database

db_engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=db_engine)

Base = declarative_base()

def get_db():
    db = None
    try:
        db = SessionLocal()
        yield db
    finally:
        db.close()
