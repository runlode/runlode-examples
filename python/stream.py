"""Streaming chat completion. Usage: python stream.py "your prompt" """
import sys

from _client import client_and_model

prompt = sys.argv[1] if len(sys.argv) > 1 else "Count from 1 to 5."
client, model = client_and_model()

print(f"[{model}]\n")
stream = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": prompt}],
    stream=True,
)
for chunk in stream:
    if chunk.choices and chunk.choices[0].delta.content:
        print(chunk.choices[0].delta.content, end="", flush=True)
print()
