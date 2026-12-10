To install **Nanobrowser** (the open-source AI web automation agent) on macOS, there isn't a direct `brew install nanobrowser` formula yet, so you use **Homebrew** to set up the required environment (`git`, `node`, and `pnpm`) and build it locally.

### 1. macOS Installation via Homebrew

1. **Install Prerequisites with Homebrew:**
```bash
brew install git node pnpm

```


2. **Clone the Repository and Install Dependencies:**
```bash
git clone https://github.com/nanobrowser/nanobrowser.git
cd nanobrowser
pnpm install

```


3. **Build the Extension:**
```bash
pnpm build

```


*Verification:* Confirm that a `dist` folder has been generated inside the `nanobrowser` directory.
4. **Load into Chrome or Brave:**
* Open your browser and navigate to `chrome://extensions`.
* Toggle **Developer mode** on in the top-right corner.
* Click **Load unpacked** and select the `dist` folder you just built.
* *Verification:* The Nanobrowser icon will appear in your browser's extension toolbar.



*(Note: If you simply want a lightweight, terminal-only web browser on macOS via Homebrew, you can install **Lynx** or **w3m** directly using `brew install lynx` or `brew install w3m`.)*

---

### 2. Is Nanobrowser Worth Using, or Should You Use Alternatives?

You are definitely not forced to use Nanobrowser—whether it makes sense depends on what you are trying to achieve:

* **When Nanobrowser is the right choice:**
* You want a free, open-source alternative to paid cloud browser agents (like OpenAI Operator) where you can plug in your own API keys (OpenAI, Anthropic, Gemini) or local models via **Ollama**.
* You want everything running locally inside your existing browser session with full privacy and low overhead.


* **When you should skip it (and what to use instead):**
* **Stability & Complex Tasks:** Because Nanobrowser is still maturing, it can struggle with dynamic DOM elements and complex multi-step workflows on modern web apps. If you need reliable automation, **Browser-use** (Python-based) or **Playwright** with MCP (Model Context Protocol) is significantly more stable.
* **Terminal Browsing:** If your goal was simply browsing lightweight pages from the macOS terminal without a heavy GUI, `w3m` or `browsh` (`brew install browsh/browsh/browsh`) are purpose-built for that.



Which setup are you aiming for—local AI browser automation with your own API keys, or a lightweight terminal-based browser?
