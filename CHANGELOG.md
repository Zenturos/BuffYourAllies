# Changelog

## 1.2.0

- Added: the version is shown on login; /bya version shows it any time
- Added: version check via guild and group members who also use BuffYourAllies: a hint appears when someone has a newer version
- Added: players who have your buff in a lower rank than you can give (e.g. Blessing of Might rank 3 from someone else) get the stronger rank

## 1.1.2

- Changed: after a failed cast (e.g. target out of sight) a player is skipped for only 3 seconds instead of 30

## 1.1.1

- Added: /bya fight as an English alternative to /bya combat
- Fixed: pressing during the global cooldown counted as a failed cast and could skip a player for 30 seconds
- Debug: /bya debug now lists every skipped player and the reason when a press finds nobody

## 1.1.0

- Added: buffing in combat (on by default). When a fight starts, the current list is taken over and each press buffs the next player on it
- Added: option "Buff in combat" in /bya config and /bya combat to turn it off
- Fixed: players in range were skipped as "out of range" for ranked buffs (e.g. Blessing of Might)

## 1.0.0 – Initial release

- One-key buffing for players outside your group, found via friendly nameplates
- Supported buffs: Paladin blessings (incl. Auto mode with per-class priorities via /bya config), Priest, Druid, Mage, Warlock and Shaman buffs
- Combos (two buffs on the same player in a row)
- Highest rank the target can receive; players below the minimum level are skipped
- No double buffing, automatic macro, English and German
