// Shared setup for the JavaScript examples: reads ../.env and builds an OpenAI client for Runlode.
import { existsSync, readFileSync } from 'node:fs';
import OpenAI from 'openai';

const envFile = new URL('../.env', import.meta.url);
if (existsSync(envFile)) {
  for (const raw of readFileSync(envFile, 'utf8').split('\n')) {
    const line = raw.trim();
    if (!line || line.startsWith('#') || !line.includes('=')) continue;
    const i = line.indexOf('=');
    const key = line.slice(0, i).trim();
    if (process.env[key] === undefined) process.env[key] = line.slice(i + 1).trim();
  }
}

export async function clientAndModel() {
  const apiKey = process.env.RUNLODE_KEY;
  if (!apiKey) {
    console.error('Set RUNLODE_KEY in .env (create one at https://runlode.xyz/app?view=keys)');
    process.exit(1);
  }
  const client = new OpenAI({
    baseURL: process.env.RUNLODE_BASE_URL || 'https://api.runlode.xyz/v1',
    apiKey,
  });
  let model = process.env.RUNLODE_MODEL;
  if (!model) {
    const list = await client.models.list();
    model = list.data[0]?.id;
    if (!model) {
      console.error('No model available for this key.');
      process.exit(1);
    }
  }
  return { client, model };
}
