// One chat completion. Usage: node chat.mjs "your prompt"
import { clientAndModel } from './client.mjs';

const prompt = process.argv[2] ?? 'Explain proof-of-work in two sentences.';
const { client, model } = await clientAndModel();

const reply = await client.chat.completions.create({
  model,
  messages: [{ role: 'user', content: prompt }],
});

console.log(`[${model}]\n`);
console.log(reply.choices[0].message.content);
if (reply.usage) {
  console.log(`\ninput tokens: ${reply.usage.prompt_tokens}, output tokens: ${reply.usage.completion_tokens}`);
}
