"""Shared setup for the Python examples: reads ../.env and builds an OpenAI client for Runlode."""
import os
import sys
from pathlib import Path

from openai import OpenAI


def _load_env() -> None:
    env = Path(__file__).resolve().parent.parent / ".env"
    if not env.exists():
        return
    for line in env.read_text().splitlines():
        line = line.strip()
        if line and not line.startswith("#") and "=" in line:
            key, value = line.split("=", 1)
            os.environ.setdefault(key.strip(), value.strip())


def client_and_model() -> tuple[OpenAI, str]:
    _load_env()
    key = os.environ.get("RUNLODE_KEY")
    if not key:
        sys.exit("Set RUNLODE_KEY in .env (create one at https://runlode.xyz/app?view=keys)")
    client = OpenAI(
        base_url=os.environ.get("RUNLODE_BASE_URL") or "https://api.runlode.xyz/v1",
        api_key=key,
    )
    model = os.environ.get("RUNLODE_MODEL")
    if not model:
        models = client.models.list().data
        if not models:
            sys.exit("No model available for this key.")
        model = models[0].id
    return client, model
