from sqlalchemy import Column, String, Integer
from database import Base 

class rotina_exercicio(Base):
    __tablename__ = "ROTINA_EXERCICIO"

    id_rotina = Column(Integer, primary_key=True, index=True)
    id_exercicio = Column (Integer,nullable=False)
    series = Column(String(100),nullable=False)
    repeticoes = Column(Integer,nullable=False)
    carga = Column(String,nullable=False)