import pytest

def multiplicacion(a, b):
    """funcion que multiplica dos numeros"""
    return a * b

def test_multiplicacion():
    assert multiplicacion(1, 2) == 2
    assert multiplicacion(-1, 1) == -1
    assert multiplicacion(0, 100) == 0

def test_multiplicacion_fail():
    assert multiplicacion(1, 2) == 4  # Esto fallará intencionalmente