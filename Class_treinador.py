
from sqlalchemy import Column, String
from database import Base 

class Treinador(Base):
    __tablename__ = "TREINADOR"

    cref = Column(String (20), primary_key=True, index=True)
    nome =  Column(String (100), nullable=False)
    especialidade =  Column(String (100), nullable=False)
    telefone =  Column(String (100), nullable=False)