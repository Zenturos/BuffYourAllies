-- BuffYourAllies (WoW Forever, Interface 16001)
-- One button (BuffYourAlliesButton) buffs the next suitable ally with the selected buff.
-- Core rule: Does the player have the buff right now? Yes -> skip. No -> buff.
-- Also skipped: members of your party/raid (except yourself), players out of range,
-- dead or offline players. Paladin only: players who already carry a different blessing
-- from you (it would be overwritten otherwise).
-- The button is disabled in combat (Blizzard allows neither target changes nor aura reads there).
-- No combat log needed (blocked for addons on Forever): success is detected via UNIT_SPELLCAST_SUCCEEDED.
-- Language: German texts on a German client (deDE), English everywhere else.

---------------------------------------------------------------- Localization
local IS_DE = (GetLocale() == "deDE")

local L = IS_DE and {
  prefix        = "BuffYourAllies:",
  noMacroSlot   = "Kein Platz für ein charakterspezifisches Makro. Lösche eines und tippe /bya makro.",
  macroCreated  = "Makro \"%s\" angelegt (Makros → Charakterspezifisch). /bya makro legt es auf den Cursor.",
  noSwitchCombat= "Im Kampf kann nicht gewechselt werden.",
  notInCombat   = "Nicht im Kampf.",
  selected      = "Gewählt: %s",
  comboHint     = "Kombi: ein Klick pro Buff, gleicher Spieler nacheinander",
  autoName      = "Auto (Klasse)",
  autoHint1     = "Jede Klasse hat eine Prio-Liste: das Ziel bekommt",
  autoHint2     = "den ersten Segen, den es noch nicht hat.",
  autoHint3     = "Prios einstellen: /bya config",
  cfgTitle      = "BuffYourAllies – Einstellungen",
  cfgClass      = "Paladin-Prio",
  cfgPrio       = "Prio %d",
  cfgHelp       = "Linksklick: nächster Segen · Rechtsklick: vorheriger · „–“ = nicht buffen",
  cfgDefaults   = "Standard",
  cfgReset      = "Prios auf Standard zurückgesetzt.",
  shortMight    = "SdM",
  shortKings    = "SdK",
  shortWisdom   = "SdW",
  clickSelect   = "Klick: auswählen",
  ttLeft        = "Linksklick: nächsten Verbündeten buffen",
  ttWheel       = "Mausrad: Buff wechseln",
  ttDrag        = "Rechtsklick ziehen: Leiste verschieben",
  ttRule        = "Gebufft wird nur, wer den Buff gerade nicht hat.",
  inCombat      = "im Kampf",
  combatOff     = "im Kampf (aus, siehe /bya config)",
  combatNext    = "Kampf: %s (%d/%d)",
  combatDone    = "Kampf: Liste abgearbeitet",
  combatOpt     = "Im Kampf buffen (Liste vom Kampfbeginn)",
  combatToggled = "Im Kampf buffen: %s",
  nobody        = "niemand in Reichweite",
  mineBlocked   = "%d mit deinem Segen (ein Segen pro Paladin)",
  checkNoTarget = "Bitte zuerst einen Spieler als Ziel wählen, dann /bya check.",
  unknownCmd    = "Unbekannt oder nicht gelernt: %s",
  active        = "Aktiv: %s",
  nothing       = "nichts (keine passenden Buffs gelernt)",
  cmdList       = "config, kampf, version, makro, plaketten, hide, show",
  platesOn      = "Freundliche Namensplaketten eingeschaltet, damit Spieler ohne Mouseover erkannt werden. Abschalten: /bya plaketten",
  platesAuto    = "Namensplaketten automatisch einschalten: %s",
  platesOff     = "Plaketten aus (Shift+V)",
  on            = "an",
  rankFmt       = "Rang %d",
  verLoaded     = "%s geladen – /bya zeigt alle Befehle.",
  verNewer      = "Neue Version |cff00ff00%s|r verfügbar (du hast %s). Update über CurseForge oder deinen Addon-Manager.",
  verInfo       = "Deine Version: %s · neueste bei anderen Spielern gesehen: %s",
  verNone       = "noch keine",
  verDev        = "Entwicklerversion",
  off           = "aus",
} or {
  prefix        = "BuffYourAllies:",
  noMacroSlot   = "No free character-specific macro slot. Delete one and type /bya macro.",
  macroCreated  = "Macro \"%s\" created (Macros → Character Specific). /bya macro puts it on your cursor.",
  noSwitchCombat= "Cannot switch buffs in combat.",
  notInCombat   = "Not in combat.",
  selected      = "Selected: %s",
  comboHint     = "Combo: one click per buff, same player in a row",
  autoName      = "Auto (class)",
  autoHint1     = "Every class has a priority list: the target gets",
  autoHint2     = "the first blessing it does not have yet.",
  autoHint3     = "Set priorities: /bya config",
  cfgTitle      = "BuffYourAllies – Settings",
  cfgClass      = "Paladin prio",
  cfgPrio       = "Prio %d",
  cfgHelp       = "Left-click: next blessing · Right-click: previous · \"–\" = don't buff",
  cfgDefaults   = "Defaults",
  cfgReset      = "Priorities reset to defaults.",
  shortMight    = "Might",
  shortKings    = "Kings",
  shortWisdom   = "Wisdom",
  clickSelect   = "Click: select",
  ttLeft        = "Left-click: buff the next ally",
  ttWheel       = "Mouse wheel: switch buff",
  ttDrag        = "Right-click drag: move the bar",
  ttRule        = "Only players who currently lack the buff get buffed.",
  inCombat      = "in combat",
  combatOff     = "in combat (off, see /bya config)",
  combatNext    = "Combat: %s (%d/%d)",
  combatDone    = "Combat: list finished",
  combatOpt     = "Buff in combat (list from the start of the fight)",
  combatToggled = "Buff in combat: %s",
  nobody        = "nobody in range",
  mineBlocked   = "%d with your blessing (one blessing per Paladin)",
  checkNoTarget = "Target a player first, then type /bya check.",
  unknownCmd    = "Unknown or not learned: %s",
  active        = "Active: %s",
  nothing       = "nothing (no supported buffs learned)",
  cmdList       = "config, combat, version, macro, plates, hide, show",
  platesOn      = "Friendly nameplates turned on so players are detected without mouseover. To turn this off: /bya plates",
  platesAuto    = "Turn on nameplates automatically: %s",
  platesOff     = "nameplates off (Shift+V)",
  on            = "on",
  rankFmt       = "Rank %d",
  verLoaded     = "%s loaded – /bya shows all commands.",
  verNewer      = "New version |cff00ff00%s|r available (you have %s). Update via CurseForge or your addon manager.",
  verInfo       = "Your version: %s · newest seen from other players: %s",
  verNone       = "none yet",
  verDev        = "development version",
  off           = "off",
}

---------------------------------------------------------------- Buffs
-- id = single-target buff (rank 1), gid = group version.
-- de/en = fallback names in case a spell ID differs on Forever (gde/gen for the group version).
local BUFFS = {
  kings   = { id = 20217, gid = 25898,
              de = "Segen der Könige",        gde = "Großer Segen der Könige",
              en = "Blessing of Kings",       gen = "Greater Blessing of Kings" },
  might   = { id = 19740, gid = 25782,
              de = "Segen der Macht",         gde = "Großer Segen der Macht",
              en = "Blessing of Might",       gen = "Greater Blessing of Might" },
  wisdom  = { id = 19742, gid = 25894,
              de = "Segen der Weisheit",      gde = "Großer Segen der Weisheit",
              en = "Blessing of Wisdom",      gen = "Greater Blessing of Wisdom" },
  ai      = { id = 1459,  gid = 23028,
              de = "Arkane Intelligenz",      gde = "Arkane Brillanz",
              en = "Arcane Intellect",        gen = "Arcane Brilliance" },
  motw    = { id = 1126,  gid = 21849,
              de = "Mal der Wildnis",         gde = "Gabe der Wildnis",
              en = "Mark of the Wild",        gen = "Gift of the Wild" },
  thorns  = { id = 467,
              de = "Dornen",                  en = "Thorns" },
  fort    = { id = 1243,  gid = 21562,
              de = "Machtwort: Seelenstärke", gde = "Gebet der Seelenstärke",
              en = "Power Word: Fortitude",   gen = "Prayer of Fortitude" },
  spirit  = { id = 14752, gid = 27681,
              de = "Göttlicher Willensgeist", gde = "Gebet der Willenskraft",
              en = "Divine Spirit",           gen = "Prayer of Spirit" },
  shadow  = { id = 976,   gid = 27683,
              de = "Schattenschutz",          gde = "Gebet des Schattenschutzes",
              en = "Shadow Protection",       gen = "Prayer of Shadow Protection" },
  breath  = { id = 5697,
              de = "Unendlicher Atem",        en = "Unending Breath" },
  wbreath = { id = 131,
              de = "Wasseratmung",            en = "Water Breathing" },
  wwalk   = { id = 546,
              de = "Wasserwandeln",           en = "Water Walking" },
}
local PALADIN_BLESSINGS = { "kings", "might", "wisdom" }

-- Ranks per buff: { spell ID, level at which the rank is learned }.
-- Game rule: a rank can be cast on a target whose level is at least (learn level - 10).
-- Casting by name always uses your highest rank, which the game refuses on low-level
-- targets, so the addon picks the highest rank the target can receive.
-- Fixed values (Classic data). The game's own "level learned" is not used: on Forever it can
-- report misleading values. Wrong guesses are corrected by the "too low level" self-correction.
local RANKS = {
  kings   = { { 20217, 20 } },
  might   = { { 19740, 4 }, { 19834, 12 }, { 19835, 22 }, { 19836, 32 }, { 19837, 42 }, { 19838, 52 }, { 25291, 60 } },
  wisdom  = { { 19742, 14 }, { 19850, 24 }, { 19852, 34 }, { 19853, 44 }, { 19854, 54 }, { 25290, 60 } },
  ai      = { { 1459, 1 }, { 1460, 14 }, { 1461, 28 }, { 10156, 42 }, { 10157, 56 } },
  motw    = { { 1126, 1 }, { 5232, 10 }, { 6756, 20 }, { 5234, 30 }, { 8907, 40 }, { 9884, 50 }, { 9885, 60 } },
  thorns  = { { 467, 6 }, { 782, 14 }, { 1075, 24 }, { 8914, 34 }, { 9756, 44 }, { 9910, 54 } },
  fort    = { { 1243, 1 }, { 1244, 12 }, { 1245, 24 }, { 2791, 36 }, { 10937, 48 }, { 10938, 60 } },
  spirit  = { { 14752, 30 }, { 14818, 40 }, { 14819, 50 }, { 27841, 60 } },
  shadow  = { { 976, 30 }, { 10957, 42 }, { 10958, 56 } },
  breath  = { { 5697, 16 } },
  wbreath = { { 131, 22 } },
  wwalk   = { { 546, 28 } },
}
local RANK_LEVEL_GAP = 10

-- Paladin "Auto (class)": blessing priority per target class.
-- The list is checked top to bottom; the target gets the first blessing it does not have yet
-- (from anyone, Greater Blessings included). A Paladin can only give one blessing per target.
-- Warriors and Rogues have no mana, so Wisdom is left out; casters gain nothing from Might.
-- Defaults; your own lists (set with /bya config) are stored account-wide in BuffYourAlliesPrio.
local CLASS_PRIORITY = {
  WARRIOR = { "might", "kings" },
  ROGUE   = { "might", "kings" },
  HUNTER  = { "might", "kings", "wisdom" },
  PALADIN = { "might", "kings", "wisdom" },
  DRUID   = { "wisdom", "kings", "might" },
  SHAMAN  = { "wisdom", "kings", "might" },
  MAGE    = { "wisdom", "kings" },
  PRIEST  = { "wisdom", "kings" },
  WARLOCK = { "wisdom", "kings" },
}
local DEFAULT_PRIORITY = { "kings", "might", "wisdom" }
local CLASS_ORDER = { "WARRIOR", "ROGUE", "HUNTER", "PALADIN", "DRUID", "SHAMAN", "MAGE", "PRIEST", "WARLOCK" }
local PRIO_SLOTS = 3
local PRIO_CHOICES = { "might", "kings", "wisdom", "none" }

-- Effective list for a class: own setting if present, else default. "none" and duplicates removed.
local function GetPriority(class)
  local own = BuffYourAlliesPrio and BuffYourAlliesPrio[class]
  local src = own or CLASS_PRIORITY[class] or DEFAULT_PRIORITY
  local out, seen = {}, {}
  for _, k in ipairs(src) do
    if k ~= "none" and BUFFS[k] and not seen[k] then
      out[#out + 1] = k
      seen[k] = true
    end
  end
  return out
end

-- Choices per class. Several buffs = combo: the same player gets them in a row (one click per buff).
-- key = saved setting, alias = slash command words (German and English).
local PROFILES = {
  PALADIN = {
    { key = "kings",  buffs = { "kings" },  alias = { "sdk", "kings", "bok" } },
    { key = "might",  buffs = { "might" },  alias = { "sdm", "might", "bom" } },
    { key = "wisdom", buffs = { "wisdom" }, alias = { "sdw", "wisdom", "bow" } },
    -- auto: buffs lists what must be learned; the actual blessing is picked per target
    { key = "auto", auto = true, buffs = { "might", "wisdom" }, alias = { "auto", "klasse", "class" } },
  },
  MAGE = {
    { key = "ai", buffs = { "ai" }, alias = { "ai", "int", "intellect" } },
  },
  PRIEST = {
    { key = "fort",   buffs = { "fort" },           alias = { "fort", "seelenstärke", "pwf" } },
    { key = "spirit", buffs = { "spirit" },         alias = { "spirit", "willensgeist", "ds" } },
    { key = "shadow", buffs = { "shadow" },         alias = { "shadow", "schattenschutz", "sp" } },
    { key = "both",   buffs = { "fort", "spirit" }, alias = { "both", "beide", "combo", "kombi" } },
  },
  DRUID = {
    { key = "motw",   buffs = { "motw" },           alias = { "motw", "mdw" } },
    { key = "thorns", buffs = { "thorns" },         alias = { "thorns", "dornen" } },
    { key = "both",   buffs = { "motw", "thorns" }, alias = { "both", "beide", "combo", "kombi" } },
  },
  WARLOCK = {
    { key = "breath", buffs = { "breath" }, alias = { "breath", "atem" } },
  },
  SHAMAN = {
    { key = "waterbreathing", buffs = { "wbreath" },          alias = { "waterbreathing", "wb", "atmung" } },
    { key = "waterwalking",   buffs = { "wwalk" },            alias = { "waterwalking", "ww", "wandeln" } },
    { key = "both",           buffs = { "wbreath", "wwalk" }, alias = { "both", "beide", "combo", "kombi" } },
  },
}

local MACRO_NAME    = "BuffYourAllies"
local MACRO_BODY    = "/click BuffYourAlliesButton Macro"
local SCAN_INTERVAL = 0.2   -- seconds between two scans
local PENDING_TIME  = 2.0   -- lock after a click until the cast has gone through
local FAIL_LOCK_TIME = 3    -- seconds a player is skipped after a failed cast (out of sight etc.)

-- Short lock after each click so the same player is not clicked twice
-- before the new buff is visible on them.
local pending = {}  -- "Name-Realm" -> time
local fails   = {}  -- "Name-Realm" -> failed casts in a row (kept for the "too low level" handling)
-- Self-correction for "Target is too low level": "Name-Realm|buffKey" -> { max = highest rank index
-- still allowed, t = time }. Kept for 15 minutes (the target may level up meanwhile).
local rankCap = {}
local RANK_CAP_TIME = 900
local lastTry       -- { name, buff, rank } of the last click; survives the FAILED event
local last          -- { name, buff, unit, isSelf } of the last click
local sticky        -- name of the last buffed player (combos continue on them)
local profiles, cur = {}, nil
local needMacro, needLayout, needPlates

local function P(msg) print("|cff66ccff" .. L.prefix .. "|r " .. msg) end

local function Matches(p, word)
  if p.key == word then return true end
  for _, a in ipairs(p.alias or {}) do
    if a == word then return true end
  end
  return false
end

---------------------------------------------------------------- Spell helpers
local function SpellName(id)
  if not id then return nil end
  if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
  return GetSpellInfo and (GetSpellInfo(id)) or nil
end
local function SpellIcon(x)
  if not x then return nil end
  if C_Spell and C_Spell.GetSpellTexture then return C_Spell.GetSpellTexture(x) end
  return GetSpellTexture and GetSpellTexture(x) or nil
end
local function PlayerKnows(id)
  if not id then return false end
  if IsPlayerSpell and IsPlayerSpell(id) then return true end
  if C_SpellBook and C_SpellBook.IsSpellKnown and C_SpellBook.IsSpellKnown(id) then return true end
  if IsSpellKnown and IsSpellKnown(id) then return true end
  return false
end

-- Text after the spell name for a rank, e.g. "Rang 3" / "Rank 3".
local function RankText(r)
  if C_Spell and C_Spell.GetSpellSubtext then
    local ok, t = pcall(C_Spell.GetSpellSubtext, r.id)
    if ok and type(t) == "string" and t ~= "" then return t end
  end
  return L.rankFmt:format(r.index)
end

-- Find a spell in the player's own spellbook by name: returns spellID, exact name.
-- This is the spell that is actually cast (Forever may use other IDs than Classic,
-- e.g. for Blessing of Kings, which is no longer a talent there).
local function FindInSpellbook(names)
  if not (C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines and C_SpellBook.GetSpellBookItemInfo) then
    return nil
  end
  local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
  local ok, id, nm = pcall(function()
    for i = 1, C_SpellBook.GetNumSpellBookSkillLines() do
      local line = C_SpellBook.GetSpellBookSkillLineInfo(i)
      if line and line.itemIndexOffset and line.numSpellBookItems then
        for j = line.itemIndexOffset + 1, line.itemIndexOffset + line.numSpellBookItems do
          local info = C_SpellBook.GetSpellBookItemInfo(j, bank)
          if info and info.name and names[info.name] and info.spellID then
            return info.spellID, info.name
          end
        end
      end
    end
  end)
  if ok then return id, nm end
  return nil
end

local function ResolveBuffs()
  for key, b in pairs(BUFFS) do
    b.key   = key
    b.name  = SpellName(b.id) or (IS_DE and b.de or b.en)
    b.gname = b.gid and (SpellName(b.gid) or (IS_DE and b.gde or b.gen)) or nil
    -- known? by ID first, then by name (in case Forever uses its own spell IDs)
    local known = PlayerKnows(b.id)
    if not known and C_Spell and C_Spell.GetSpellInfo then
      local ok, info = pcall(C_Spell.GetSpellInfo, b.name)
      if ok and info and info.spellID then known = PlayerKnows(info.spellID) end
    end
    -- learned ranks, lowest first: { id, level, index }.
    -- If a higher rank is known, all lower ranks count as known too (some clients only
    -- report the highest rank as learned).
    b.ranks = {}
    local list, highest = RANKS[key] or {}, 0
    for i, r in ipairs(list) do
      if PlayerKnows(r[1]) then highest = i end
    end
    for i = 1, highest do
      local r = list[i]
      b.ranks[#b.ranks + 1] = { id = r[1], level = r[2], index = i }
    end
    if #b.ranks > 0 then known = true end
    -- the spell as it is in the spellbook (exact name and ID used for casting and range)
    local bookID, bookName = FindInSpellbook({ [b.name] = true, [b.de] = true, [b.en] = true })
    b.bookID = bookID
    if bookName then b.name = bookName; known = true end
    b.known = known
    b.icon  = SpellIcon(b.id) or SpellIcon(b.name) or 134400
  end
end

---------------------------------------------------------------- Checks
local function HasAura(unit, name, filter)
  if not name then return false end
  if C_UnitAuras and C_UnitAuras.GetAuraDataBySpellName then
    return C_UnitAuras.GetAuraDataBySpellName(unit, name, filter) ~= nil
  end
  return AuraUtil and AuraUtil.FindAuraByName(name, unit, filter) ~= nil
end

-- One range question to the game: true = in range, false = out of range, nil = cannot tell.
local function AskRange(spell, unit)
  if spell == nil then return nil end
  local f = (C_Spell and C_Spell.IsSpellInRange) or IsSpellInRange
  if not f then return nil end
  local ok, r = pcall(f, spell, unit)
  if not ok or r == nil then return nil end
  return r == true or r == 1
end

-- Range is asked three ways, because Forever answers differently depending on what is asked:
-- by name (works for most buffs), by the ID of your highest rank, and by the spellbook ID
-- (needed for Blessing of Kings; for ranked buffs it can be rank 1 and wrongly say "out of range").
-- Any "in range" wins; otherwise any "out of range"; otherwise nil (the game cannot tell).
local function RangeDetail(b, unit)
  local top = b.ranks and b.ranks[#b.ranks] and b.ranks[#b.ranks].id or nil
  return AskRange(b.name, unit), AskRange(top, unit), AskRange(b.bookID, unit)
end

local function RangeRaw(b, unit)
  local a, c, d = RangeDetail(b, unit)
  if a == true or c == true or d == true then return true end
  if a == false or c == false or d == false then return false end
  return nil
end

local function InRange(b, unit)
  local r = RangeRaw(b, unit)
  if r == nil then
    -- the game cannot tell: allow it (nameplates only show nearby players anyway);
    -- the game itself refuses the cast if the player is really too far away
    return true
  end
  return r == true or r == 1
end

-- Does the unit carry any blessing (normal or greater) cast by me?
local function HasMyBlessing(unit)
  for _, k in ipairs(PALADIN_BLESSINGS) do
    local b = BUFFS[k]
    if HasAura(unit, b.name, "HELPFUL|PLAYER") or HasAura(unit, b.gname, "HELPFUL|PLAYER") then
      return true
    end
  end
  return false
end

local function BasicOK(unit)
  if not UnitExists(unit) or UnitIsDeadOrGhost(unit) then return false end
  if UnitIsUnit(unit, "player") then return true end   -- yourself is always allowed
  return UnitIsPlayer(unit)
     and UnitCanAssist("player", unit)
     and UnitIsConnected(unit)
     and not UnitInParty(unit) and not UnitInRaid(unit)
end

-- Highest rank of b the unit can receive.
-- Returns ok, rank: ok=false -> the unit is too low for every rank;
-- rank=nil -> rank data unknown, cast by name (highest rank).
-- Minimum target level for a buff at all: rank 1 spell level - 10.
local function MinLevel(b)
  local r1 = b.ranks and b.ranks[1]
  local lvl1 = r1 and r1.level or (RANKS[b.key] and RANKS[b.key][1] and RANKS[b.key][1][2]) or 1
  return math.max(1, lvl1 - RANK_LEVEL_GAP)
end

local function PickRank(b, unit)
  -- learned from an earlier "Target is too low level" on this player
  local cap = rankCap[(GetUnitName(unit, true) or "") .. "|" .. b.key]
  local maxIdx = math.huge
  if cap and time() - cap.t < RANK_CAP_TIME then maxIdx = cap.max end
  local lvl = UnitLevel(unit)
  local unknownLvl = type(lvl) ~= "number" or lvl <= 0      -- "??": level not visible

  -- below the minimum level: never offer the player (keeps the list from getting stuck)
  if maxIdx < 1 then return false, nil end
  if not unknownLvl and lvl < MinLevel(b) then return false, nil end

  -- no rank data (e.g. different spell IDs on Forever): cast by name
  if not b.ranks or #b.ranks == 0 then return true, nil end
  for i = #b.ranks, 1, -1 do
    local r = b.ranks[i]
    if r.index <= maxIdx and (unknownLvl or r.level - RANK_LEVEL_GAP <= lvl) then
      return true, r
    end
  end
  return false, nil
end

-- Rank index (1, 2, …) of a buff the unit already has, from the aura's spell ID.
-- Returns has, index:  has=false -> buff missing;  has=true, index=nil -> present but the rank is
-- unknown or it is the group version (treated as "already buffed").
local function BuffState(unit, k)
  local b = BUFFS[k]
  if HasAura(unit, b.gname, "HELPFUL") then return true, nil end   -- group version: never replaced
  if not (C_UnitAuras and C_UnitAuras.GetAuraDataBySpellName) then
    return HasAura(unit, b.name, "HELPFUL"), nil
  end
  local ok, data = pcall(C_UnitAuras.GetAuraDataBySpellName, unit, b.name, "HELPFUL")
  if not ok or not data then return false, nil end
  local okId, id = pcall(function() return data.spellId end)
  if okId and id then
    for i, r in ipairs(RANKS[k] or {}) do
      if r[1] == id then return true, i end
    end
  end
  return true, nil
end

-- Should buff k be cast on the unit? Missing -> yes. Present in a lower rank than the best rank
-- we can give -> yes (upgrade). Present in an equal/higher or unknown rank -> no.
-- Returns need, rank, why  (why: "low" = too low for every rank, "has" = already buffed)
local function Evaluate(unit, k)
  local b = BUFFS[k]
  local has, idx = BuffState(unit, k)
  if has and not idx then return false, nil, "has" end
  local ok, rank = PickRank(b, unit)
  if not ok then return false, nil, has and "has" or "low" end
  if has and not (rank and rank.index > idx) then return false, nil, "has" end
  return true, rank, has and "upgrade" or nil
end

-- Which buff of the current choice does this player still need? (nil = none)
-- Returns buff, rank.
local function NeededBuff(unit, name, now)
  -- returns buff, rank   or   nil, nil, reason ("pending", "mine", "has", "low", "range")
  if pending[name] and pending[name] > now then return nil, nil, "pending" end
  local isSelf = UnitIsUnit(unit, "player")
  local isPaladin = (select(2, UnitClass("player")) == "PALADIN")
  if isPaladin and HasMyBlessing(unit) then return nil, nil, "mine" end

  local why = "has"
  -- auto: the class list in order; otherwise the buffs of the choice (combos: one after another).
  -- A buff counts as needed when it is missing or present in a lower rank than we can give.
  local list = cur.auto and GetPriority(select(2, UnitClass(unit))) or cur.buffs
  for _, k in ipairs(list) do
    local b = BUFFS[k]
    if b.known then
      local need, rank, w = Evaluate(unit, k)
      if need then
        if isSelf or InRange(b, unit) then return b, rank, w end   -- w = "upgrade" or nil
        return nil, nil, "range"   -- out of range: ignore
      end
      if w == "low" then why = "low" end
    end
  end
  return nil, nil, why
end

-- Does the unit have buff k (from anyone, group version included)?
local function HasBuff(unit, k)
  local b = BUFFS[k]
  return HasAura(unit, b.name, "HELPFUL") or HasAura(unit, b.gname, "HELPFUL")
end

local scanUnits = { "player", "target", "mouseover", "focus" }
for i = 1, 40 do scanUnits[#scanUnits + 1] = "nameplate" .. i end

-- Returns (unit, buff, count, rank, mineCount, all). Combos: the last buffed player has priority.
-- "all" lists every player and buff that is needed right now ({ name, buff, rank, isSelf });
-- it becomes the combat list when a fight starts.
local function Scan()
  if not cur then return nil, nil, 0, nil, 0, {}, {} end
  local now, seen = GetTime(), {}
  local bestU, bestB, bestR, count = nil, nil, nil, 0
  local mineCount, all, skipped = 0, {}, {}
  for _, unit in ipairs(scanUnits) do
    if BasicOK(unit) then
      local name = GetUnitName(unit, true)
      if name and not seen[name] then
        seen[name] = true
        local b, r, why = NeededBuff(unit, name, now)
        if why == "mine" then mineCount = mineCount + 1 end
        if not b then
          local extra = ""
          if why == "pending" and pending[name] then
            extra = (" %.0fs"):format(pending[name] - now)
          end
          skipped[#skipped + 1] = ("%s(%s)=%s%s"):format(name, unit, tostring(why), extra)
        end
        if b then
          count = count + 1
          if name == sticky or not bestU then
            bestU, bestB, bestR = unit, b, r
          end
          local isSelf = UnitIsUnit(unit, "player")
          all[#all + 1] = { name = name, buff = b, rank = r, isSelf = isSelf }
          -- combos: the later buffs of the combo the player still needs
          if not cur.auto and #cur.buffs > 1 then
            local after = false
            for _, k in ipairs(cur.buffs) do
              if after and not HasBuff(unit, k) then
                local ok, r2 = PickRank(BUFFS[k], unit)
                if ok then all[#all + 1] = { name = name, buff = BUFFS[k], rank = r2, isSelf = isSelf } end
              end
              if BUFFS[k] == b then after = true end
            end
          end
        end
      end
    end
  end
  return bestU, bestB, count, bestR, mineCount, all, skipped
end

---------------------------------------------------------------- Bar
local bar = CreateFrame("Frame", "BuffYourAlliesBar", UIParent)
bar:SetSize(40, 40)
bar:SetPoint("CENTER", 0, -150)
bar:SetMovable(true)
bar:SetClampedToScreen(true)

local btn = CreateFrame("Button", "BuffYourAlliesButton", bar, "SecureActionButtonTemplate")
btn:SetSize(40, 40)
btn:SetPoint("LEFT")
btn:RegisterForClicks("AnyUp", "AnyDown")
btn:RegisterForDrag("RightButton")
btn:EnableMouseWheel(true)

btn.icon = btn:CreateTexture(nil, "ARTWORK")
btn.icon:SetAllPoints()
btn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
btn:SetPushedTexture("Interface\\Buttons\\UI-Quickslot-Depress")

btn.label = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
btn.label:SetPoint("TOPLEFT", btn, "BOTTOMLEFT", 0, -2)
btn.label:SetJustifyH("LEFT")

local selectors = {}

-- Unit tokens that can be used directly as a spell target. Nameplate tokens
-- ("nameplate3") are not accepted as a cast target on Forever, so players found
-- via nameplates are cast on through a small macro that targets them by name.
local DIRECT_UNITS = { player = true, target = true, mouseover = true, focus = true }

-- Highest rank (or no rank data): plain name, exactly like casting from the spellbook.
-- Lower rank for a low-level target: "Name(Rank N)", which Forever accepts.
local function SpellText(buff, rank)
  if rank and buff.ranks and rank ~= buff.ranks[#buff.ranks] then
    return ("%s(%s)"):format(buff.name, RankText(rank))
  end
  return buff.name
end

local function Apply(unit, buff, rank)
  if InCombatLockdown() then return end
  btn:SetAttribute("unit", nil)
  btn:SetAttribute("spell", nil)
  btn:SetAttribute("macrotext", nil)
  if not (unit and buff) then
    btn:SetAttribute("type", nil)   -- no target: a click does nothing
    return
  end
  local spell = SpellText(buff, rank)
  if DIRECT_UNITS[unit] then
    btn:SetAttribute("type", "spell")
    btn:SetAttribute("spell", spell)
    btn:SetAttribute("unit", unit)
  else
    -- target by name, cast, then restore the previous target (or clear it if there was none)
    local name = GetUnitName(unit, true)
    local restore = UnitExists("target") and "/targetlasttarget" or "/cleartarget"
    btn:SetAttribute("type", "macro")
    btn:SetAttribute("macrotext", ("/targetexact %s\n/cast %s\n%s"):format(name, spell, restore))
  end
end

---------------------------------------------------------------- Buffing in combat
-- In combat an addon may neither pick new targets nor read other players' buffs.
-- So when a fight starts, the current list (you first, then everyone who lacked the buff a
-- moment ago) is written into the button as ready-made macros. A secure snippet then runs
-- one macro per press, in order. Nothing is re-checked during the fight (range, new buffs);
-- the game simply refuses a cast that is not possible, and the next press moves on.
local MAX_COMBAT_LIST = 25
local combatAll   = {}   -- latest out-of-combat candidate list (from Scan)
local combatNames = {}   -- labels of the armed combat list, for the text under the button
local secureReady = false

local COMBAT_SNIPPET = [[
  if not self:GetAttribute("byaCombat") then return end           -- out of combat: normal behaviour
  if button == "RightButton" or (button == "LeftButton" and not down) then return false end
  local i = self:GetAttribute("byaIndex") or 1
  if i > (self:GetAttribute("byaCount") or 0) then return false end -- list finished
  self:SetAttribute("type", "macro")
  self:SetAttribute("macrotext", self:GetAttribute("byaText" .. i))
  self:SetAttribute("byaIndex", i + 1)
]]

local function SetupSecure()
  if secureReady or InCombatLockdown() then return end
  local header = CreateFrame("Frame", "BuffYourAlliesSecureHeader", UIParent, "SecureHandlerBaseTemplate")
  header:WrapScript(btn, "OnClick", COMBAT_SNIPPET)
  secureReady = true
end

local function CombatEnabled()
  return BuffYourAlliesDB and BuffYourAlliesDB.combatBuff ~= false
end

-- Called on PLAYER_REGEN_DISABLED, the last moment before the combat lockdown.
local function ArmCombatList()
  for i = 1, (btn:GetAttribute("byaCount") or 0) do btn:SetAttribute("byaText" .. i, nil) end
  wipe(combatNames)
  btn:SetAttribute("unit", nil)
  btn:SetAttribute("spell", nil)
  btn:SetAttribute("macrotext", nil)
  btn:SetAttribute("type", nil)
  btn:SetAttribute("byaCount", 0)
  btn:SetAttribute("byaIndex", 1)
  if not (CombatEnabled() and secureReady and cur) then
    btn:SetAttribute("byaCombat", nil)
    return
  end
  local restore = UnitExists("target") and "/targetlasttarget" or "/cleartarget"
  local multi = #cur.buffs > 1
  local n = 0
  for _, c in ipairs(combatAll) do
    if n >= MAX_COMBAT_LIST then break end
    n = n + 1
    local spell = SpellText(c.buff, c.rank)
    local text = c.isSelf and ("/cast [@player] " .. spell)
                 or ("/targetexact %s\n/cast %s\n%s"):format(c.name, spell, restore)
    btn:SetAttribute("byaText" .. n, text)
    combatNames[n] = (c.isSelf and UnitName("player") or c.name) .. (multi and (" – " .. c.buff.name) or "")
  end
  btn:SetAttribute("byaCount", n)
  btn:SetAttribute("byaCombat", true)
end

local function DisarmCombatList()
  if InCombatLockdown() then return end
  btn:SetAttribute("byaCombat", nil)
  for i = 1, (btn:GetAttribute("byaCount") or 0) do btn:SetAttribute("byaText" .. i, nil) end
  btn:SetAttribute("byaCount", 0)
  wipe(combatNames)
end

local function ProfileIcon(p) return BUFFS[p.buffs[1]].icon end
local function ProfileName(p)
  if p.auto then return L.autoName end
  local t = {}
  for _, k in ipairs(p.buffs) do t[#t + 1] = BUFFS[k].name end
  return table.concat(t, " + ")
end

local function UpdateMacroIcon()
  if InCombatLockdown() or not cur then return end
  local idx = GetMacroIndexByName(MACRO_NAME)
  if idx and idx > 0 then EditMacro(idx, MACRO_NAME, ProfileIcon(cur), MACRO_BODY) end
end

---------------------------------------------------------------- Friendly nameplates
-- Addons cannot list nearby players. Outside your group they only see target, focus,
-- mouseover and nameplates. Friendly player nameplates are therefore required to find
-- allies without mouseover. The addon turns them on (out of combat) unless disabled.
local function GetCV(name)
  if C_CVar and C_CVar.GetCVar then return C_CVar.GetCVar(name) end
  return GetCVar and GetCVar(name)
end
local function SetCV(name, value)
  if C_CVar and C_CVar.SetCVar then return C_CVar.SetCVar(name, value) end
  return SetCVar and SetCVar(name, value)
end
-- Console variables that show friendly player nameplates. Older clients use the first one;
-- newer ones may split players and NPCs. Only variables that exist on this client are touched.
local PLATE_CVARS = { "nameplateShowFriends", "nameplateShowFriendlyPlayers" }

local function ExistingPlateCVars()
  local t = {}
  for _, n in ipairs(PLATE_CVARS) do
    if GetCV(n) ~= nil then t[#t + 1] = n end
  end
  return t
end

local function FriendlyPlatesShown()
  local list = ExistingPlateCVars()
  if #list == 0 then return true end   -- unknown client: assume shown, no warning
  for _, n in ipairs(list) do
    if GetCV(n) ~= "1" then return false end
  end
  return true
end

local function EnsureFriendlyPlates()
  if BuffYourAlliesDB.autoPlates == false then return end
  if InCombatLockdown() then needPlates = true return end
  needPlates = false
  if FriendlyPlatesShown() then return end
  BuffYourAlliesDB.platesBackup = BuffYourAlliesDB.platesBackup or {}
  for _, n in ipairs(ExistingPlateCVars()) do
    if GetCV(n) ~= "1" then
      BuffYourAlliesDB.platesBackup[n] = GetCV(n)
      SetCV(n, "1")
    end
  end
  P(L.platesOn)
end

local function TogglePlatesOption()
  if InCombatLockdown() then P(L.notInCombat) return end
  if BuffYourAlliesDB.autoPlates == false then
    BuffYourAlliesDB.autoPlates = true
    EnsureFriendlyPlates()
  else
    BuffYourAlliesDB.autoPlates = false
    -- restore the player's previous settings if the addon had changed them
    if type(BuffYourAlliesDB.platesBackup) == "table" then
      for n, v in pairs(BuffYourAlliesDB.platesBackup) do SetCV(n, v) end
    end
    BuffYourAlliesDB.platesBackup = nil
  end
  P(L.platesAuto:format(BuffYourAlliesDB.autoPlates == false and L.off or L.on))
end

local function EnsureMacro()
  if InCombatLockdown() then needMacro = true return end
  needMacro = false
  if #profiles == 0 then return end
  local idx = GetMacroIndexByName(MACRO_NAME)
  if idx and idx > 0 then UpdateMacroIcon() return end
  local _, numChar = GetNumMacros()
  if numChar >= (MAX_CHARACTER_MACROS or 18) then
    P(L.noMacroSlot)
    return
  end
  CreateMacro(MACRO_NAME, cur and ProfileIcon(cur) or 134400, MACRO_BODY, true)
  P(L.macroCreated:format(MACRO_NAME))
end

local function RefreshSelectors()
  for _, s in ipairs(selectors) do
    local on = (s.profile == cur)
    s:SetChecked(on)
    s.icon1:SetDesaturated(not on); s.icon1:SetAlpha(on and 1 or 0.6)
    s.icon2:SetDesaturated(not on); s.icon2:SetAlpha(on and 1 or 0.6)
  end
  if cur then btn.icon:SetTexture(ProfileIcon(cur)) end
end

local function Select(p, silent)
  if not p then return end
  if InCombatLockdown() then P(L.noSwitchCombat) return end
  cur = p
  sticky = nil
  BuffYourAlliesDB.selected = p.key
  Apply(nil)
  RefreshSelectors()
  UpdateMacroIcon()
  if not silent then P(L.selected:format(ProfileName(p))) end
end

-- Only offer choices whose buffs are all learned.
local function BuildProfiles()
  wipe(profiles)
  local class = select(2, UnitClass("player"))
  for _, p in ipairs(PROFILES[class] or {}) do
    local ok = true
    for _, k in ipairs(p.buffs) do
      if not BUFFS[k].known then ok = false end
    end
    if ok then profiles[#profiles + 1] = p end
  end
end

local function Layout()
  if InCombatLockdown() then needLayout = true return end
  needLayout = false
  ResolveBuffs()
  BuildProfiles()
  for _, s in ipairs(selectors) do s:Hide() end

  for i, p in ipairs(profiles) do
    local s = selectors[i]
    if not s then
      s = CreateFrame("CheckButton", nil, bar)
      s:SetSize(26, 26)
      s.icon1 = s:CreateTexture(nil, "ARTWORK")
      s.icon2 = s:CreateTexture(nil, "ARTWORK")
      s:SetCheckedTexture("Interface\\Buttons\\CheckButtonHilight")
      s:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
      s:SetScript("OnClick", function(self) Select(self.profile) end)
      s:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine(ProfileName(self.profile))
        if self.profile.auto then
          GameTooltip:AddLine(L.autoHint1, 1, 1, 1)
          GameTooltip:AddLine(L.autoHint2, 1, 1, 1)
          GameTooltip:AddLine(L.autoHint3, 1, 1, 1)
        elseif #self.profile.buffs > 1 then
          GameTooltip:AddLine(L.comboHint, 1, 1, 1)
        end
        GameTooltip:AddLine(L.clickSelect, 0.4, 0.8, 1)
        GameTooltip:Show()
      end)
      s:SetScript("OnLeave", function() GameTooltip:Hide() end)
      selectors[i] = s
    end
    s.profile = p
    -- combo: two half icons side by side, otherwise one full icon
    s.icon1:ClearAllPoints(); s.icon2:ClearAllPoints()
    s.icon1:SetTexture(BUFFS[p.buffs[1]].icon)
    if p.buffs[2] then
      s.icon1:SetPoint("TOPLEFT"); s.icon1:SetPoint("BOTTOMRIGHT", s, "BOTTOM")
      s.icon1:SetTexCoord(0, 0.5, 0, 1)
      s.icon2:SetTexture(BUFFS[p.buffs[2]].icon)
      s.icon2:SetPoint("TOPLEFT", s, "TOP"); s.icon2:SetPoint("BOTTOMRIGHT")
      s.icon2:SetTexCoord(0.5, 1, 0, 1)
      s.icon2:Show()
    else
      s.icon1:SetAllPoints(); s.icon1:SetTexCoord(0, 1, 0, 1)
      s.icon2:Hide()
    end
    s:ClearAllPoints()
    s:SetPoint("LEFT", btn, "RIGHT", 4 + (i - 1) * 28, 0)
    s:Show()
  end
  bar:SetWidth(40 + 4 + #profiles * 28)

  -- restore the saved choice (older versions saved German keys, aliases cover those)
  local want
  local saved = BuffYourAlliesDB.selected
  for _, p in ipairs(profiles) do
    if saved and Matches(p, saved) then want = p end
  end
  want = want or profiles[1]
  if want then Select(want, true) else cur = nil; Apply(nil) end
  bar:SetShown(#profiles > 0 and not BuffYourAlliesDB.hidden)
  RefreshSelectors()
end

-- Is the spell still on cooldown (e.g. the global cooldown after the last buff)?
-- A press during the cooldown is refused by the game; that must not count as a failed cast,
-- otherwise quick presses would briefly lock the next player.
local function OnCooldown(b)
  local spell = b.bookID or b.name
  if C_Spell and C_Spell.GetSpellCooldown then
    local ok, cd = pcall(C_Spell.GetSpellCooldown, spell)
    if ok and type(cd) == "table" and cd.startTime and cd.duration then
      local okc, busy = pcall(function()
        return cd.duration > 0 and (cd.startTime + cd.duration - GetTime()) > 0.05
      end)
      return okc and busy or false
    end
  elseif GetSpellCooldown then
    local ok, start, dur = pcall(GetSpellCooldown, b.name)
    if ok and start and dur then return dur > 0 and (start + dur - GetTime()) > 0.05 end
  end
  return false
end

-- Mouse left-click only counts on press, right-click never, the macro (/click … Macro) always.
btn:SetScript("PreClick", function(_, button, down)
  if InCombatLockdown() then return end
  if button == "RightButton" or (button == "LeftButton" and down == false) then
    Apply(nil)
    return
  end
  local unit, buff, _, rank, _, _, skipped = Scan()
  Apply(unit, buff, rank)
  if BuffYourAlliesDB.debug and not unit then
    P("debug: no target. skipped: " .. ((skipped and #skipped > 0) and table.concat(skipped, ", ") or "nobody visible"))
  end
  if BuffYourAlliesDB.debug then
    P(("debug: button=%s down=%s unit=%s name=%s type=%s spell=%s macro=%s"):format(
      tostring(button), tostring(down), tostring(unit), tostring(unit and GetUnitName(unit, true)),
      tostring(btn:GetAttribute("type")), tostring(btn:GetAttribute("spell")),
      tostring(btn:GetAttribute("macrotext")):gsub("\n", " | ")))
  end
  if unit then
    if OnCooldown(buff) then
      -- the game will refuse this press (cooldown): don't lock or count it as a failure
      last, lastTry = nil, nil
      if BuffYourAlliesDB.debug then P("debug: still on cooldown, press ignored for the fail count") end
      return
    end
    local name = GetUnitName(unit, true)
    last = { name = name, buff = buff, unit = unit, isSelf = UnitIsUnit(unit, "player") }
    lastTry = { name = name, buff = buff, rank = rank }
    pending[name] = GetTime() + PENDING_TIME
  end
end)

btn:SetScript("OnDragStart", function()
  if not InCombatLockdown() then bar:StartMoving() end
end)
btn:SetScript("OnDragStop", function()
  bar:StopMovingOrSizing()
  local p, _, rp, x, y = bar:GetPoint()
  BuffYourAlliesDB.pos = { p, rp, x, y }
end)

btn:SetScript("OnMouseWheel", function(_, delta)
  if #profiles == 0 then return end
  local idx = 1
  for i, p in ipairs(profiles) do if p == cur then idx = i end end
  idx = ((idx - 1 - delta) % #profiles) + 1
  Select(profiles[idx], true)
end)

btn:SetScript("OnEnter", function(self)
  GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
  GameTooltip:AddLine("BuffYourAllies" .. (cur and (": " .. ProfileName(cur)) or ""))
  GameTooltip:AddLine(L.ttLeft, 1, 1, 1)
  GameTooltip:AddLine(L.ttWheel, 1, 1, 1)
  GameTooltip:AddLine(L.ttDrag, 1, 1, 1)
  GameTooltip:AddLine(L.ttRule, 0.6, 0.6, 0.6)
  GameTooltip:Show()
end)
btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

-- Continuous scan: shows the next target and keeps the button armed.
local acc = 0
btn:SetScript("OnUpdate", function(_, elapsed)
  acc = acc + elapsed
  if acc < SCAN_INTERVAL then return end
  acc = 0
  if not cur then return end
  if InCombatLockdown() then
    if btn:GetAttribute("byaCombat") then
      local i, n = btn:GetAttribute("byaIndex") or 1, btn:GetAttribute("byaCount") or 0
      if i <= n then
        btn.label:SetText("|cffff9933" .. L.combatNext:format(combatNames[i] or "?", i, n) .. "|r")
        btn.icon:SetDesaturated(false)
      else
        btn.label:SetText("|cff888888" .. L.combatDone .. "|r")
        btn.icon:SetDesaturated(true)
      end
    else
      btn.label:SetText("|cffff5555" .. (CombatEnabled() and L.inCombat or L.combatOff) .. "|r")
      btn.icon:SetDesaturated(true)
    end
    return
  end
  local unit, buff, count, rank, mineCount, all = Scan()
  combatAll = all or {}
  if unit then
    local extra = count > 1 and (" |cffaaaaaa(+" .. (count - 1) .. ")|r") or ""
    local which = (#cur.buffs > 1) and (" |cff88ccff" .. buff.name .. "|r") or ""
    -- show the rank when a lower one is used for a low-level target
    local lower = rank and buff.ranks[#buff.ranks] ~= rank
    local rtxt = lower and (" |cffffcc00(" .. RankText(rank) .. ")|r") or ""
    btn.label:SetText(UnitName(unit) .. which .. rtxt .. extra)
    btn.icon:SetTexture(buff.icon)
    btn.icon:SetDesaturated(false)
  else
    if FriendlyPlatesShown() then
      if mineCount and mineCount > 0 and not cur.auto then
        btn.label:SetText("|cffffaa00" .. L.mineBlocked:format(mineCount) .. "|r")
      else
        btn.label:SetText("|cff888888" .. L.nobody .. "|r")
      end
    else
      btn.label:SetText("|cffffaa00" .. L.platesOff .. "|r")
    end
    btn.icon:SetTexture(ProfileIcon(cur))
    btn.icon:SetDesaturated(true)
  end
  Apply(unit, buff, rank)
end)

---------------------------------------------------------------- Version check
-- Addons have no internet access, so CurseForge cannot be asked directly. Instead every copy
-- of BuffYourAllies shares its version number invisibly (addon messages) with guild and group
-- members who also use it. If one of them has a newer version, you get a hint (once per session).
local VERSION_PREFIX = "BuffYourAllies"
local versionNotified, newestSeen = false, nil
local lastSent, lastReply = {}, {}

local function MyVersion()
  local f = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
  local v = f and f("BuffYourAllies", "Version") or nil
  if not v or v == "" or v:find("@") then return nil end   -- "@project-version@" = dev copy
  return v
end

-- "v1.2.3" -> { 1, 2, 3 }
local function ParseVersion(v)
  if type(v) ~= "string" then return nil end
  local a, b, c = v:match("(%d+)%.(%d+)%.?(%d*)")
  if not a then return nil end
  return { tonumber(a), tonumber(b), tonumber(c) or 0 }
end

local function IsNewer(x, y)   -- is version string x newer than y?
  local a, b = ParseVersion(x), ParseVersion(y)
  if not a or not b then return false end
  for i = 1, 3 do
    if a[i] ~= b[i] then return a[i] > b[i] end
  end
  return false
end

local function SendVersion(chatType, target)
  local mine = MyVersion()
  if not mine or not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return end
  if IsInInstance and IsInInstance() then return end   -- Forever blocks addon messages in instances
  local key = chatType .. (target or "")
  if lastSent[key] and GetTime() - lastSent[key] < 60 then return end
  lastSent[key] = GetTime()
  pcall(C_ChatInfo.SendAddonMessage, VERSION_PREFIX, "V:" .. mine, chatType, target)
end

local function BroadcastVersion()
  if IsInGuild and IsInGuild() then SendVersion("GUILD") end
  if IsInRaid and IsInRaid() then SendVersion("RAID")
  elseif IsInGroup and IsInGroup() then SendVersion("PARTY") end
end

local function OnVersionMessage(text, sender)
  local theirs = type(text) == "string" and text:match("^V:(.+)$")
  if not theirs then return end
  local mine = MyVersion()
  if not newestSeen or IsNewer(theirs, newestSeen) then newestSeen = theirs end
  if mine and IsNewer(theirs, mine) and not versionNotified then
    versionNotified = true
    P(L.verNewer:format(theirs, mine))
  elseif mine and IsNewer(mine, theirs) and sender then
    -- they are behind: tell them our version (at most every 5 minutes per player)
    if not lastReply[sender] or GetTime() - lastReply[sender] > 300 then
      lastReply[sender] = GetTime()
      SendVersion("WHISPER", sender)
    end
  end
end

---------------------------------------------------------------- Events
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("SPELLS_CHANGED")
ev:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")
ev:RegisterUnitEvent("UNIT_SPELLCAST_FAILED", "player")
ev:RegisterUnitEvent("UNIT_SPELLCAST_INTERRUPTED", "player")
ev:RegisterEvent("UI_ERROR_MESSAGE")
ev:RegisterEvent("CHAT_MSG_ADDON")
ev:RegisterEvent("GROUP_ROSTER_UPDATE")

local loggedIn = false

local function MatchesLast(spellID)
  if not last or not spellID or InCombatLockdown() then return false end
  local ok, n = pcall(SpellName, spellID)
  return ok and n == last.buff.name
end

ev:SetScript("OnEvent", function(_, event, ...)
  if event == "PLAYER_LOGIN" then
    loggedIn = true
    BuffYourAlliesDB = BuffYourAlliesDB or {}
    BuffYourAlliesPrio = BuffYourAlliesPrio or {}   -- account-wide Paladin priorities
    BuffYourAlliesDB.done = nil   -- remove the memory list of older versions
    local pos = BuffYourAlliesDB.pos
    if pos then
      bar:ClearAllPoints()
      bar:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
    end
    SetupSecure()
    Layout()
    EnsureMacro()
    EnsureFriendlyPlates()
    -- version: show it and share it with guild/group a little later
    P(L.verLoaded:format(MyVersion() or L.verDev))
    if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
      C_ChatInfo.RegisterAddonMessagePrefix(VERSION_PREFIX)
    end
    if C_Timer and C_Timer.After then C_Timer.After(15, BroadcastVersion) end

  elseif event == "CHAT_MSG_ADDON" then
    local prefix, text, _, sender = ...
    if prefix == VERSION_PREFIX then OnVersionMessage(text, sender) end

  elseif event == "GROUP_ROSTER_UPDATE" then
    BroadcastVersion()

  elseif event == "SPELLS_CHANGED" then
    if loggedIn then Layout() end

  elseif event == "PLAYER_REGEN_DISABLED" then
    -- last chance before the combat lockdown: arm the combat list (or disarm the button)
    ArmCombatList()

  elseif event == "PLAYER_REGEN_ENABLED" then
    DisarmCombatList()
    SetupSecure()
    if needLayout then Layout() end
    if needMacro then EnsureMacro() end
    if needPlates then EnsureFriendlyPlates() end

  elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
    local _, _, spellID = ...
    if MatchesLast(spellID) then
      if not last.isSelf then P(last.name .. " → " .. last.buff.name) end
      -- keep the player locked for 1 s until the new buff is surely visible on them
      pending[last.name] = GetTime() + 1.0
      fails[last.name] = nil
      sticky = last.name
      last = nil
    end

  elseif event == "UI_ERROR_MESSAGE" then
    -- "Target is too low level": next time use one rank lower on this player
    local _, msg = ...
    local low = SPELL_FAILED_LOWLEVEL
    if lastTry and type(msg) == "string" and low and msg == low then
      local key = lastTry.name .. "|" .. lastTry.buff.key
      -- with a known rank: one lower; cast by name (no rank data): block this buff for the player
      rankCap[key] = { max = lastTry.rank and (lastTry.rank.index - 1) or 0, t = time() }
      fails[lastTry.name] = nil       -- not a real failure: retry at once with the lower rank
      pending[lastTry.name] = nil
      if BuffYourAlliesDB.debug then
        P(("debug: %s too low for %s(%s), next try one rank lower"):format(
          lastTry.name, lastTry.buff.name, lastTry.rank and RankText(lastTry.rank) or "?"))
      end
      lastTry = nil
    end

  elseif event == "UNIT_SPELLCAST_FAILED" or event == "UNIT_SPELLCAST_INTERRUPTED" then
    local _, _, spellID = ...
    if MatchesLast(spellID) then
      -- failed (e.g. out of sight): skip this player briefly so the next press goes to
      -- someone else; a few seconds later the player is offered again
      pending[last.name] = GetTime() + FAIL_LOCK_TIME
      fails[last.name] = nil
      last = nil
    end
  end
end)

---------------------------------------------------------------- Config window (/bya config)
local cfg

local function ShortName(k)
  if k == "might" then return L.shortMight end
  if k == "kings" then return L.shortKings end
  if k == "wisdom" then return L.shortWisdom end
  return "–"
end

-- The 3 slots shown for a class (own setting or default, padded with "none").
local function SlotsFor(class)
  local src = (BuffYourAlliesPrio[class]) or CLASS_PRIORITY[class] or DEFAULT_PRIORITY
  local t = {}
  for i = 1, PRIO_SLOTS do t[i] = src[i] or "none" end
  return t
end

local function RefreshConfig()
  if not cfg then return end
  if cfg.combatCheck then cfg.combatCheck:SetChecked(CombatEnabled()) end
  for _, row in ipairs(cfg.rows) do
    local slots = SlotsFor(row.class)
    for i, b in ipairs(row.cells) do
      local k = slots[i]
      b:SetText(ShortName(k))
      if k ~= "none" and BUFFS[k] and BUFFS[k].icon then
        b.icon:SetTexture(BUFFS[k].icon); b.icon:Show()
      else
        b.icon:Hide()
      end
    end
  end
end

local function CycleSlot(class, slot, dir)
  local slots = SlotsFor(class)
  local idx = 1
  for i, k in ipairs(PRIO_CHOICES) do if k == slots[slot] then idx = i end end
  idx = ((idx - 1 + dir) % #PRIO_CHOICES) + 1
  slots[slot] = PRIO_CHOICES[idx]
  BuffYourAlliesPrio[class] = slots    -- saved account-wide by WoW on logout/reload
  RefreshConfig()
end

local function BuildConfig()
  local rowH, top = 28, -58
  cfg = CreateFrame("Frame", "BuffYourAlliesConfig", UIParent, "BasicFrameTemplateWithInset")
  cfg:SetSize(400, 140 + #CLASS_ORDER * rowH)
  cfg:SetPoint("CENTER")
  cfg:SetFrameStrata("DIALOG")
  cfg:SetMovable(true)
  cfg:EnableMouse(true)
  cfg:RegisterForDrag("LeftButton")
  cfg:SetScript("OnDragStart", cfg.StartMoving)
  cfg:SetScript("OnDragStop", cfg.StopMovingOrSizing)
  tinsert(UISpecialFrames, "BuffYourAlliesConfig")   -- closes with Escape

  local title = cfg:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  title:SetPoint("TOP", 0, -5)
  title:SetText(L.cfgTitle)

  local function Header(text, x)
    local h = cfg:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h:SetPoint("TOPLEFT", x, -34)
    h:SetText(text)
  end
  Header(L.cfgClass, 16)
  for i = 1, PRIO_SLOTS do Header(L.cfgPrio:format(i), 130 + (i - 1) * 86) end

  cfg.rows = {}
  for r, class in ipairs(CLASS_ORDER) do
    local y = top - (r - 1) * rowH
    local row = { class = class, cells = {} }
    local label = cfg:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    label:SetPoint("TOPLEFT", 16, y - 4)
    local cname = (LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[class]) or class
    local col = RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    label:SetText(col and col.WrapTextInColorCode and col:WrapTextInColorCode(cname) or cname)
    for i = 1, PRIO_SLOTS do
      local b = CreateFrame("Button", nil, cfg, "UIPanelButtonTemplate")
      b:SetSize(80, 22)
      b:SetPoint("TOPLEFT", 126 + (i - 1) * 86, y)
      b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
      b.icon = b:CreateTexture(nil, "OVERLAY")
      b.icon:SetSize(16, 16)
      b.icon:SetPoint("LEFT", 4, 0)
      b:SetScript("OnClick", function(_, mouse)
        CycleSlot(class, i, mouse == "RightButton" and -1 or 1)
      end)
      row.cells[i] = b
    end
    cfg.rows[r] = row
  end

  local help = cfg:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
  help:SetPoint("BOTTOMLEFT", 16, 72)
  help:SetText(L.cfgHelp)

  -- general option: buff in combat (per character)
  local cb = CreateFrame("CheckButton", nil, cfg, "UICheckButtonTemplate")
  cb:SetSize(24, 24)
  cb:SetPoint("BOTTOMLEFT", 12, 38)
  local cbText = cfg:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  cbText:SetPoint("LEFT", cb, "RIGHT", 4, 0)
  cbText:SetText(L.combatOpt)
  cb:SetScript("OnClick", function(self)
    BuffYourAlliesDB.combatBuff = self:GetChecked() and true or false
    P(L.combatToggled:format(BuffYourAlliesDB.combatBuff and L.on or L.off))
  end)
  cfg.combatCheck = cb

  local reset = CreateFrame("Button", nil, cfg, "UIPanelButtonTemplate")
  reset:SetSize(100, 22)
  reset:SetPoint("BOTTOMRIGHT", -14, 12)
  reset:SetText(L.cfgDefaults)
  reset:SetScript("OnClick", function()
    wipe(BuffYourAlliesPrio)
    RefreshConfig()
    P(L.cfgReset)
  end)
end

local function ToggleConfig()
  if not cfg then BuildConfig() end
  if cfg:IsShown() then cfg:Hide() else RefreshConfig(); cfg:Show() end
end

---------------------------------------------------------------- Slash commands
SLASH_BUFFYOURALLIES1 = "/bya"
SLASH_BUFFYOURALLIES2 = "/buffyourallies"
SlashCmdList.BUFFYOURALLIES = function(msg)
  msg = strtrim((msg or ""):lower())
  if msg == "macro" or msg == "makro" then
    if InCombatLockdown() then P(L.notInCombat) return end
    EnsureMacro()
    if GetMacroIndexByName(MACRO_NAME) > 0 then PickupMacro(MACRO_NAME) end
  elseif msg == "version" or msg == "ver" then
    P(L.verInfo:format(MyVersion() or L.verDev, newestSeen or L.verNone))
  elseif msg == "kampf" or msg == "combat" or msg == "fight" then
    BuffYourAlliesDB.combatBuff = not CombatEnabled()
    P(L.combatToggled:format(CombatEnabled() and L.on or L.off))
    if cfg and cfg:IsShown() then RefreshConfig() end
  elseif msg == "config" or msg == "konfig" or msg == "prio" then
    ToggleConfig()
  elseif msg == "check" or msg == "prüfen" then
    -- diagnosis for the current target: why is (or isn't) it offered?
    local u = "target"
    if not UnitExists(u) then P(L.checkNoTarget) return end
    local name = GetUnitName(u, true)
    local _, cls = UnitClass(u)
    P(("check: %s  level=%s  class=%s  player=%s  canAssist=%s  inGroup=%s  basicOK=%s"):format(
      tostring(name), tostring(UnitLevel(u)), tostring(cls), tostring(UnitIsPlayer(u)),
      tostring(UnitCanAssist("player", u)), tostring(UnitInParty(u) or UnitInRaid(u) and true or false),
      tostring(BasicOK(u))))
    if select(2, UnitClass("player")) == "PALADIN" then
      P("check: has one of your blessings = " .. tostring(HasMyBlessing(u)))
    end
    for _, k in ipairs(cur and cur.buffs or {}) do
      local b = BUFFS[k]
      local r1 = RangeRaw(b, u)
      local byName, byRank, byBook = RangeDetail(b, u)
      local hb, hidx = BuffState(u, k)
      local ok, rank = PickRank(b, u)
      P(("check: [%s] name=%s bookID=%s known=%s ranks=%d minLevel=%d hasBuff=%s%s rankOK=%s rank=%s inRange=%s (name=%s rank=%s book=%s)"):format(
        k, tostring(b.name), tostring(b.bookID), tostring(b.known), b.ranks and #b.ranks or 0, MinLevel(b),
        tostring(hb), hidx and (" (" .. L.rankFmt:format(hidx) .. ")") or "",
        tostring(ok), rank and RankText(rank) or "-", tostring(r1),
        tostring(byName), tostring(byRank), tostring(byBook)))
    end
    local b, _, why = NeededBuff(u, name, GetTime())
    P("check: result = " .. (b and ("buff " .. b.name) or ("skip: " .. tostring(why))))
  elseif msg == "debug" then
    BuffYourAlliesDB.debug = not BuffYourAlliesDB.debug
    P("debug: " .. (BuffYourAlliesDB.debug and L.on or L.off))
  elseif msg == "plates" or msg == "plaketten" then
    TogglePlatesOption()
  elseif msg == "hide" or msg == "show" then
    if InCombatLockdown() then P(L.notInCombat) return end
    BuffYourAlliesDB.hidden = (msg == "hide")
    bar:SetShown(#profiles > 0 and not BuffYourAlliesDB.hidden)
  elseif msg ~= "" then
    for _, p in ipairs(profiles) do
      if Matches(p, msg) then Select(p) return end
    end
    P(L.unknownCmd:format(msg))
  else
    -- list the command words in the client's language
    local DE_WORD = {
      kings = "sdk", might = "sdm", wisdom = "sdw", fort = "seelenstärke", spirit = "willensgeist",
      shadow = "schattenschutz", both = "beide", motw = "mdw", thorns = "dornen", breath = "atem",
      waterbreathing = "atmung", waterwalking = "wandeln", auto = "auto",
    }
    local words = {}
    for _, p in ipairs(profiles) do
      words[#words + 1] = IS_DE and (DE_WORD[p.key] or p.key) or p.key
    end
    P(L.active:format(cur and ProfileName(cur) or L.nothing))
    P("/bya " .. (#words > 0 and (table.concat(words, "|") .. ", ") or "") .. L.cmdList)
  end
end
