<h1 align='center'>Nginxleafs's dotfiles</h1>

<p align='center'>
  <img src="https://img.shields.io/github/repo-size/nginxleafs/dotfiles" alt="Repository size">
  <img src="https://img.shields.io/badge/github-repo-pink?logo=github">
  <img src="https://img.shields.io/badge/dotfiles-nginxleafs-blue">
</p>

<p align='center'>Niri + Noctalia configuration files</p>

## Installation
  > [!IMPORTANT]
  > Installation script works only on systems that use pacman

  1 - Installation script:
```bash
    git clone https://github.com/nginxleafs/dotfiles.git
    cd dotfiles
    ./install.sh
```

  2 - Manual installation:
    Put ```.tmux.conf``` and ```.config``` to your $HOME dir.

## Voice Assistant

`Super+Alt+V` starts and stops recording. After recording stops, the audio is sent to an OpenAI-compatible API for transcription, and the transcript is then sent to a chat model. The model can use OpenRouter Web Search as a server tool and decides for itself when to search. It uses the fast Exa engine, with up to 3 search queries per answer. Search is billed separately from model tokens. The answer appears in a notification and is copied to the Wayland clipboard.

After installing the dotfiles, create a config file. The script supports local Whisper if your API provider does not offer audio transcription:

```bash
mkdir -p ~/.config/voice-assistant
cp ~/.config/voice-assistant/config.example ~/.config/voice-assistant/config
chmod 600 ~/.config/voice-assistant/config
$EDITOR ~/.config/voice-assistant/config
```

Set `OPENAI_API_KEY`, `OPENAI_BASE_URL`, and the `TRANSCRIPTION_MODEL` and `CHAT_MODEL` models supported by your provider. The config file containing the key is intentionally listed in `.gitignore`. The shortcut is configured in Niri, so reload the Niri configuration after installation.
