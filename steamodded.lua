-- Entry point when loaded by Steamodded. All real work is done through
-- Lovely patches (lovely.toml), so this only checks that they applied.

if not SMODS or not SMODS.current_mod then
  return
end

if not BossTracker then
  error([[


BossTracker is installed incorrectly.

- Make sure Lovely Injector is installed.
- Make sure the mod is not nested (no "Mods/BossTracker/BossTracker" folder).
- If the mod is still in a .zip archive, unzip it.
]])
end

SMODS.Atlas({
  key = "modicon",
  path = "icon.png",
  px = 32,
  py = 32,
})
