
from sqlalchemy import Column, String, Integer
from database import Base 

class Treinador(Base):
    __tablename__ = "EXERCICIO"

    id_exercicio = Column(Integer, primary_key=True, index=True)
    nome_exercicio =  Column(String (100), nullable=False)
    grupo_muscular =  Column(String (100), nullable=False)
    