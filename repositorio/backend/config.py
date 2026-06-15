import os
from datetime import timedelta

class Config:
    # Segurança
    SECRET_KEY = os.environ.get('SECRET_KEY')
    JWT_SECRET_KEY = os.environ.get('JWT_SECRET_KEY')
    JWT_ACCESS_TOKEN_EXPIRES = timedelta(hours=2)
    
    # Base de Dados
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL')
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    
    # Proteção de Dados (RGPD)
    # Não logamos dados pessoais (telefones/nomes) em logs de erro
    LOG_LEVEL = "INFO"