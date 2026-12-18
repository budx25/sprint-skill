import unittest

import calc


class AddTest(unittest.TestCase):
    def test_add_two_numbers(self):
        self.assertEqual(calc.add(2, 3), 5)


if __name__ == "__main__":
    unittest.main()
