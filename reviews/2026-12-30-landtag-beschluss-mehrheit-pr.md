# Review: Landtage Kärnten, Salzburg, Steiermark (Beschlussfähigkeit und Mehrheiten), 30. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`; nur offline (Gesamttexte der drei Geschäftsordnungen, `.ris-cache/`), ohne Lean-Build.
Einschränkung: Schritt 1 war nicht blind (der erste Lesezugriff zeigte den ganzen Diff samt Modellen). Die Antworten wurden danach am Gesetzestext nachgerechnet.
Die Landesverfassungen (K-LVG, Salzburger L-VG, L-VG Art 25 und 27) lagen nicht vor; höhere Erfordernisse dort sind **nicht geprüft**.

## Eigene Antworten und Grenzzahlen
Dringlichkeit Kärnten (10/5): 4:1 ja, 3:2 nein (von 5 Stimmen mindestens 4). Zweitagesfrist (9 Mitglieder): Anwesenheit ab 6, gewöhnlich ab 5.
Salzburg 12:12 nein. Steiermark, Ausschuss 6: ab 4 anwesend, Landtag ab 3. Untersuchungsausschuss 36: 12 ja, 11 nein. Kärnten 2 Ja, 2 Enthaltungen: nein.
Alle sieben Ergebnisse der Sätze in `Fragen/Landtag.lean` stimmen damit überein. Die Gesetzeszitate „…“ stimmen mit dem Text (`tools/zitate.py` OK).

## Klasse 1
1. `StmkLTGO.ausschussGueltig`: § 34 Abs 11 verlangt „Stimmenmehrheit der **anwesenden** Ausschussmitglieder“. Gerechnet wird `nein < ja`; `a` geht nur in die
   Beschlussfähigkeit ein. `ausschussGueltig 6 6 1 0 = true`, obwohl 1 von 6 Anwesenden keine Mehrheit ist. Gleichwertig nur bei `ja + nein = a`
   (Enthaltung ist nach § 59 Abs 2 unzulässig), was das Modell nicht verlangt. Der Docstring setzt beides gleich („Mehrheit der anwesenden Mitglieder (mehr Ja- als Nein-Stimmen)“).
   Vorschlag: `a < 2 * ja` und `ja + nein ≤ a`, dazu das Beispiel `6 6 1 0 = false`.

## Klasse 2
2. `Fragen/Landtag.lean`, `frage_kaernten_enthaltung`: „stimmen sechs von zehn Mitgliedern ab: zwei dafür, zwei enthalten sich“. Zwei Stimmen fehlen; die Antwort
   spricht von „zwei von vier abgegebenen Stimmen“. Bei sechs Abstimmenden wären es zwei von sechs. Vorschlag: „sechs sind anwesend, vier stimmen ab“ oder vier Enthaltungen (`10 6 2 4`).
3. `StmkLTGO/Beschluss.lean`, `## Befunde`: nennt `untersuchung_drittel`. Diesen Satz gibt es nicht (nur die Definition `untersuchungsEinsetzbar` und ein `example`).
4. `KLTGO/Beschluss.lean`, Kopf: „Abs 5 verlangt die Anwesenheit nur bei der Abstimmung“ steht hinter § 19 Abs 6. § 19 Abs 5 regelt die Wortmeldungen; gemeint ist § 68a Abs 5.

## Klasse 3
5. `Landtag/Mehrheit.lean`, `mindestensDrittel`: Als Beleg steht K-LTGO § 41 Abs 1. Das ist der Minderheitsantrag eines Drittels der **Ausschuss**mitglieder, keine
   Regel über `m` Landtagsmitglieder; das Kärntner Modul benutzt die Funktion nicht. Beleg streichen oder als Ausschussregel kennzeichnen.
6. Steiermark: § 34 Abs 11 („soweit nicht ausdrücklich anderes bestimmt ist“) und § 58 Abs 1 haben Ausnahmen, die unter `## Nicht modelliert` fehlen:
   § 39 Abs 5 (Tagesordnung, zwei Drittel der anwesenden Mitglieder), § 37 Abs 2 (Ausschluss der Öffentlichkeit, zwei Drittel), § 34 Abs 8 (Redezeit im Ausschuss,
   zwei Drittel der Anwesenden), dazu die Abänderung eines Ausschussbeschlusses (Reassumierung: nicht weniger Stimmen als zuvor, sonst zwei Drittel der Anwesenden).
7. Alle `gueltig`-Funktionen nehmen unmögliche Eingaben an (`a > m`, `ja + nein > a`), z. B. `SLTGOG.gueltig .gewoehnlich 36 18 30 0 = true` (AGENTS.md: unmögliche Eingaben abfangen).

## Klasse 4
8. Befund „Enthaltung zählt als Gegenstimme (`gueltig .gewoehnlich 10 6 2 2 = false`)“: Das Beispiel zeigt nur den Gleichstand. Die Umrechnung macht der Aufrufer;
   aussagekräftig wäre das Paar `10 6 2 0 = true` und `10 6 2 2 = false`.
9. `verfassung_impl_mehrAlsHaelfte`: Der Docstring nennt zwei Drittel und Anwesenheit, der Satz folgert nur die einfache Mehrheit. `dringlichkeit_zwei_drittel` ist reines `rfl`, ohne Ausweis als solches.
10. Steiermark, `## Nicht modelliert`: „§ 38 … nur der Grundsatz im Kopf“; im Kopf steht zu § 38 nur die Dokumentnummer.

## `site/beitraege/befunde/Landtag.md`
Alle drei Aussagen halten (Ausschuss/Landtag: §§ 34 Abs 2, 58 Abs 1; Dringlichkeit: § 19 Abs 6; Gleichstand: K § 68a Abs 1, S § 37 Abs 8, St §§ 59 Abs 3, 34 Abs 11).

## Übergangs- und Inkrafttretensbestimmungen
- Kärnten § 83 Abs 1 bis 13: Abs 12 setzt § 68a Abs 3 lit l (LGBl 64/2025) mit 1. 1. 2026 in Kraft (lit l ist nicht modelliert); Abs 13 (§ 32 Abs 1, 1. 1. 2027) berührt nichts.
- Salzburg §§ 93 bis 96: Novellen zu § 51 Abs 1 (1. 8. 2019) und § 29 Abs 1 betreffen keine gerechnete Regel; § 96 (Ausschussgröße, 14. GP) ist ausgelaufen.
- Steiermark §§ 81a, 82, 82a Abs 1 bis 16, 83: § 58 (LGBl 77/2010, 8/2012), § 34 (107/2016) und § 31 (60/2021) sind in den genannten Fassungen erfasst; LGBl 29/2026 berührt sie nicht.
Keine dieser Bestimmungen ändert ein modelliertes Ergebnis für die genannten Fassungen.

## Erledigung

- 1: `ausschussGueltig` verlangt die Mehrheit der Anwesenden
- 2: Frage berichtigt
- 3, 4: Verweise berichtigt
- 5, 6: Beleg gekennzeichnet, Sondermehrheiten genannt
- 7: unmögliche Zählungen abgewiesen (`moeglich`)
- 8 bis 10: nicht geändert (ohne Wirkung auf ein Ergebnis)
