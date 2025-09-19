from src.app import hello

def test_hello_default():
    assert hello() == "Hello, world!"

def test_hello_named():
    assert hello("Carl") == "Hello, Carl!"
