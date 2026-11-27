RAZORPAY STATUS: NOT CONNECTED IN THIS PACKAGE

The front-end premium button is a placeholder and does not charge a card/UPI or grant premium access.
No create-order or verify-payment Netlify Functions are included here.

Before live payments, implement server-side Razorpay order creation and payment signature verification, then update public.premium_entitlements only from trusted server code using a Supabase service-role key stored as a Netlify environment variable. Do not expose Razorpay Key Secret or Supabase service-role key in index.html or a public ZIP.
