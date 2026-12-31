"""Tiny module so CI, CodeQL and the coding agent have real code to work on."""


def add(a: float, b: float) -> float:
    return a + b


def divide(a: float, b: float) -> float:
    # Lab 6 issue: this crashes on b == 0. Assign the "safe divide" issue to Copilot.
    return a / b
