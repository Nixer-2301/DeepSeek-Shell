# DeepSeek Shell

**English** | [简体中文](README-CN.md)

DeepSeek Shell is a free, independent Android app for [DeepSeek Chat](https://chat.deepseek.com/). Use your existing DeepSeek account, connect your own API provider, or switch models partway through a web conversation without copying the chat by hand.

[Download](https://shell.nixer.top/) · [Release notes (Chinese)](update.txt) · [QQ group](https://qm.qq.com/q/Jpy4Nj6V8e)

## Choose how to chat

| What you want to do | Mode | Getting started |
| --- | --- | --- |
| Open your existing DeepSeek chats | Web | Sign in to DeepSeek. No API key is required. |
| Choose your own provider and model | API | Enter the HTTPS endpoint, API key, and model name. Select the request format your provider supports. |
| Continue a web chat with another model | API continuation | Configure an API first, then enable continuation in the web chat. Check the provider, model, and message count before sending. |

Supported request formats: `Chat Completions`, `Responses`, and `Anthropic Messages`.

**Who receives your messages?** In API mode, requests go to your configured provider, which may charge for usage. API continuation also sends relevant text from the web conversation and readable text attachments. Shell saves the new replies on your device rather than syncing them back to DeepSeek Chat.

## Conversation features

- **Reply retention:** Shell can keep portions of web replies that reached your device before they were withdrawn. It cannot recover text it never received.
- **Prompts and personas:** Set writing instructions, character backgrounds, or a preferred style. Import a persona from a local file or choose one from the persona market.
- **Memory, tools, and Skills:** Enable conversation memory when you need it, and let the model call tools or read Skills you add. Memory is off by default.
- **Long chats:** In API mode, you can replace part of the context sent to the model with a summary. You can still read the original messages in your chat history.
- **Structured replies:** Enable JSON Schema in standalone API chats for multi-part replies and parallel tool calls.

## Import and export chats

Open **About > Data management** (关于 > 数据管理) and select **Export chat history** (导出聊天记录) to save one conversation or all of them.

- **To import a chat later**, export it as JSON. TXT is for reading only.
- **To bring in a DeepSeek export**, select **Import chat history** (导入聊天记录) and choose a DeepSeek JSON file or v3 ZIP. Imported conversations are added without replacing existing chats.
- **To make a continuation a standalone API chat**, select **Copy to API** (复制到 API) next to it. This copies only the text and branches created after the switch. It excludes earlier web history, prompts, tool logs, and attachments.

## Upgrade to 1.2.0 stable

**Do not uninstall the old app first.** Before opening the stable app for the first time, make sure the backup ZIP is in the device's `Documents` folder. Leave the file zipped and keep its original name. The stable app looks for migration backups automatically.

| Installed version | What to do |
| --- | --- |
| 1.1.9 | Keep the ZIP created by the old app. Install the stable version and grant file access when prompted. |
| 1.2.0 development build | To include settings, memories, and local stickers, install the [migration APK](https://shell.nixer.top/move.apk) over the development build. Open it and wait for the export and verification to finish. The app then opens the stable download page in your browser. |

The migration APK does not transfer API keys or your DeepSeek sign-in session. Sign in again and re-enter your keys in the stable app. Check that you can open your old chats before removing the old app or deleting the backup.

The ZIP may contain private messages and attachments, so do not post it publicly.

## Feedback and license

Use **About > Feedback** (关于 > 问题反馈) to report a problem. Include the app version, Android version, chat mode, and steps to reproduce it. Redact keys and private content from screenshots.

This project is intended for learning and discussion. Follow the terms of the services you use. The source is available under the [MIT + No Capture License (MITNC-1.1)](LICENSE).
