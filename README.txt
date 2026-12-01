KoreaLove starter

1) Open index.html in VS Code.
2) Supabase URL and Publishable key are prefilled in index.html.
3) In Supabase SQL Editor, run setup_policies.sql ONCE.
4) Ensure bucket Storage > products exists and is Public.
5) Open index.html with a local web server (VS Code Live Server extension is convenient).
6) Admin login uses the mom's Supabase Auth email/password. The user must exist in public.admin_users.
7) Add products through Admin. Product photos upload to Storage.

Important:
- Never put sb_secret_... or service_role keys in browser code.
- The checkout uses a browser-side insert policy. For a real public launch, add server-side validation/rate limiting (e.g. Edge Function), protect against spam, and review privacy/legal requirements with the adult store owner.
- The displayed cart total is calculated in the browser. Do not treat it as a trusted payment amount.
- No online card payment is implemented.
