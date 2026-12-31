import unittest

from app.calculator import add, divide


class CalculatorTests(unittest.TestCase):
    def test_add(self):
        self.assertEqual(add(2, 3), 5)

    def test_add_with_negatives(self):
        self.assertEqual(add(-2, -3), -5)
        self.assertEqual(add(2, -3), -1)

    def test_divide(self):
        self.assertEqual(divide(10, 2), 5)
        self.assertEqual(divide(-10, 2), -5)

    def test_divide_by_zero(self):
        for divisor in (0, 0.0, -0.0):
            with self.subTest(divisor=divisor):
                with self.assertWarnsRegex(RuntimeWarning, "Cannot divide by zero"):
                    self.assertIsNone(divide(10, divisor))


if __name__ == "__main__":
    unittest.main()
