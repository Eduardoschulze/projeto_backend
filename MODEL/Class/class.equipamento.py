 
from sqlalchemy import Column, String, Integer, Date
from database import Base 

class equipamento(Base):
    __tablename__ = "EQUIPAMENTO"

    codigo_patrimonio = Column(Integer, primary_key=True, index=True)
    nome =  Column(String (100), nullable=False)
    categoria =  Column(String (100), nullable=False)
    data_aquisicao =  Column(Date, nullable=False)
    status = Column(String (100), nullable=False)