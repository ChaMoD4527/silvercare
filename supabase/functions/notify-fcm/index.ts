import { serve } from "https://deno.land/std@0.224.0/http/server.ts";

const FCM_SERVER_KEY = Deno.env.get("FCM_SERVER_KEY")!;
const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;

async function sendPush(tokens: string[], title: string, body: string) {
  const res = await fetch("https://fcm.googleapis.com/fcm/send", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "Authorization": `key=${FCM_SERVER_KEY}`,
    },
    body: JSON.stringify({
      registration_ids: tokens,
      notification: { title, body },
      data: { deepLink: "silvercare://open" }
    }),
  });
  return await res.json();
}

serve(async (req) => {
  try {
    const payload = await req.json(); // { user_id, kind, message }
    const { user_id, kind, message } = payload;

    // Fetch push tokens from Supabase
    const resp = await fetch(`${SUPABASE_URL}/rest/v1/push_tokens?user_id=eq.${user_id}`, {
      headers: { 
        apikey: SUPABASE_SERVICE_ROLE_KEY, 
        Authorization: `Bearer ${SUPABASE_SERVICE_ROLE_KEY}` 
      }
    });

    const tokenData = await resp.json();
    const tokens = tokenData.map((r: any) => r.token);

    if (tokens.length > 0) {
      await sendPush(tokens, `SilverCare+ ${kind}`, message);
    }

    return new Response(
      JSON.stringify({ ok: true, tokens_sent: tokens.length }), 
      { 
        headers: { "Content-Type": "application/json" },
        status: 200
      }
    );
  } catch (error) {
    console.error('FCM notification error:', error);
    return new Response(
      JSON.stringify({ error: error.message }), 
      { 
        headers: { "Content-Type": "application/json" },
        status: 500
      }
    );
  }
});