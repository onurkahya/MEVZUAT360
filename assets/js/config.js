// GIT-003: Tarayicida sadece Supabase proje URL'si ve publishable key kullanilir.
// Gizli anahtar, service_role veya yonetici sifresi eklemeyin.
// GIT-002 tamamlanana kadar baglanti devre disidir.
export const supabaseConfig = Object.freeze({
  url: "",
  publishableKey: ""
});
