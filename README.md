# nano-browser

**Live page:** https://rifaterdemsahin.github.io/nano-browser/ (build walkthrough with screenshots)

- [GUIDE.md](GUIDE.md): run Nanobrowser with DeepSeek V4.1 Flash 1017 on DeepInfra
- [LOGIC.md](LOGIC.md): how the agent thinks, the setup decisions and the test results
- [nanobrowser/](nanobrowser/): the extension's source code
- [install.md](install.md): install notes

There is no official DeepSeek browser extension, so you need an open-source BYOK (Bring Your Own Key) browser agent extension that lets you configure a custom OpenAI-compatible API endpoint and set the model ID to `deepseek-flash` (which routes to **DeepSeek-V4.1-Flash-1017** on DeepSeek's API) or `deepseek-v4.1-flash-1017` on third-party hosts.

### Recommended Extensions & Tools

1. **Nanobrowser (Open-Source Chrome Extension)**
* **Why it fits:** Free, open-source multi-agent web automation extension for Chrome that supports custom OpenAI-compatible providers and keeps API keys local in your browser.
* **How to configure for 1017:**
1. Open Nanobrowser **Settings** → **Models** → **Add Custom Provider**.
2. Set **Base URL** to `[https://api.deepseek.com/v1](https://api.deepseek.com/v1)` (or your inference provider's OpenAI-compatible URL, such as DeepInfra or OpenRouter).
3. Enter your API key and add `deepseek-flash` (DeepSeek's hosted alias for `V4.1-Flash-1017`) or `deepseek-v4.1-flash-1017` as the model name, then assign it to the Planner and Navigator agents.


* **Verification:** Run a test prompt like *"Go to news.ycombinator.com and extract the top 3 headlines"* and confirm the Navigator agent clicks/reads the page without throwing a model-not-found or tool-calling error.


2. **Browser-Use WebUI / Local Agent + Extension Bridge (Best for Heavy Workflows)**
* **Why it fits:** If you need reliable multi-step tool calling, vision support (which `V4.1-Flash-1017` excels at), and full DOM/screenshot control without extension sandbox limits, use **Browser-Use** or **Tabbit Browser + Tabbit CLI** connected to your existing signed-in browser session.
* **How to configure:** Point the agent's OpenAI-compatible client to `[https://api.deepseek.com/v1](https://api.deepseek.com/v1)` with model `deepseek-flash`.


3. **Page Assist (Open-Source Chrome/Firefox Extension)**
* **Why it fits:** Good if you mainly want sidebar web-page reading, scraping, and form/content extraction rather than full autonomous multi-tab clicking. Supports custom OpenAI-compatible endpoints out of the box.
