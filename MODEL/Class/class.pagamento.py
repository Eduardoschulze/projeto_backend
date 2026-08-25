from sqlalchemy import Column, String, Integer,Date
from database import Base 

class pagamento(Base):
    __tablename__ = "PAGAMENTO"

    id_pagamento = Column(Integer, primary_key=True, index=True)
    id_matricula = Column(Integer,nullable=False)  
    data_pagamento = Column(Date,nullable=False)  
    valor_pago = Column(Integer,nullable=False)  
    forma_pagamento = Column(String(100),nullable=False)
    numero_fatura = Column(Integer,nullable=False)



