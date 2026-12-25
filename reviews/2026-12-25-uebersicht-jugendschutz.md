# Übersichtsseite Jugendschutz (25. Dezember 2026)

Seite `site/jugendschutz.md`, Modul `Jugendschutz/Uebersicht.lean`, Fragen `Fragen/JugendschutzUebersicht.lean` (vier), Test
`verify/test_uebersicht_jugendschutz.py`. Gelesen am RIS am 25. Dezember 2026; die Hashes aller 9 Landesgesetze in `stand/` passen.

## Zeile → Funktion → Paragraph → NOR

| Land | Ausgehzeit (`erlaubteZeit`) | Begleitung (`istBegleitperson`/`istAufsichtsperson`) | Gasthaus/Veranstaltung | Alkohol/Tabak, Beutel |
|---|---|---|---|---|
| Burgenland | `BgldJSchG`, § 8 LBG40020467 | § 3 LBG40007506 | § 8 | § 11 LBG40020469, offen |
| Kärnten | `KJSG`, § 8 LKT40008519 | § 4 LKT12004772 | § 8 | § 12 LKT40012420, offen |
| Niederösterreich | `NOeJG`, § 15 LNO40037051 | § 12 LNO40003768 | § 15 | § 18 LNO40037054, offen |
| Oberösterreich | `OoeJSchG`, § 5 LOO40019668 | § 2 LOO40027111 | § 5 | § 8 LOO40024476, ja |
| Salzburg | `SJG`, § 24 LSB40022315 | § 22 LSB40022313 | `SJG.gasthausErlaubt` § 25 LSB12014032, `veranstaltungErlaubt` § 33 LSB40022321 | § 36 LSB40028159, ja |
| Steiermark | `StJG`, § 15 LST40022866 | § 2 LST40033022 | § 15 | § 18 LST40033031, ja |
| Tirol | `TJG`, § 13 LTI40042152 | § 11 LTI40054368 | `TJG.gasthausErlaubt` § 16 LTI40038244, `veranstaltungErlaubt` § 14 LTI40054370 | §§ 18–18b LTI40054373/74/75, ja |
| Vorarlberg | `VbgKJG`, § 12 LVB40037290 | § 8 LVB40028038 | § 12, § 15 LVB40028044 | § 16 LVB40043358, offen |
| Wien | `WrJSchG`, § 8 LWI40013307 | § 3 LWI40013965 | § 8 | §§ 11, 11a LWI40017553/LWI40013310, ja |

Übernachten: `SJG.naechtigungVerboten` (§ 26, LSB12014033), `TJG.naechtigungVerboten` (§ 16 Abs 5, 6). Straffreiheit: `SJG.straffrei36`
(§ 40, LSB40022328), `VbgKJG.uebertretung16` (§ 21 Abs 2, LVB40043360). Verkaufsverbot Nikotin: `TNRSG.Jugendliche.verkaufVerboten` (§ 2b).

## Auslegungen

* Alle Zeiten laufen ab 5 Uhr wieder; §§ 14 und 16 TJG und § 28 S.JG nennen keinen Beginn, das ist eine Annahme.
* Kärnten: Ob der triftige Grund im Gasthaus hilft, ist offen (§ 8 Abs 2 K-JSG nennt nur allgemein zugängliche Orte).
* Nikotinbeutel: „offen“ in Burgenland und Niederösterreich (statischer Verweis auf das TNRSG in der Fassung BGBl. I Nr. 37/2018, die
  tabakfreie Erzeugnisse nicht kennt), Kärnten und Vorarlberg (nicht genannt); die Klauseln zu süchtig machenden Stoffen bleiben Wertung.
* Tirol § 13 („ohne Begleitung … oder ohne wichtigen Grund“): Begleitung oder wichtiger Grund genügt.
* Vorarlberg: Veranstaltungen sind allgemein zugängliche Orte, es gilt § 12. Wo eine Ausnahme vom Veranstalter abhängt (Salzburg § 33
  Abs 3, Tirol § 14 Abs 2), bleibt es bei `none`.
* Aufenthaltsort: Keines der neun Gesetze sagt, welches Land für Auswärtige gilt; der Rat, sich nach dem Aufenthaltsland zu richten, ist
  ein Rat, keine Gesetzesaussage.

## Nur RIS, ohne Modell

Bestimmungsrecht der Eltern in der Steiermark (§ 15 Abs 1 StJG), Lokalverbote, Grenzen beim Trinken in Salzburg, Steiermark und
Vorarlberg, Ausweis, Strafen, Sonderregeln für Verheiratete, Bundesheer, Zivildienst, § 27 VStG.

## Nicht auf der Seite

Ausnahmen in der Berufsausbildung bei Alkohol und Tabak (§ 8 Abs 3 Oö. JSchG, § 18 Abs 5, 6 StJG), Strafhöhen, sonstige Rauschmittel.
Keine Karte: Die vorhandene Österreich-Karte hängt an den Gesetzesgruppen.

## Korrekturen (auch in CORRECTIONS.md)

| Stelle | Vorher | Nachher |
|---|---|---|
| `Jugendschutz.aufenthaltErlaubt` (Tirol, Salzburg) | auf Veranstaltungen immer erlaubt | §§ 14 TJG, 33 S.JG |
| `eltern_begleitung_ausgehzeit_erlaubt` | mit Eltern überall erlaubt | außer Veranstaltungen in Tirol |
| `Stoff.nikotin` | schließe Nikotinprodukte in allen Ländern ein | Beutel je Land (`nikotinbeutelVerboten`) |
| `VbgKJG.aufenthaltErlaubt` | Veranstaltungen immer erlaubt | Ausgehzeiten wie draußen |
| Befunde-Seite, Fragen (NÖ) | Heimweg ausdrücklich genannt | nur „rechtfertigender Grund“ |

## Mutation (`tools/mutiere.py`, `-j 1`)

`TJG/Aufenthalt` 68 gültig, 68 getötet; `SJG/Aufenthalt` 49/49; `VbgKJG/Uebertretung` 3/3; `Jugendschutz/Uebersicht` 55 gültig, 51
getötet, 4 überlebt (Felder der gedachten Begleitperson „Elternteil, 40“, die am Ergebnis nichts ändern).

## Probeänderungen am Test (alle schlagen an)

Uhrzeit Oberösterreich, Uhrzeit Salzburg unter 12, Heimweg beim Salzburger Gasthaus, Tiroler Übernachten „Unter 12“, Alter „ab 30“
bei der Burgenländer Jugendleitung (auch nach erneuerten Prüfsummen), NOR in einem Link, Modulpfad, Paragraph im Linktext, Datum 20. August, Promillewert,
Zeile Tirol gelöscht, Land umbenannt, Nikotinbeutel „offen“, Alter der Jugendleitung, Satz unter einer Tabelle gestrichen, Uhrzeit im Modul.

## Geprüft

`module_erzeugen --pruefen`, `stellen --streng`, `hinweise --nur-fehler`, `zitate_gate`, `kernlogik`, `hash_gate`,
`check_sources --ohne-tests`, `test_ris`, `test_gesetze`, der eigene Test, `site/build.py --check-only`; gebaut wurden die geänderten Module
und ihre Aufrufer. Kein Vollbau, kein Gate, keine Sichtprüfung im Browser.

## Gate

Volles Gate am 25. Dezember 2026 auf `3ce6a0e56`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
