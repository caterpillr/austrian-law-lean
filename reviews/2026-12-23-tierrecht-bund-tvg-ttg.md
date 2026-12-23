# Review: tierrecht-bund-tvg-ttg
Geprüft: TTG/Transport.lean, TVG/Genehmigung.lean, Fragen/Tierrecht.lean gegen die RIS-Texte (23. 12. 2026), nur gelesen, nicht gebaut.
Einschränkung zu Schritt 1: Beim Auslesen der Fragen waren Teile der Antwort-Docstrings in `Fragen/Tierrecht.lean` schon sichtbar; die Module selbst erst danach.
## Befunde
1. **Klasse 1.** `TTG.exportAlter`, `frage_kalb_ausfuhr`: § 20a Abs 1 sagt „frühestens ab einem Alter von drei Wochen“, also nur eine notwendige Bedingung. Ab 21 Tagen kommt trotzdem `.ja` (richtig: `.offen`, oder der Name sagt „nur Altersgrenze“). Die Frage „Darf das Kalb transportiert werden? Ja“ ist zu weit: „ins Ausland“ kann ein Drittstaat zur Mast oder Schlachtung sein (Abs 5: verboten), dazu Abs 3 (Ruhezeit) und Anhang I der VO.
2. **Klasse 1.** `TVG.erneuteVerwendung`, `schwer_nie_wiederverwendet`, Befund „Schwere Tierversuche …“, `frage_wiederverwendung_schwer`: § 9 Abs 1 beschränkt nur einen neuen Versuch, „für den auch andere, zuvor noch nicht verwendete Tiere verwendet werden könnten“. Die Voraussetzung fehlt (im Kopfzitat durch „…“ ersetzt). Gegenbeispiel: Kommen keine unbenutzten Tiere in Betracht, verbietet Abs 1 nichts, das Modell sagt trotzdem `false`; „nie“ ist falsch.
3. **Klasse 1.** `TTG.zuchttierStrasseDrittstaatZulaessig`: `true` = „zulässig“ auch, wenn Abs 6 gar nicht greift (`strasse` oder `zuchttier` = false; Schlachtrinder nach Brasilien wären „zulässig“, obwohl Abs 5 sie verbieten kann): Schweigen wird zu „erlaubt“. Umgekehrt `false` für einen Nicht-Drittstaat (`true true false "Deutschland"`). Besser „von Abs 6 nicht verboten“ mit Drittstaat als Voraussetzung; auch „Nach Georgien ja“ gilt nur für Abs 6.
4. **Klasse 2.** `TVG.erneuteVerwendung .schwer …` = `false` als feste Antwort: § 9 Abs 2 erlaubt „abweichend von Abs. 1 Z 1“ eine Genehmigung. Als nicht modelliert erklärt, der Ergebnistyp sagt dennoch „nein“.
5. **Klasse 2.** `schlacht_ueber_510_nein`, Befund 1 („nie zulässig“): § 19 (bis zehn Stunden, Inland, Fahrzeuge mit Erleichterungen) und § 21 Abs 1 Z 26 („die in § 19 höchstzulässige Beförderungsdauer“) werden nicht abgegrenzt. Dass § 19 die Grenze des § 18 nicht verlängert, ist eine Lesart und so zu markieren; der Satz gilt nur für § 18.
6. **Klasse 2.** `kaelber_regel_nur_ab_2025`: beweist nur den 31. 12. 2024; „nur ab“ braucht auch `⟨2025,1,1⟩ 25 true false = .nein`.
7. **Klasse 2.** `TVG.verwaltungsstrafbar false = true`: heißt „ist strafbar“, prüft aber nur die Subsidiarität des § 39 Abs 3, nicht ob ein Tatbestand erfüllt ist.
8. **Klasse 3.** `nutztierDauerZulaessig`: § 18 Abs 2 erfasst auch „Legehennen“; ob „am Ende ihrer Nutzungsdauer, die für die Schlachtung vorgesehen sind“ nur die Legehennen oder alle genannten Tiere betrifft, ist offen und nicht als Lesart markiert.
9. **Klasse 3.** TVG Lesart zu § 26 Abs 3: Der Wortlaut „1. …, 2. … und 3. …“ spricht klar für Kumulation; „sagt der Text nicht eindeutig“ nennt das nicht (und lässt bei Z 2 „keine Wiederherstellung“ weg). Die naheliegende Lesart nennen; sonst bleibt die Frist auch bei feststehenden Z 1 bis 3 nur über eine Wertung bestimmbar.
10. **Klasse 3.** `erstreckungWerktage .nein = some 15`: § 26 Abs 5 verlangt komplexen oder interdisziplinären Charakter, Begründung und Mitteilung innerhalb der ursprünglichen Frist; weder Eingabe noch im Docstring oder unter „Nicht modelliert“.
11. **Klasse 3.** `rueckblickendPflichtig true false [.gering]`: § 30 Abs 1 Z 1 („jedenfalls“) gegen Abs 2 („keine … erforderlich“). Der Vorrang der Anordnung ist vertretbar, aber eine nicht markierte Lesart.
12. **Klasse 3.** `hoechststrafe*` / Kopf TTG: die Subsidiarität des § 21 Abs 1 („sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“) fehlt und steht nicht unter „Nicht modelliert“.
13. **Klasse 4.** Docstring `TTG.hoechststrafe` sagt „vor dem 1. 9. 2022 … `none`“, die Funktion gibt `Nat` (das gehört zu `hoechststrafeAm`).
14. **Klasse 4.** TVG Befunde: „Die Verlängerung nach dem Fristablauf“ ist falsch, § 26 Abs 5 Z 3 verlangt die Mitteilung innerhalb der Frist.
15. **Klasse 4.** TVG Befunde: „oder ein gleichwertiger Fall“ kennt § 4 nicht.
16. **Klasse 4.** TTG „Nicht modelliert“: § 20a Abs 2 bis 4 sind nicht „Transporte zu anderen Zwecken als der Schlachtung oder Mast“ (Jungtiere, Ruhezeit, Evaluierung).
17. **Klasse 4.** Fehlende Grenzbeispiele: `schlachtZulaessig` 271, 481 ohne Lenkerpausen, 510 mit; `nutztierDauerZulaessig` 480/481; `exportAlter` am 1. 1. 2025, 31. 8. und 1. 9. 2022; `inKraftAm`/`hoechststrafeAbs1Am` am 1. 1. 2013.
## Schritt 1 Eigene Antworten
- Schlachtrinder 7 h: nur bei Notwendigkeit (§ 18 Abs 1), sonst nein. 270 ja; 271/480 nur bei Notwendigkeit; 481/510 zusätzlich nur mit Lenkerpausen; 511 nein nach § 18 (§ 19 abzugrenzen).
- Kalb 25 Tage: Alter und Gesundheit erfüllt, erlaubt aber nicht schon deshalb (Zielstaat, Zweck, Ruhezeit). 20 Tage nein; 21 und 28 mit Gesundheitsbedingung (28 Lesart); 29 ohne.
- 31. 12. 2024 ohne Bedingung, 1. 1. 2025 mit; 31. 8. 2022 nicht diese Fassung (offen), 1. 9. 2022 diese.
- Zuchtrinder: Georgien nach Abs 6 nicht verboten; Brasilien nur mit nur einer Ruhezeit.
- Strafe Z 26 wiederholt: höchstens 7 500 Euro (Erhöhung um bis zu 50 %, „kann“); 7 500 noch zulässig, darüber nicht.
- Schimpansen: unzulässig (§ 4 Z 5 lit a). Mittel, dann schwer: nein, außer andere unbenutzte Tiere könnten nicht verwendet werden.
- Nur gering ohne Primaten: nein, außer Behördenanordnung. Aufzeichnung fahrlässig wiederholt: 5 000 Euro (Gerichtsdelikt geht vor).
- TVG: 31. 12. 2012 nicht dieses Gesetz, 1. 1. 2013 schon.
## Vergleich
- Schlachtrinder 7 h: gleich. 270/271/480/481/510: gleich; 511: gleich nach § 18, Abgrenzung zu § 19 fehlt (Befund 5).
- Kalb: verschieden (Befund 1). Alter 20/21/28/29: gleich bei der Altersgrenze; `.ja` ab 21 verschieden (Befund 1).
- 31. 12. 2024, 1. 1. 2025, 31. 8. 2022, 1. 9. 2022: gleich (Beispiele fehlen, Befund 17).
- Georgien/Brasilien: gleich in den Fragen, Funktion zu weit (Befund 3). 7 500 Euro: gleich.
- Schimpansen: gleich. Wiederverwendung: verschieden (Befund 2). Rückblick: gleich (Lesart fehlt, Befund 11).
- Aufzeichnung: gleich. 31. 12. 2012 / 1. 1. 2013: gleich.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (Kalb, `exportAlter` sagt ja) | Umbenannt in `TTG.exportAltersbedingung`; Kopf und Docstring sagen: nur die Altersbedingung, nicht die Zulässigkeit des Transports. Frage umformuliert. |
| 2 (§ 9 Abs 1 ohne Bedingung „andere Tiere“) | `TVG.erneuteVerwendung` nimmt `andere` als Tatsache auf; gibt `ja` oder `offen`, nie `nein`. Satz `schwer_nie_ja` ersetzt `schwer_nie_wiederverwendet`. |
| 3 (Georgien/Brasilien: `true` bei Schweigen) | `zuchttierVerbotAbs6` gibt `ja` (verboten), `nein` (ausgenommen) oder `offen` (Abs 6 greift nicht). |
| 4 (`false` als Ergebnis bei Abs 2) | Mit Befund 2 erledigt; Abs 2 steht im Befund und in der Frage. |
| 5 (§ 19 nicht abgegrenzt) | Docstring von `schlacht_ueber_510_nein` und Befund: gilt nur für § 18; § 19 ist Lesart, nicht modelliert. |
| 6 (Kalb 1. 1. 2025 fehlt) | Beispiel `kaelber_regel_nur_ab_2025` enthält beide Seiten. |
| 7 (`verwaltungsstrafbar` klingt nach Tatbestand) | Umbenannt in `verwaltungsuebertretungSubsidiaer`, Docstring sagt: nur Subsidiarität. |
| 8 (Legehennen) | Lesart im Kopf ergänzt. |
| 9 (§ 26 Abs 3 Lesart) | Kumulation als naheliegende Lesart genannt; Eingabe bleibt Wertung. |
| 10 (Erstreckung Abs 5) | Docstring und Nicht-modelliert-Liste; `some 15` als Obergrenze. |
| 11 (Anordnung vor Abs 2) | Lesart im Kopf ergänzt. |
| 12 (Subsidiarität § 21 Abs 1 TTG) | In Nicht modelliert aufgenommen. |
| 13 (Docstring `hoechststrafe`) | Text korrigiert: ohne Stichtag, sonst `hoechststrafeAm`. |
| 14 („Verlängerung nach dem Fristablauf“) | Befund ersetzt: Erstreckung braucht Begründung und Mitteilung. |
| 15 („gleichwertiger Fall“ in § 4) | Gestrichen. |
| 16 (§ 20a Abs 2 bis 4) | Nicht-modelliert-Liste korrigiert. |
| 17 (fehlende Grenzbeispiele) | Ergänzt: 271, 481, 510 (TTG § 18); 481 bei § 18 Abs 2; Kalb 1. 1. 2025 und 31. 8./1. 9. 2022; TVG 31. 12. 2012, 1. 1. 2013. Werktage nicht gerechnet (bewusst). |

Schritt 1 und Vergleich bleiben unverändert im Bericht oben.

## Nachtrag

Seit diesem Bericht geändert, deshalb gelten einzelne Zeilen der Erledigung nicht mehr: `erneuteVerwendung` sagt `nein`, wenn andere Tiere in
Betracht kommen und § 9 Abs 1 Z 2, 3 oder 4 fehlt; die Funktion für den Höchstbetrag am Stichtag im TTG heißt nicht mehr `hoechststrafeAm`
(statt dessen `strafklasseAm` und `mindeststrafeAm`). Siehe den zweiten Bericht `reviews/2026-12-23-tierrecht-bund-tvg-ttg-pr.md`.
