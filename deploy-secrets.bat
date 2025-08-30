@echo off
REM Cloudflare Workers Secrets Deployment Script for Windows

echo 🚀 Deploying secrets to Cloudflare Workers...

REM Set all secrets at once
echo 8c010bb7d3f4ebde9f695e61441511cb | wrangler secret put CLOUDFLARE_ACCOUNT_ID --env production
echo ***REMOVED*** | wrangler secret put CLOUDFLARE_API_KEY --env production
echo ***REMOVED*** | wrangler secret put CLOUDFLARE_API_TOKEN --env production
echo Aimpact.agency@gmail.com | wrangler secret put CLOUDFLARE_EMAIL --env production
echo 417ae907fb8547758b969c5eeaa635dd | wrangler secret put CLOUDFLARE_KV_NAMESPACE_ID --env production
echo 417ae907fb8547758b969c5eeaa635dd | wrangler secret put DATABASE_REGISTRY_KV_ID --env production
echo ***REMOVED*** | wrangler secret put GEMINI_API_KEY --env production
echo ***REMOVED*** | wrangler secret put GLOBAL_API_KEY --env production
echo ***REMOVED*** | wrangler secret put OPENAI_API_KEY --env production
echo 8c010bb7d3f4ebde9f695e61441511cb | wrangler secret put VECTORIZE_ACCOUNT_ID --env production
echo ***REMOVED*** | wrangler secret put VECTORIZE_API_TOKEN --env production
echo ***REMOVED*** | wrangler secret put VERTEX_KEY --env production

REM Supabase Authentication
echo https://ncfrgsqfnccjfyezxjsj.supabase.co | wrangler secret put NEXT_PUBLIC_SUPABASE_URL --env production
echo ***REMOVED*** | wrangler secret put NEXT_PUBLIC_SUPABASE_ANON_KEY --env production
echo ***REMOVED*** | wrangler secret put SUPABASE_SERVICE_ROLE_KEY --env production

echo ✅ All secrets deployed successfully!
echo 🚀 Ready to deploy: npm run deploy