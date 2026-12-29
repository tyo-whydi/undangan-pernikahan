const SUPABASE_URL =
  "https://qrmxxakuayoaemketptx.supabase.co";

const SUPABASE_PUBLISHABLE_KEY =
  "sb_publishable_MwiaARzHc4UGcM5OOWssCA_Ifi8nuei";

const supabaseClient = window.supabase.createClient(
  SUPABASE_URL,
  SUPABASE_PUBLISHABLE_KEY
);

// Dipakai index.html untuk RSVP dan buku tamu
window.SUPABASE_URL = SUPABASE_URL;
window.SUPABASE_ANON_KEY = SUPABASE_PUBLISHABLE_KEY;
