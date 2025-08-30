#!/bin/bash
# Cloudflare Workers Secrets Deployment Script

echo "🚀 Deploying secrets to Cloudflare Workers..."

# Set all secrets at once
wrangler secret put CLOUDFLARE_ACCOUNT_ID --env production <<< "8c010bb7d3f4ebde9f695e61441511cb"
wrangler secret put CLOUDFLARE_API_KEY --env production <<< "***REMOVED***"
wrangler secret put CLOUDFLARE_API_TOKEN --env production <<< "***REMOVED***"
wrangler secret put CLOUDFLARE_EMAIL --env production <<< "Aimpact.agency@gmail.com"
wrangler secret put CLOUDFLARE_KV_NAMESPACE_ID --env production <<< "417ae907fb8547758b969c5eeaa635dd"
wrangler secret put DATABASE_REGISTRY_KV_ID --env production <<< "417ae907fb8547758b969c5eeaa635dd"
wrangler secret put GEMINI_API_KEY --env production <<< "***REMOVED***"
wrangler secret put GLOBAL_API_KEY --env production <<< "***REMOVED***"
wrangler secret put OPENAI_API_KEY --env production <<< "***REMOVED***"
wrangler secret put VECTORIZE_ACCOUNT_ID --env production <<< "8c010bb7d3f4ebde9f695e61441511cb"
wrangler secret put VECTORIZE_API_TOKEN --env production <<< "***REMOVED***"
wrangler secret put VERTEX_KEY --env production <<< "***REMOVED***"

# Supabase Authentication
wrangler secret put NEXT_PUBLIC_SUPABASE_URL --env production <<< "https://ncfrgsqfnccjfyezxjsj.supabase.co"
wrangler secret put NEXT_PUBLIC_SUPABASE_ANON_KEY --env production <<< "***REMOVED***"
wrangler secret put SUPABASE_SERVICE_ROLE_KEY --env production <<< "***REMOVED***"

echo "✅ All secrets deployed successfully!"
echo "🚀 Ready to deploy: npm run deploy"