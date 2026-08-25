
from sqlalchemy import Column, String, Integer, Time
from database import Base 

class Treinador(Base):
    __tablename__ = "AULA"

    id_aula = Column(Integer, primary_key=True, index=True)
    cref_treinador=  Column(String (100), nullable=False)
    modalidade =  Column(String (100), nullable=False)
    dia_semana =  Column(String (100), nullable=False)
    hora_inicio = Column(Time, nullable=False)
    capacidade = Column(Integer, nullable=False)