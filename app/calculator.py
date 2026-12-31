"""Tiny module so CI, CodeQL and the coding agent have real code to work on."""

import warnings


def add(a: float, b: float) -> float:
    return a + b


def divide(a: float, b: float) -> float | None:
    """Divide a by b, warning and returning None for a zero divisor."""
    if b == 0:
        warnings.warn('Cannot divide by zero', RuntimeWarning, stacklevel=2)
        return None
    return a / b
