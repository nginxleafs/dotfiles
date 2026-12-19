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

## Голосовой ассистент

`Super+Alt+V` запускает/останавливает запись. После остановки аудио отправляется на совместимый с OpenAI API для распознавания, затем транскрипт — чат-модели. OpenRouter Web Search доступен модели через server tool: модель сама решает, когда искать. Используется быстрый Exa engine, до 3 поисковых запросов за ответ; поиск оплачивается отдельно от токенов модели. Ответ показывается через уведомление и копируется в Wayland clipboard.

После установки dotfiles создайте конфиг. Скрипт поддерживает локальный Whisper, если API-провайдер не предоставляет транскрипцию аудио:

```bash
mkdir -p ~/.config/voice-assistant
cp ~/.config/voice-assistant/config.example ~/.config/voice-assistant/config
chmod 600 ~/.config/voice-assistant/config
$EDITOR ~/.config/voice-assistant/config
```

Укажите `OPENAI_API_KEY`, `OPENAI_BASE_URL`, а также модели `TRANSCRIPTION_MODEL` и `CHAT_MODEL`, поддерживаемые вашим провайдером. Конфиг с ключом намеренно добавлен в `.gitignore`. Сочетание настроено в Niri; перечитайте конфигурацию Niri после установки.


