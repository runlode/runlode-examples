"""One chat completion. Usage: python chat.py "your prompt" """
import sys

from _client import client_and_model

prompt = sys.argv[1] if len(sys.argv) > 1 else "Explain proof-of-work in two sentences."
client, model = client_and_model()

reply = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": prompt}],
)

print(f"[{model}]\n")
print(reply.choices[0].message.content)
if reply.usage:
    print(f"\ninput tokens: {reply.usage.prompt_tokens}, output tokens: {reply.usage.completion_tokens}")
