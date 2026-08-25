from database import SessionLocal
from Class_treinador import Treinador

session = SessionLocal()

novo_Treinador = Treinador( cref = "1234" , nome = "João pedro" ,especialidade = "personal treiner" , telefone = "12345678901" )
session.add(novo_Treinador)
session.commit()
print("treinador inserido porra")

session.close()

