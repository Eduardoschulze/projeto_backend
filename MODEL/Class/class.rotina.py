from sqlalchemy import Column, String, Integer,Date
from database import Base 

class rotina(Base):
    __tablename__ = "ROTINA"

    id_rotina = Column(Integer, primary_key=True, index=True)
    cpf_cliente = Column(Integer,nullable=False)
    cref_treinador = Column(String(20),nullable=False)
    data_criacao = Column(Date,nullable=False)
    objetivo = Column(String(100),nullable=False)