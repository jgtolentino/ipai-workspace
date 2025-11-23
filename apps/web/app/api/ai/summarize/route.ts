import { NextResponse } from "next/server";

export async function POST(req: Request) {
  const { text } = await req.json();

  const base = process.env.AI_API_BASE!;
  const key = process.env.AI_API_KEY!;

  const res = await fetch(`${base}/summarize`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${key}`
    },
    body: JSON.stringify({ text })
  });

  if (!res.ok) {
    const msg = await res.text();
    console.error("AI error:", msg);
    return NextResponse.json({ error: "AI failed" }, { status: 500 });
  }

  const json = await res.json();
  return NextResponse.json(json);
}
