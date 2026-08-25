
from sqlalchemy import Column, String, Integer, Date
from database import Base 

class manutencao(Base):
    __tablename__ = "MANUTENCAO"

    id_manutencao = Column(Integer, primary_key=True, index=True)
    codigo_patrimonio_equipamento =  Column(Integer, nullable=False)
    data =  Column(Date, nullable=False)
    tipo =  Column(String, nullable=False)
    responsavel = Column(String (100), nullable=False)
    status = Column(String (100), nullable=False)

