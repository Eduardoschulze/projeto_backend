
from sqlalchemy import Column, String, Integer, Date
from database import Base 

class cliente(Base):
    __tablename__ = "CLIENTE"

    cpf = Column(Integer, primary_key=True, index=True)
    nome =  Column(String (100), nullable=False)
    data_nascimento =  Column(Date, nullable=False)
    telefone =  Column(Integer, nullable=False)
    email = Column(String (100), nullable=False)
    data_cadastro = Column(Date, nullable=False)


    