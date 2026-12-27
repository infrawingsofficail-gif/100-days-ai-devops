"""Day 1: a tiny restaurant bill calculator (the 'dish' our pipeline serves)."""

GST_RATE = 0.05  # 5% GST on restaurant food in India

MENU = {
    "idli": 40,
    "dosa": 80,
    "biryani": 220,
    "chai": 20,
}


def subtotal(order):
    """Add up an order like {"dosa": 2, "chai": 1}."""
    return sum(MENU[item] * qty for item, qty in order.items())


def total(order):
    """Subtotal plus GST, rounded to 2 decimals."""
    return round(subtotal(order) * (1 + GST_RATE), 2)


if __name__ == "__main__":
    order = {"dosa": 2, "chai": 2}
    print(f"Order: {order}")
    print(f"Subtotal: Rs {subtotal(order)}")
    print(f"Total with GST: Rs {total(order)}")
