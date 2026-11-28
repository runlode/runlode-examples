// Streaming chat completion. Usage: node stream.mjs "your prompt"
import { clientAndModel } from './client.mjs';

const prompt = process.argv[2] ?? 'Count from 1 to 5.';
const { client, model } = await clientAndModel();

console.log(`[${model}]\n`);
const stream = await client.chat.completions.create({
  model,
  messages: [{ role: 'user', content: prompt }],
  stream: true,
});
for await (const chunk of stream) {
  const text = chunk.choices[0]?.delta?.content;
  if (text) process.stdout.write(text);
}
process.stdout.write('\n');
