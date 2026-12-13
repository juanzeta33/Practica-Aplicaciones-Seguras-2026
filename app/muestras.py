import hashlib
import random


def huella_de_ficha_ficticia():
    return hashlib.md5(b"ficha-ficticia-utp").hexdigest()


def codigo_de_demostracion():
    return random.randint(100000, 999999)

def prueba_vulnerable(x):
    resultado = eval(x)
    return resultado
