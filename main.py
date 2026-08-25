from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from database import SessionLocal
from Class_treinador import Treinador


app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"]

)
@app.get("/Treinadores")
def listarTREINADOR():
    session = SessionLocal()
    treinadores = session.query(Treinador).all()
    resultado= [{"cref" :u.cref, "nome": u.nome, "especialidade":u.especialidade,"telefone": u.telefone}for u in treinadores]
    session.close()
    return resultado
