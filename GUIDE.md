# Run Nanobrowser with DeepSeek V4.1 Flash 1017 on DeepInfra

This gives you an AI side panel that reads pages, clicks, types and moves between tabs, similar to Claude in Chrome, with DeepSeek as the model.

## 1. Start it

### Option A: your everyday Chrome

Use this if you want the agent to work on sites where you are already signed in.

```bash
git clone https://github.com/rifaterdemsahin/nano-browser.git
cd nano-browser/nanobrowser
pnpm install
pnpm build
```

1. Open `chrome://extensions` and turn on **Developer mode**.
2. Click **Load unpacked** and choose `nano-browser/nanobrowser/dist`.
3. Pin Nanobrowser from the puzzle-piece menu.

### Option B: a separate test browser

```bash
./run.sh
```

This opens Chrome for Testing with the extension loaded. The first run installs what is missing. Its profile is kept in `~/.nanobrowser-chrome`, apart from your everyday Chrome.

To run another copy of the source: `NANOBROWSER_DIR=~/projects/nanobrowser ./run.sh`. Settings belong to the source folder's path, so a different folder starts with empty settings.

## 2. Connect DeepInfra

Create a key at <https://deepinfra.com/dash/api_keys>. Then, in Nanobrowser, open **Settings → Providers**:

1. In the menu next to **Add a provider**, choose **OpenAI-compatible**, then click **Add a provider**.
2. Fill in the card:

| Field | Value |
| --- | --- |
| Name | `DeepInfra` |
| Server address | `https://api.deepinfra.com/v1/openai` |
| API key | your DeepInfra key, then press Enter |
| Model name | `deepseek-ai/DeepSeek-V4.1-Flash-1017`, then click **Add** |

3. Wait for the green check beside the model. It means the model connected and can call tools.
4. At the top, set **Default model** to the DeepInfra model.

![DeepInfra provider settings](images/04-deepinfra-settings.png)

Never put the key in this repository. It is public.

## 3. Use it

1. Open a website.
2. Click the Nanobrowser icon, or press `Alt+Shift+N` (`Option+Shift+N` on a Mac).
3. Type a task and press Enter. Press **Stop** to take over at any time.

Tasks to try:

- `Go to https://news.ycombinator.com/ and click "new" in the top menu, then list the titles of the first 3 stories there.`
- `Summarize this page in five bullet points.`
- `Compare the products in my open tabs and put the prices in a table.`

![A completed task](images/05-deepseek-chat.png)

## 4. Choose how much it may do

| Action | Ask mode (default) | Auto mode |
| --- | --- | --- |
| Read, click links, scroll, change tabs | Goes ahead | Goes ahead |
| Submit, send, delete, upload | Asks first | Goes ahead |
| Pay, enter a password or code, grant access | You do it | You do it |

Start in Ask mode. Detection is best effort, so watch the agent on sites that matter. The text of pages it works on, and screenshots it takes, are sent to DeepInfra.

## Problems

| What you see | What to do |
| --- | --- |
| The key is refused | Clear it, paste it again and press Enter. Check that it is active in DeepInfra. |
| Model not found | Use the full name, including `deepseek-ai/`. |
| Answers in another language | Set **Settings → General → Answer language** to English. One test answer came back in Chinese. |
| "No website tab" | Open a normal website first, or put the URL in the task. |
| Slow replies | Lower the reasoning effort beside the model name. |
| Changes to the source do not show | Run `pnpm build`, then click reload on the card in `chrome://extensions`. |

Older guides mention separate Planner and Navigator models. Version 0.3.0 has one agent and one model.
