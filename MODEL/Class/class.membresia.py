
from sqlalchemy import Column, String, Integer, Date
from database import Base 

class Treinador(Base):
    __tablename__ = "MEMBRESIA"

    nome_plano = Column(String(100), primary_key=True, index=True)
    duracao_meses=  Column(Integer, nullable=False)
    valor =  Column(Integer, nullable=False)
    