# BuffYourAllies

Ein Addon für **World of Warcraft: Forever** (Interface 16001), auf Deutsch und Englisch.
Ein einziger Knopf bufft nacheinander Verbündete, die **nicht in deiner Gruppe** sind, und dich selbst.
Die Grundregel ist einfach: **Hat der Spieler den Buff gerade? Ja → nicht buffen. Nein → buffen.**

*English guide: [README.md](README.md)*

---

## Funktionen

- **Ein Knopf, ein Buff:** Jeder Klick (oder Tastendruck) bufft genau einen Spieler.
- **Dauer-Scan:** Unter dem Knopf steht, wer als Nächstes gebufft wird und wie viele weitere warten.
- **Kein doppeltes Buffen.** Übersprungen wird jeder, der …
  - den gewählten Buff schon hat (egal von wem, auch als Gruppenversion wie *Gabe der Wildnis* oder *Arkane Brillanz*),
  - in deiner Gruppe oder deinem Schlachtzug ist,
  - außer Reichweite, tot oder offline ist,
  - *(nur Paladin)* schon einen anderen Segen von dir trägt, den du sonst überschreiben würdest.
- **Ausgelaufen, gestorben, gebannt:** Egal warum der Buff fehlt, wer ihn nicht mehr hat, bekommt ihn wieder.
- **Schwächere Buffs werden aufgewertet:** Hat jemand deinen Buff in einem niedrigeren Rang, als du geben kannst (z. B. SdM Rang 3 von einem anderen Paladin), bekommt er deinen stärkeren Rang. Gleiche oder höhere Ränge und Gruppenversionen bleiben unangetastet.
- **Du selbst** wirst mitgebufft, sobald dir der gewählte Buff fehlt.
- **Auswahl-Leiste** neben dem Knopf (ähnlich der Klassenleiste in Bartender). Angezeigt werden nur Buffs, die du schon gelernt hast.
- **Makro automatisch:** Beim ersten Einloggen wird das charakterspezifische Makro **„BuffYourAllies“** angelegt. Sein Symbol wechselt mit dem gewählten Buff.
- **Zwei Sprachen:** Deutscher Client → deutsche Texte, jeder andere Client → englische. Die Befehle funktionieren in beiden Sprachen.

## Unterstützte Buffs

| Klasse | Auswahl |
|---|---|
| Paladin | Segen der Könige (SdK) · Segen der Macht (SdM) · Segen der Weisheit (SdW) · **Auto (Klasse)** |
| Druide | Mal der Wildnis (MdW) · Dornen · **MdW + Dornen** |
| Magier | Arkane Intelligenz |
| Priester | Machtwort: Seelenstärke · Göttlicher Willensgeist · Schattenschutz · **Seelenstärke + Willensgeist** |
| Hexenmeister | Unendlicher Atem |
| Schamane | Wasseratmung · Wasserwandeln · **beide** |

**Paladin „Auto (Klasse)“:** Jede Klasse hat eine Prioritätenliste. Sie wird von links nach rechts geprüft, und das Ziel bekommt den **ersten Segen, den es noch nicht hat** (egal von wem, auch als Großer Segen):

| Klasse des Ziels | Reihenfolge |
|---|---|
| Krieger, Schurke | SdM → SdK |
| Jäger, Paladin | SdM → SdK → SdW |
| Druide, Schamane | SdW → SdK → SdM |
| Magier, Priester, Hexenmeister | SdW → SdK |

Beispiel: Ein Krieger mit SdW von einem anderen Paladin bekommt trotzdem SdM; ein Krieger, der SdM schon hat, bekommt SdK; hat er SdM und SdK, wird er übersprungen. Krieger und Schurken haben kein Mana, deshalb fehlt bei ihnen SdW; reine Zauberwirker haben nichts von SdM. Das sind die Standardwerte. **Eigene Prios stellst du mit `/bya config` ein:** Ein Fenster listet alle Klassen mit je drei Prio-Feldern; Linksklick auf ein Feld wählt den nächsten Segen, Rechtsklick den vorherigen, „–“ heißt nicht buffen. „Standard“ setzt alles zurück. Gespeichert wird accountweit (gilt für alle deine Paladine) in `WTF/Account/<ACCOUNT>/SavedVariables/BuffYourAllies.lua`. Unter dem Knopf steht, welcher Segen als Nächstes kommt.

**Kombis (MdW + Dornen, Seelenstärke + Willensgeist, Wasseratmung + Wasserwandeln):** Der erste Klick gibt Buff 1, der zweite Klick gibt Buff 2 an **denselben Spieler**, sofern er noch in Reichweite ist. Danach geht es mit dem nächsten Spieler weiter.

### Mindeststufe des Ziels

Spieler unter diesen Stufen werden nie vorgeschlagen und können die Liste daher nicht blockieren (Zauberstufe von Rang 1 − 10; Classic-Werte, Forever kann leicht abweichen):

| Buff | Rang 1 lernbar ab | Mindeststufe des Ziels |
|---|---|---|
| Segen der Macht | 4 | 1 |
| Segen der Weisheit | 14 | 4 |
| Segen der Könige | 20 | 10 |
| Arkane Intelligenz, Mal der Wildnis, Seelenstärke | 1 | 1 |
| Dornen | 6 | 1 |
| Unendlicher Atem | 16 | 6 |
| Wasseratmung | 22 | 12 |
| Wasserwandeln | 28 | 18 |
| Göttlicher Willensgeist, Schattenschutz | 30 | 20 |

Meldet das Spiel bei jemandem trotzdem „Ziel ist zu niedrig“, wird ihm dieser Buff 15 Minuten lang nicht mehr vorgeschlagen.

## Installation

1. Entpacke die ZIP-Datei nach
   `World of Warcraft/_forever_/Interface/AddOns/`
   Danach muss es `…/AddOns/BuffYourAllies/BuffYourAllies.toc` geben.
2. Starte das Spiel neu oder tippe `/reload`.
3. Fertig. Beim Einloggen schaltet das Addon die **freundlichen Namensplaketten** selbst ein (siehe „Warum Namensplaketten?“).

## Bedienung

| Aktion | Wirkung |
|---|---|
| Linksklick auf den großen Knopf | nächsten Verbündeten buffen |
| Klick auf ein kleines Symbol | Buff auswählen |
| Mausrad über dem großen Knopf | Buff durchschalten |
| Rechte Maustaste gedrückt halten und ziehen | Leiste verschieben (Position wird gespeichert) |
| Makro „BuffYourAllies“ auf eine Aktionsleiste legen | per Tastenbelegung buffen |

### Befehle

Die englischen Wörter in Klammern funktionieren ebenfalls.

| Befehl | Wirkung |
|---|---|
| `/bya` | aktuellen Buff und alle Befehle anzeigen |
| `/bya sdk` · `sdm` · `sdw` · `auto` (`kings` · `might` · `wisdom` · `klasse`) | Paladin-Segen wählen |
| `/bya mdw` · `dornen` · `beide` (`motw` · `thorns` · `both`) | Druiden-Buff wählen |
| `/bya seelenstärke` · `willensgeist` · `schattenschutz` · `beide` (`fort` · `spirit` · `shadow` · `both`) | Priester-Buff wählen |
| `/bya ai` · `atem` · `atmung` · `wandeln` (`breath` · `waterbreathing` · `waterwalking`) | übrige Klassen |
| `/bya makro` (`macro`) | Makro anlegen (falls nötig) und auf den Cursor legen |
| `/bya plaketten` (`plates`) | automatische Namensplaketten an- oder ausschalten (aus stellt deine vorherige Einstellung wieder her) |
| `/bya version` | deine Version und die neueste bei anderen Spielern gesehene anzeigen |
| `/bya hide` · `/bya show` | Leiste aus- und einblenden |
| `/bya config` | Einstellungsfenster: Paladin-Segen-Prio pro Klasse, Buffen im Kampf an/aus |
| `/bya kampf` (`combat` · `fight`) | Buffen im Kampf an- oder ausschalten |
| `/bya check` (`prüfen`) | Diagnose für dein aktuelles Ziel: Stufe, Buffs, Reichweite und warum es (nicht) vorgeschlagen wird |
| `/bya debug` | bei jedem Klick anzeigen, was passiert (Ziel, Zauberart); nochmal eingeben zum Abschalten |

## Gut zu wissen

- **Warum Namensplaketten?** WoW gibt Addons keine Liste der Spieler in der Nähe. Außerhalb deiner Gruppe sieht ein Addon nur dein Ziel, deinen Fokus, den Spieler unter der Maus und die **Namensplaketten**. Ohne freundliche Namensplaketten klappt es also nur per Mouseover. Deshalb schaltet das Addon sie automatisch ein (außerhalb des Kampfes). Schaltest du sie mit Shift+V wieder aus, steht unter dem Knopf „Plaketten aus (Shift+V)“. Spieler werden ungefähr so weit erkannt, wie Namensplaketten sichtbar sind. NPCs werden immer ignoriert.
- **So werden Spieler über Namensplaketten gebufft.** WoW akzeptiert eine Namensplakette nicht direkt als Zauberziel. Für diese Spieler führt der Knopf deshalb ein kurzes Makro aus: Spieler per Name anvisieren, Buff wirken, dann dein vorheriges Ziel wiederherstellen (oder das Ziel löschen, wenn du keines hattest). Dein Ziel, Fokus, Mouseover und du selbst werden direkt gebufft.
- **Passender Rang für niedrige Spieler.** In Forever wirkt ein Buff über seinen Namen immer deinen höchsten Rang, und den lehnt das Spiel bei zu niedrigen Spielern ab („Ziel ist zu niedrig“). Das Addon prüft die Ränge deshalb von oben nach unten und wirkt den höchsten, den das Ziel bekommen darf (Regel: Stufe des Ziels + 10 ≥ Zauberstufe des Rangs, dieselbe Regel wie auf Classic-Servern; die Zauberstufen sind feste Classic-Werte; der höchste Rang wird per Name gewirkt, ein niedrigerer als „Name(Rang N)“). Meldet das Spiel trotzdem „Ziel ist zu niedrig“, merkt sich das Addon das für diesen Spieler (15 Minuten) und nimmt beim nächsten Klick einen Rang tiefer. Wird ein niedrigerer Rang genutzt, steht er gelb unter dem Knopf. Ist ein Spieler für jeden Rang zu niedrig, wird er übersprungen (beim Paladin-Auto wird der nächste Segen der Liste probiert). Schlägt ein Zauber bei einem Spieler fehl (z. B. nicht im Sichtfeld), wird er 3 Sekunden übersprungen, damit der nächste Druck jemand anderen bufft; Drücke während der globalen Abklingzeit zählen nicht.
- **Buffen im Kampf (standardmäßig an).** Forever verwendet die Addon-Regeln von Midnight: Im Kampf darf ein Addon weder neue Ziele auswählen noch Buffs anderer Spieler auslesen. Deshalb übernimmt BuffYourAllies bei Kampfbeginn die aktuelle Liste (zuerst du, dann alle, denen der Buff gerade fehlte, bis zu 25 Zauber), und jeder Druck bufft den Nächsten darauf. Während des Kampfes wird nichts neu geprüft; ist ein Zauber nicht möglich (außer Reichweite, schon gebufft), lehnt das Spiel ihn ab und der nächste Druck macht weiter. Unter dem Knopf steht, wer als Nächstes dran ist. Abschalten in `/bya config` („Im Kampf buffen“) oder mit `/bya kampf`; dann ruht der Knopf im Kampf.
- **Kein Kampflog nötig.** Addons dürfen es in Forever nicht lesen. Erfolgreiche Buffs erkennt BuffYourAllies an deinen eigenen Zaubern.
- **Kurze Sperre nach jedem Klick.** Ein gerade angeklickter Spieler ist kurz gesperrt, bis sein neuer Buff sichtbar ist. So wird er auch bei schnellem Doppelklick nicht zweimal gebufft.
- **Versionscheck.** Beim Einloggen zeigt das Addon seine Version an. Addons haben keinen Internetzugriff, CurseForge lässt sich also nicht direkt fragen; stattdessen teilt BuffYourAllies seine Version unsichtbar mit Gilden- und Gruppenmitgliedern, die es auch nutzen. Hat jemand eine neuere Version, bekommst du einen Hinweis (einmal pro Sitzung). In Instanzen nicht verfügbar.
- **Automatisches Drücken ist tabu.** Das Addon zaubert nur, wenn du selbst klickst oder eine Taste drückst. Tools, die die Taste von selbst drücken, verstoßen gegen die Nutzungsbedingungen.

## Fehlerbehebung

| Problem | Lösung |
|---|---|
| Addon taucht nicht in der Liste auf | Ordnerstruktur prüfen (siehe Installation); notfalls „Veraltete AddOns laden“ aktivieren |
| Leiste fehlt | Deine Klasse hat noch keinen unterstützten Buff gelernt, oder du hast `/bya hide` benutzt |
| Knopf zeigt „N mit deinem Segen“ | Diese Spieler tragen schon einen Segen von dir (z. B. deinen SdM). Ein Paladin kann pro Spieler nur einen Segen vergeben, SdK würde ihn ersetzen; sie werden absichtlich übersprungen |
| Klappt nur per Mouseover / Knopf zeigt immer „niemand in Reichweite“ | Freundliche Namensplaketten sind aus: Shift+V drücken oder `/bya plaketten` eingeben, bis „an“ gemeldet wird |
| Kein Makro angelegt | Charakter-Makroplätze sind voll: eines löschen, dann `/bya makro` |
| Spieler wird angezeigt, aber nicht gebufft | `/bya debug` eingeben, einmal klicken und die Chat-Ausgabe plus eine eventuelle rote Fehlermeldung an den Autor schicken |
| Ein Buff fehlt in der Leiste | `/bya` eingeben und die Ausgabe an den Autor schicken; Forever nutzt evtl. andere Zauber-IDs |
