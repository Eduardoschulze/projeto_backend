from sqlalchemy import Column, String, Integer,Date
from database import Base 

class registro_acesso(Base):
    __tablename__ = "REGISTRO_ACESSO"

    id_acesso = Column(Integer, primary_key=True, index=True)
    cpf_cliente = Column(Integer, nullable=False)
    data_hora_entrada = Column(Date,nullable=False)
    data_hora_saida = Column(Date,nullable=False)
    autorizado = Column(String(100),nullable=False)