
from sqlalchemy import Column, String, Integer, Date
from database import Base 

class Treinador(Base):
    __tablename__ = "MATRICULA"

    id_matricula = Column(Integer, primary_key=True, index=True)
    cpf_cliente =  Column(Integer, nullable=False)
    nome_plano =  Column(String (100), nullable=False)
    data_inicio =  Column(Date, nullable=False)
    data_fim = Column(Date, nullable=False)
    status = Column(String (100), nullable=False)