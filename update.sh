#!/bin/bash
set -e

REPO_DIR="AI"
GH_USER="ram133"

if [ -d "$REPO_DIR" ]; then
    cd "$REPO_DIR"
else
    git clone "https://github.com/$GH_USER/$REPO_DIR.git"
    cd "$REPO_DIR"
fi

cat << 'HTML' > index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Tools & Developer Resources | Monetized Hub</title>
    <style>
        :root { --bg: #0f172a; --card: #1e293b; --accent: #38bdf8; --text: #f8fafc; --btn: #0070ba; }
        body { font-family: system-ui, -apple-system, sans-serif; background: var(--bg); color: var(--text); margin: 0; padding: 20px; line-height: 1.6; }
        .container { max-width: 1000px; margin: 0 auto; }
        header { text-align: center; margin-bottom: 40px; border-bottom: 1px solid #334155; padding-bottom: 20px; }
        h1 { color: var(--accent); margin-bottom: 8px; }
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px; }
        .card { background: var(--card); border: 1px solid #334155; border-radius: 8px; padding: 20px; display: flex; flex-direction: column; justify-content: space-between; }
        .card h3 { color: var(--accent); margin-top: 0; }
        .price { font-weight: bold; font-size: 1.2em; color: #4ade80; margin: 10px 0; }
        .btn { display: inline-block; background: var(--btn); color: #fff; text-decoration: none; padding: 10px 16px; border-radius: 6px; text-align: center; font-weight: bold; }
        .btn:hover { opacity: 0.9; }
        .contact { margin-top: 40px; padding: 20px; background: var(--card); border-radius: 8px; text-align: center; }
        footer { margin-top: 40px; text-align: center; font-size: 0.9em; border-top: 1px solid #334155; padding-top: 20px; }
        footer a { color: var(--accent); text-decoration: none; margin: 0 5px; }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>AI Tools & Production Resources</h1>
            <p>Automated deployment scripts, agentic workflows, model configs, and open-source forks for creators and developers.</p>
        </header>

        <main class="grid">
            <div class="card">
                <div>
                    <h3>Local AI Deployment Pack</h3>
                    <p>Automated setup scripts for local LLMs, Ollama, and Qwen model optimizations on Apple Silicon & Linux.</p>
                    <div class="price">$19 USD</div>
                </div>
                <a href="https://www.paypal.com/cgi-bin/webscr?cmd=_xclick&business=crh2509@icloud.com&item_name=Local+AI+Deployment+Pack&amount=19.00&currency_code=USD" class="btn">Buy via PayPal ($19)</a>
            </div>

            <div class="card">
                <div>
                    <h3>Agentic AI Starter Kit</h3>
                    <p>Multi-agent architecture templates (PicoClaw/OpenClaw), Google Apps Script automations, and custom bots.</p>
                    <div class="price">$29 USD</div>
                </div>
                <a href="https://www.paypal.com/cgi-bin/webscr?cmd=_xclick&business=crh2509@icloud.com&item_name=Agentic+AI+Starter+Kit&amount=29.00&currency_code=USD" class="btn">Buy via PayPal ($29)</a>
            </div>

            <div class="card">
                <div>
                    <h3>Master AI Prompt Library</h3>
                    <p>100+ structured prompts for code generation, local LLM steering, and audio/music synthesis.</p>
                    <div class="price">$12 USD</div>
                </div>
                <a href="https://www.paypal.com/cgi-bin/webscr?cmd=_xclick&business=crh2509@icloud.com&item_name=Master+AI+Prompt+Library&amount=12.00&currency_code=USD" class="btn">Buy via PayPal ($12)</a>
            </div>

            <div class="card">
                <div>
                    <h3>Single-File AI PWA Template</h3>
                    <p>Production-ready web application template with embedded payment integration and local storage.</p>
                    <div class="price">$25 USD</div>
                </div>
                <a href="https://www.paypal.com/cgi-bin/webscr?cmd=_xclick&business=crh2509@icloud.com&item_name=Single-File+AI+PWA+Template&amount=25.00&currency_code=USD" class="btn">Buy via PayPal ($25)</a>
            </div>
        </main>

        <section class="contact">
            <h3>Direct Purchasing & Support</h3>
            <p>Direct PayPal transfers: <strong>crh2509@icloud.com</strong></p>
            <p>Direct Inquiries / Support: <strong>671-456-6963</strong> (671IKNOWME)</p>
        </section>

        <footer>
            <p><strong>Forked Repositories & Network:</strong></p>
            <p>
                <a href="https://github.com/ram133/ollama">ollama</a> | 
                <a href="https://github.com/ram133/Qwen">Qwen</a> | 
                <a href="https://github.com/ram133/browser-use">browser-use</a> | 
                <a href="https://github.com/ram133/eliza">eliza</a> | 
                <a href="https://github.com/ram133/stable-diffusion-webui">stable-diffusion-webui</a>
            </p>
            <p style="margin-top:10px;">
                <a href="https://ram133.github.io/gyd/">GYD</a> | 
                <a href="https://ram133.github.io/asset-store/">Asset Store</a> | 
                <a href="https://ram133.github.io/niche-directory/">Niche Directory</a> | 
                <a href="https://ram133.github.io/template-store/">Template Store</a> | 
                <a href="https://ram133.github.io/code-boilerplates/">Code Boilerplates</a> | 
                <a href="https://ram133.github.io/AI/">AI Hub</a>
            </p>
        </footer>
    </div>
</body>
</html>
HTML

git add index.html
git commit -m "Replace Stripe links with direct PayPal checkout buttons" || echo "No changes"
git push origin main

echo "Update complete."
