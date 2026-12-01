# runlode-examples

Small, runnable examples for the **Runlode API**: an OpenAI-compatible endpoint paid for with AI balance that you earn by mining in the browser at [runlode.xyz](https://runlode.xyz).

> **Status: live beta.** The API is live. Model availability and prices come from `GET /v1/models` and the [`/models`](https://runlode.xyz/app?view=models) command, so no model ID is hard-coded here.

| | |
| --- | --- |
| Base URL | `https://api.runlode.xyz/v1` |
| Auth | `Authorization: Bearer YOUR_RUNLODE_KEY` |
| Endpoints | `GET /v1/models`, `GET /v1/models/{id}`, `POST /v1/chat/completions` |
| Docs | [runlode.xyz/docs/api/authentication](https://runlode.xyz/docs/api/authentication) |

## Before you start

1. Open the [Terminal](https://runlode.xyz/app), connect a wallet and mine with `/mine`.
2. Redeem credits in `/wallet`. 1 CR = US$0.01 of AI balance, with a 5 CR minimum.
3. Create a key in `/keys`. The secret is shown once, so copy it then.
4. Copy `.env.example` to `.env` and paste the key. `.env` is ignored by git.

```bash
cp .env.example .env
# edit .env, then load it into your shell:
set -a; source .env; set +a
```

| Variable | Required | Meaning |
| --- | --- | --- |
| `RUNLODE_KEY` | yes | Your API key from `/keys` |
| `RUNLODE_MODEL` | no | A model ID from `GET /v1/models`. When it is empty, every example uses the first model the list returns |
| `RUNLODE_BASE_URL` | no | Defaults to `https://api.runlode.xyz/v1` |

## Examples

| Folder | File | What it shows |
| --- | --- | --- |
| `curl/` | `models.sh` | List the models your key can use |
| `curl/` | `chat.sh` | One chat completion |
| `curl/` | `stream.sh` | Streaming (Server-Sent Events) |
| `python/` | `chat.py` | OpenAI Python SDK, one reply plus token usage |
| `python/` | `stream.py` | OpenAI Python SDK, streaming |
| `javascript/` | `chat.mjs` | OpenAI Node SDK, one reply plus token usage |
| `javascript/` | `stream.mjs` | OpenAI Node SDK, streaming |

### curl

Needs `curl`. `jq` is optional and makes the output readable.

```bash
bash curl/models.sh
bash curl/chat.sh "Write a haiku about proof-of-work."
bash curl/stream.sh "Count from 1 to 5."
```

### Python (3.9+)

```bash
cd python
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python chat.py "Explain WebGPU in one paragraph."
python stream.py "Explain WebGPU in one paragraph."
```

### JavaScript (Node 18+)

```bash
cd javascript
npm install
node chat.mjs "Explain WebGPU in one paragraph."
node stream.mjs "Explain WebGPU in one paragraph."
```

## Errors

Errors use the OpenAI shape `{"error": {"message", "type", "param", "code"}}`.

| Code | Status | What to do |
| --- | --- | --- |
| `INVALID_API_KEY` | 401 | Use an active key from `/keys` in the Bearer header |
| `BALANCE_REQUIRED` | 402 | Your AI balance cannot cover the request. Redeem more credits in `/wallet` or lower `max_tokens` |
| `model_not_found` | 404 | Use a model ID from `GET /v1/models` |
| `REQUEST_BUSY` | 429 | Too many requests are running on this wallet at once. Retry when one finishes |
| `RATE_LIMIT` / `DAILY_API_LIMIT` | 429 | Wait for the limit to reset, then retry |
| `MODEL_UNAVAILABLE` | 503 | Pick another available model or try again later |
| `BUDGET_LIMIT` | 503 | Provider funding is temporarily unavailable. Retry later |

Errors from the model provider are passed through in the same shape.

The full list is in [Errors](https://runlode.xyz/docs/api/errors).

## Security

- Keep keys on a server or in your local `.env`. Never ship them in browser code or commit them.
- All keys of one wallet share that wallet's AI balance. Delete a key in `/keys` if it leaks.

## License

MIT. See [LICENSE](LICENSE).
