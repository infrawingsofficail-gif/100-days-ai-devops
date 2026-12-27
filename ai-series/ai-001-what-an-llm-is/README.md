# AI 1: What an LLM Really Is

Video: coming Sat 2 Jan 2027, 12:30 pm IST · Series: AI Explained for Engineers · **Next:** AI 2, tokens and context windows

An LLM (large language model) predicts the next word, adds it, and repeats. This folder has the same idea a billion times smaller: a next-word predictor in plain Python, no installs.

```sh
cd ai-series/ai-001-what-an-llm-is
python3 next_word.py
```

Expected output:
```
After 'the': {'rice': 0.22, 'chef': 0.17, 'waiter': 0.17, 'dal': 0.17, 'customer': 0.17, 'bill': 0.11}
After 'chef': {'cooks': 0.67, 'tastes': 0.33}
Generated: the rice . the chef cooks the chef cooks
```

Notice it repeats itself: it only looks one word back. Real LLMs look back thousands of words (the context window, AI 2), and learn from far more text with billions of parameters instead of a word count.

Try it: add your own sentences to `TEXT`, run again, and watch the probabilities change. Change `seed` for a different sentence.

Cost: zero. Python 3 only.
