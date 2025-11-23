export async function summarizeText(input: string): Promise<string> {
  const base = process.env.AI_API_BASE!;
  const key = process.env.AI_API_KEY!;

  const res = await fetch(`${base}/summarize`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${key}`
    },
    body: JSON.stringify({ text: input })
  });

  if (!res.ok) {
    console.error("AI summarize error", await res.text());
    throw new Error("AI summarize failed");
  }

  const json = await res.json();
  return json.summary ?? "";
}
