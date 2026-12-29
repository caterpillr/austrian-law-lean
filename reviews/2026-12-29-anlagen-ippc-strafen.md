# Review: Strafbestimmungen der IPPC-Anlagengesetze (Bgld. § 29, Ktn. § 10, Wr. § 17)

Zuerst blind gegen den Gesetzestext und § 22 Abs 1 VStG, dann gegen die Lean-Dateien. Strafrahmen, Wiederholungsfall, Gerichtsvorbehalt und Zitate in „…“ stimmen. Kein Build gelaufen.

## 1. `strafeZ5a` gibt `offen`, wo „nein“ feststeht
**Klasse 1** · `BgldIPPC/Strafen.lean`, `strafeZ5a`, `bgld_z5a_offen_nach_entfall`
Befund: Ab 30. 12. 2025 ist auch `strafeZ5a t .nein .nein` und `… .ja .ja` gleich `offen`. Ohne Tatbestand gibt es keine Strafe nach Z 5a, bei gerichtlicher Strafbarkeit keine Verwaltungsübertretung. Offen ist nur die Wirkung des entfallenen § 12a.
Quelle: § 29 Abs 1 Satz 1; AGENTS.md 3.2 („Feststehend schlägt offen“).
Vorschlag: `.nein` → `keinTatbestand`, `.ja` beim Gericht → `gerichtlichStrafbar`, erst danach `offen`; den Satz auf diese Hypothesen einschränken.

## 2. Taten vor dem Entfall des § 12a: Geldstrafe ohne Vorbehalt
**Klasse 2** · `BgldIPPC/Strafen.lean`, `strafeZ5a` (Beispiel 29. 12. 2025)
Befund: Das Modell nennt sicher „bis 3 500“. Ob bei späterer Entscheidung das günstigere Recht (§ 12a entfallen) gilt, § 1 Abs 2 VStG, steht nirgends. § 1 VStG habe ich nicht im RIS gelesen.
Vorschlag: nachlesen und als Annahme („Recht der Tatzeit, Günstigkeitsvergleich nicht modelliert“) in den Kopf aller drei Module.

## 3. Kopf widerspricht sich zu § 33
**Klasse 2** · `BgldIPPC/Strafen.lean`, Modulkopf
Befund: Oben „§ 33 (Inkrafttreten) ist nicht gelesen“, unten werden Abs 3, 7 und 10 angeführt. „Absätze 4 und 5 im Auszug nicht vollständig lesbar“ trifft nicht zu: beide stehen vollständig im Text und nennen § 29 Abs 1. Abs 8 (LGBl. 26/2021, Z 11 bis 14, Tag nach der Kundmachung), die Grundlage der modellierten Fassung, fehlt.
Quelle: § 33 Abs 4, 5, 8. Vorschlag: den ersten Satz streichen, Abs 4, 5 und 8 nennen.

## 4. Vorfassungen Kärnten beginnen nicht 2014
**Klasse 2** · `KrntIPPC/Strafen.lean`, „Geltungsbeginn“
Befund: „vom 1. Jänner 2014 bis 31. Juli 2021“. Die Versionsliste nennt für § 10 neben der Fassung ab 1. 1. 2014 noch ältere („and older“); das Gesetz stammt von 2002.
Vorschlag: „alle Fassungen vor dem 1. August 2021“.

## 5. Frage zum Altfall antwortet „offen“ auf eine entschiedene Frage
**Klasse 2** · `Fragen/AnlagenStrafen.lean`, `frage_bgld_altfall`
Befund: „Gilt schon die heutige Strafnorm?“ Nach Modell (`vorFassung`) und eigener Begründung: Nein, die Fassung gilt erst seit 27. 4. 2021. Offen ist nur die Strafe nach der Vorfassung.
Vorschlag: „Nein. Welche Strafe die Vorfassung vorsah, ist hier offen.“

## 6. Wiener Änderungsanzeige ohne Voraussetzung
**Klasse 2** · `Fragen/AnlagenStrafen.lean`, `frage_wien_aenderung`
Befund: 7 000 Euro gilt nur für Änderungen, die nicht unter § 3 Abs 1 fallen und Umweltauswirkungen haben können. Eine wesentliche Änderung ohne Genehmigung fällt unter § 17 Abs 1 Z 1a (21 000).
Quelle: § 17 Abs 2 Z 1. Vorschlag: „eine nicht genehmigungspflichtige Änderung mit möglichen Umweltauswirkungen“.

## 7. Wiederholungsfall: Tilgung fehlt
**Klasse 2** · `WrIPPC/Strafen.lean`, „Nicht modelliert“; `frage_wien_wiederholung`
Befund: „schon einmal bestraft“ führt ohne Vorbehalt zu 35 000. Nach § 55 VStG dürften getilgte Strafen nicht berücksichtigt werden (aus dem Gedächtnis, nicht im RIS gelesen).
Vorschlag: § 55 VStG prüfen und in Kopf und Antwort nennen („nicht getilgte Vorstrafe“).

## 8. Prüfblatt: „no effect“ trifft zweimal nicht zu
**Klasse 2** · Prüfblatt, Tabelle 1
Befund: Bgld. Anlagen: § 2 Abs 1 Z 6 bestimmt über Anlage 1, was nach § 29 Z 1 bewilligungspflichtig ist. Ktn. Anhang II: § 9c Abs 1 verlangt die Analyse nach dessen Grundsätzen, § 10 Abs 1 lit d straft Verstöße gegen § 9c Abs 1. Bgld. § 32: zu Recht „no effect“.
Die Ktn.-Abfrage „IPPC-AnlG Krnt 2002“ ist plausibel (ein Treffer); für Bgld. und Wien ist der Suchbegriff nicht angegeben.
Vorschlag: beide Zeilen auf „wirkt auf den Tatbestand (Eingabe)“.

## 9. „bleibt unter 35 000 Euro“
**Klasse 3** · Befunde in `KrntIPPC/Strafen.lean` und `WrIPPC/Strafen.lean`
Befund: 35 000 wird erreicht; der Satz `krnt_geldstrafe_hoechstens` sagt `≤`. Für Wien gibt es dazu keinen Satz. Vorschlag: „höchstens 35 000“.

## 10. „§ 11 ff., nicht gelesen“
**Klasse 3** · `KrntIPPC/Strafen.lean`, „Nicht modelliert“
Befund: Derselbe Kopf stützt sich auf § 12 Abs 1 lit g; § 11 betrifft Datenverkehr. Vorschlag: richtigstellen.

## 11. Weitere mutmaßliche Verweisfehler (Kandidaten, Fassungsgeschichte ungeprüft)
**Klasse 3** · Befunde der Module (nur Z 5a genannt)
Befund: Bgld. § 29 Abs 1 Z 6 nennt Pflichten aus § 9 Abs 7; dieser verpflichtet nur die Behörde. Ktn. § 10 Abs 1 lit d nennt § 7 Abs 7 „erster und zweiter Satz“; Satz 1 ist eine Befugnis, Satz 2 „§ 3 bleibt unberührt“. Wr. § 19 ordnet die VO 166/2006 § 17 Abs 1 Z 7 zu, sie steht in Z 8.
Vorschlag: gegen die Vorfassungen prüfen (AGENTS.md 8a).

## Geprüft ohne Befund
Geprüft ohne Befund: Strafrahmen aller drei Gesetze; Gerichtsvorbehalt (Ktn. über § 22 Abs 1 VStG); Zitate; Grenztage 27. 4. 2021, 1. 8. 2021, 19. 5. 2022 (laut Versionsliste, Kundmachungen nicht gelesen); Grenze 30. 12. 2025 (neue Fassung von § 33, § 12a bis 29. 12. 2025); Sätze `…_nur_wenn`, `…_vor_fassung_…`, `…_gerichtlich_ja_…`, `wiederholung_erhoeht`, `abs2_niedriger`; übrige Fragen.
