# BossTracker

A small Balatro mod that adds a **Bosses** tab to the Run Info screen, listing every Boss Blind you have defeated in the current run.

![Bosses tab](assets/screenshots/bosses-tab.png)
![Bosses tab hover](assets/screenshots/bosses-tab-hover.png)

## Features

- New **Bosses** tab in Run Info (between Vouchers and Stake)
- Shows each defeated Boss Blind in the order you beat it, labelled with the ante
- Hover a boss chip to see its name and effect
- Saved with your run: quitting and continuing keeps the list; a new run starts fresh
- Lightweight: no config, no extra assets, doesn't change gameplay

## Requirements

- [Lovely Injector](https://github.com/ethangreen-dev/lovely-injector)
- Works with or without [Steamodded](https://github.com/Steamodded/smods)

## Installation

1. Install Lovely Injector if you haven't already.
2. Download the latest release and extract it into your Mods folder so it looks like:
   - Windows: `%AppData%\Balatro\Mods\BossTracker\lovely.toml`
   - macOS: `~/Library/Application Support/Balatro/Mods/BossTracker/lovely.toml`
3. Launch Balatro.

## Usage

During a run, open **Run Info** and select the **Bosses** tab.

## Notes

- Only Boss Blinds you actually beat are listed. Bosses you rerolled or skipped past are not.
- If you beat the same boss more than once (for example in endless mode), it appears once per defeat.
- Runs started before installing the mod will only track bosses beaten after installation.

## License

[MIT](LICENSE)
