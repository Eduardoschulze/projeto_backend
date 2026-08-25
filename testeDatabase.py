from database import engine

try: 
    conexao = engine.connect()
    print("conecteu com sucesso!")
    conexao.close
except Exception as erro:
    print("A conexão falhou!")
    print(erro)