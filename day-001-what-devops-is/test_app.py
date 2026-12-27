import unittest

from app import subtotal, total


class TestBill(unittest.TestCase):
    def test_subtotal(self):
        self.assertEqual(subtotal({"dosa": 2, "chai": 2}), 200)

    def test_total_adds_five_percent_gst(self):
        self.assertEqual(total({"dosa": 2, "chai": 2}), 210.0)

    def test_empty_order_is_free(self):
        self.assertEqual(total({}), 0)


if __name__ == "__main__":
    unittest.main()
