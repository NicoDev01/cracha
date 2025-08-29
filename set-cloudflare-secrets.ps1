# Cloudflare Workers Secrets setzen
# Führe diese Befehle einzeln aus und gib die Werte ein

Write-Host "Setting Cloudflare Workers Secrets..." -ForegroundColor Green

# Global API Key (der funktioniert nachweislich lokal)
wrangler secret put GLOBAL_API_KEY  
# Wert: ***REMOVED***

# Auch als CLOUDFLARE_API_KEY setzen für Kompatibilität
wrangler secret put CLOUDFLARE_API_KEY
# Wert: ***REMOVED***

# Email für Global API Key
wrangler secret put CLOUDFLARE_EMAIL  
# Wert: Aimpact.agency@gmail.com

# Account ID
wrangler secret put CLOUDFLARE_ACCOUNT_ID
# Wert: 8c010bb7d3f4ebde9f695e61441511cb

# KV Namespace ID
wrangler secret put CLOUDFLARE_KV_NAMESPACE_ID
# Wert: 417ae907fb8547758b969c5eeaa635dd

# Supabase (falls noch nicht gesetzt)
wrangler secret put NEXT_PUBLIC_SUPABASE_URL
# Wert: https://ncfrgsqfnccjfyezxjsj.supabase.co

wrangler secret put NEXT_PUBLIC_SUPABASE_ANON_KEY
# Wert: ***REMOVED***

wrangler secret put SUPABASE_SERVICE_ROLE_KEY
# Wert: ***REMOVED***

Write-Host "Done! Now deploy with: npm run deploy" -ForegroundColor Green