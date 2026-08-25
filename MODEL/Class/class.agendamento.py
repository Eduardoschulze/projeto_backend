
from sqlalchemy import Column, String, Integer, Date
from database import Base 

class agendamento(Base):
    __tablename__ = "AGENDAMENTO"

    id_agendamento = Column(Integer, primary_key=True, index=True)
    cpf_cliente =  Column(Integer , nullable=False)
    id_aula =  Column(Integer, nullable=False)
    data_agendamento =  Column(Date, nullable=False)
    status = Column(String(100), nullable=False)