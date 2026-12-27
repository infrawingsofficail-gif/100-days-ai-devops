"""AI 1: a tiny next-word predictor. The idea behind an LLM, a billion times smaller."""
import random
from collections import Counter, defaultdict

TEXT = """
the chef cooks the rice . the chef tastes the rice . the waiter serves the rice .
the chef cooks the dal . the waiter serves the dal . the customer eats the dal .
the customer eats the rice . the customer pays the bill . the waiter brings the bill .
"""


def train(text):
    """Count which word follows which: our 'reading the library' step."""
    words = text.split()
    following = defaultdict(Counter)
    for current, nxt in zip(words, words[1:]):
        following[current][nxt] += 1
    return following


def predict(model, word):
    """Probabilities for the next word, most likely first."""
    counts = model[word]
    total = sum(counts.values())
    return {w: round(c / total, 2) for w, c in counts.most_common()}


def generate(model, start, n=8, seed=7):
    """Pick a next word, add it, repeat: one word at a time, like an LLM."""
    random.seed(seed)
    out = [start]
    for _ in range(n):
        options = model[out[-1]]
        if not options:
            break
        words, weights = zip(*options.items())
        out.append(random.choices(words, weights)[0])
    return " ".join(out)


if __name__ == "__main__":
    model = train(TEXT)
    print("After 'the':", predict(model, "the"))
    print("After 'chef':", predict(model, "chef"))
    print("Generated:", generate(model, "the"))
