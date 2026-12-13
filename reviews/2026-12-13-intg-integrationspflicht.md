# Semantische Prüfung: Paket Integrationsgesetz (IntG 2017)

Geprüfte Dateien:
* `AustrianLawLean/IntG/Zielgruppen.lean` (§§ 3 bis 6, 16a, 28 Abs 1 IntG)
* `AustrianLawLean/IntG/Vereinbarung.lean` (§§ 7, 9 bis 12, 14 IntG, ABGB § 21, VwGH-Rechtsprechung)
* `AustrianLawLean/IntG/Strafen.lean` (§ 23 IntG, Dauerdelikt, Verjährung)
* `AustrianLawLean/Fragen/Integration.lean`
* `AustrianLawLean/Faelle/Integrationspflicht.lean`

## Gesamtbefund der Prüfungsschwerpunkte

* **Wörtliche Zitate (Schwerpunkt 1):** Alle in „…“ gesetzten Gesetzes- und Rechtssatzzitate in den Dateiköpfen stimmen wörtlich mit den RIS-Normtexten (`NOR40244535`, `NOR40244536`, `NOR40244537`, `NOR40214329`, `NOR40244544`, `NOR40214347`, `NOR40244538`, `NOR40223172`, `NOR40214333`, `NOR40244540`, `NOR40244541`, `NOR40244542`, `NOR40223173`, `NOR40192976`) und den VwGH-Rechtssätzen überein.
* **Definitionen, Ungleichungen und Arithmetik (Schwerpunkt 2):** Keine verdrehten Ungleichungen, keine Rundungs- oder `Nat`-Subtraktionsfehler. Alle Schwellen („ab dem vollendeten 15. Lebensjahr“, „vor dem 1. Jänner 2015“, „mindestens 5/4/2 Jahre“, „mindestens 32 ECTS“, „mindestens 75 v.H.“, „binnen 18/24 Monaten“, „höchstens zwölf Monate“, Strafrahmen) sind in der richtigen Richtung formalisiert.
* **Lesarten (Schwerpunkt 3):** Alle acht als Lesart gekennzeichneten Festlegungen (Fristende inklusive, Addition von Verlängerungen, Kappung eines Bescheids über zwölf Monate auf zwölf Monate, Hemmung nach § 14 als Addition der Verlängerungsmonate, Abrundung der 50 %-Erstattung in Cent, Höchstsatz nach § 14 Abs 3 als Betragsgrenze in Cent, „noch nicht schulpflichtig“ als Zeitpunkt vor Schulpflichtbeginn, Bindung des „und“ in § 10 Abs 2 Z 5 an die erste Alternative) sind ehrlich als Lesart ausgewiesen und vom Gesetzestext bzw. (bei § 10 Abs 2 Z 5) von VwGH `Ra 2020/19/0447` getragen.
* **Dreiwertigkeit (Schwerpunkt 6):** Alle dreiwertigen Funktionen (`anwendbar4bis6`, `deutschkurs`, `wertekurs`, `mitwirkungspflicht`, `erklaerungspflicht`, `wiederholungZulaessig`, `modul1Erfuellt`, `modul2Erfuellt`, `Gesundheit.modul1`, `Gesundheit.modul2`, `Modul1Fall.ausgenommen`, `Modul1Fall.verzug`, `strafbarAbs1`) lassen offene Wertungen nirgends stillschweigend in `ja` oder `nein` kippen; feststehende Ausschlüsse (`nein` in `und`, `ja` in `oder`) setzen sich vor offenen Wertungen durch.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/IntG/Vereinbarung.lean` — `Modul2Nachweis` / `modul2Erfuellt` (Z. 407–451) und `## Nicht modelliert` (Z. 152–164): § 10 Abs 4 IntG nicht modelliert und nicht deklariert
* **Gesetzestext:** § 10 Abs 4 IntG (`NOR40214333`) lautet parallel zu § 9 Abs 6 IntG: „Die Behörde kann von Amts wegen mit Bescheid feststellen, dass der Drittstaatsangehörige trotz Vorliegen eines Nachweises gemäß Abs. 2 Z 1 das Modul 2 der Integrationsvereinbarung mangels erforderlicher Kenntnisse gemäß § 7 Abs. 2 Z 2 nicht erfüllt hat.“
* **Lean-Code:** Während § 9 Abs 6 IntG in `Modul1Nachweis` über `bescheidNichtErfuellt` (Z. 357) und in `modul1Erfuellt` (Z. 373) ausdrücklich berücksichtigt ist, fehlt die gleichlaufende Ausnahme des § 10 Abs 4 IntG in `Modul2Nachweis` und `modul2Erfuellt` vollständig. Sie ist auch nicht unter `## Nicht modelliert` (Z. 152–164) ausgewiesen.
* **Gegenbeispiel:** Für eine Person mit `oeifNachweis := true` (alle übrigen Wege verneint) und rechtskräftigem Feststellungsbescheid nach § 10 Abs 4 IntG liefert `modul2Erfuellt` dennoch `.ja` statt `.nein` (und über § 9 Abs 4 letzter Satz mittelbar auch die Erfüllung des Moduls 1).

### 3.2 `AustrianLawLean/IntG/Vereinbarung.lean` — `sprachzertifikat_allein_besteht_nicht` (Z. 335–338): Zweiter Teil der Docstring-Behauptung nicht mitbewiesen
* **Behauptung im Docstring (Z. 335–336):** „Ohne Wissen über die Werte ist die Prüfung nicht bestanden, einerlei wie gut die Sprache ist; und wer sie bestanden hat, hat beides nachgewiesen.“
* **Tatsächliche Aussage im Lean-Code (Z. 337):** `theorem sprachzertifikat_allein_besteht_nicht (p : Pruefung) (h : p.werte = false) : p.bestanden = false`.
* **Grund:** Der Satz beweist nur die erste Hälfte (`p.werte = false → p.bestanden = false`). Die zweite Hälfte („wer sie bestanden hat, hat beides nachgewiesen“) wird erst im Folgesatz `bestanden_gdw` (Z. 341) bewiesen.

### 3.3 `AustrianLawLean/IntG/Zielgruppen.lean` — `drittstaat_wertekurs_nur_mit_sozialhilfe` (Z. 210–216) und `altfall_wertekurs_mit_sozialhilfe` (Z. 253–259): „keine Pflicht nach § 6“ lässt `erklaerungspflicht` aus
* **Behauptung im Docstring:**
  * `drittstaat_wertekurs_nur_mit_sozialhilfe` (Z. 210–211): „gibt es nie einen Deutschkurs nach § 4 und keine Pflicht nach § 6“
  * `altfall_wertekurs_mit_sozialhilfe` (Z. 254): „Deutschkurs und Pflicht bleiben ausgeschlossen.“
* **Tatsächliche Aussage im Lean-Code:** Beide Sätze beweisen jeweils nur `mitwirkungspflicht ... = .nein`, aber nicht `erklaerungspflicht ... = .nein` (anders als `vertriebene_nur_deutschkurs`, Z. 202, und `altfall_ohne_deutschkurs_und_pflicht`, Z. 249, die beide Pflichten des § 6 Abs 1 prüfen).

### 3.4 `AustrianLawLean/IntG/Zielgruppen.lean` — `altfall_ohne_deutschkurs_und_pflicht` (Z. 244–251): „gilt alles“ ab 1. 1. 2015 beweist nur den Deutschkurs
* **Behauptung im Docstring (Z. 246):** „Mit Status vom 1. 1. 2015 (erster Tag der Anwendbarkeit) gilt alles.“
* **Tatsächliche Aussage im Lean-Code (Z. 250):** Für `statusZuerkannt := some ⟨2015, 1, 1⟩` wird nur `deutschkurs ... = .ja` bewiesen; `wertekurs ... = .ja`, `mitwirkungspflicht ... .ja = .ja` und `erklaerungspflicht ... = .ja` fehlen im Satz.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/IntG/Zielgruppen.lean` — `## Rechtsprechung` (Z. 42–44): Offengebliebene VwGH-Abfrage zu §§ 4 bis 6 IntG trotz vorhandener Rechtssätze
* **Text (Z. 44):** „Eine eigene Abfrage ‚IntG §4‘, ‚IntG §5‘ und ‚IntG §6‘ wurde nicht gemacht (Stand der Suche: offen).“
* **Grund:** Eine unterlassene Judikatursuche zu den modellierten Kernnormen ist nach dem Prüfstandard ein Fund. Die Abfrage `IntG §4` im RIS liefert tatsächlich zwei VwGH-Rechtssätze (`Ra 2022/10/0012`, `ECLI:AT:VWGH:2023:RA2022100012.L01`, und `Ra 2025/10/0147`, `ECLI:AT:VWGH:2026:RA2025100147.L01`), die §§ 4, 5, 6 Abs 1, 16a und 16c Abs 1 IntG unmittelbar gegeneinander abgrenzen (Teilnahme- und Prüfungspflichten bei Sozialhilfebezug nach § 16c Abs 1 im Unterschied zu § 6 Abs 1).

### 4.2 `AustrianLawLean/IntG/Vereinbarung.lean` — `modul2Erfuellt` (Z. 445–478): Ausgang `.offen` durch kein Beispiel erreicht
* **Befund:** `modul2Erfuellt` liefert Typ `Wertung`, aber alle Beispiele (`modul2_schwellen`, Z. 465–478, sowie `pflichtschulabschluss_traegt_modul2_und_modul1`, Z. 483–490) erreichen nur `.ja` und `.nein`. Der Ausgang `.offen` (z. B. `{ modul2Kein with postsekundaererAbschluss := .offen }`) wird nirgends geprüft.

### 4.3 `AustrianLawLean/IntG/Vereinbarung.lean` — Fehlende beidseitige Absicherung einzelner Grenzen am Übergangspunkt
* **`unmuendigAmEnde` (§ 9 Abs 5 Z 1, Z. 537 und `verzug_beispiele`, Z. 623):** Geprüft wird nur `geburt := ⟨2012, 6, 1⟩` zum Fristende `2026-03-01` (13 Jahre 9 Monate), nicht die scharfe Grenze am 14. Geburtstag.
  * *Vorschlag:* `unmuendigAmEnde ⟨2012, 3, 2⟩ ⟨2026, 3, 1⟩ = true ∧ unmuendigAmEnde ⟨2012, 3, 1⟩ ⟨2026, 3, 1⟩ = false`.
* **`modul2AusnahmeNochNichtSchulpflichtig` (§ 10 Abs 3 Z 1, Z. 532–546):** `ausnahme_noch_nicht_schulpflichtig_beispiele` prüft nur Jahrgänge `2022`, `2018` und `2009` am `2026-12-13`, nicht den Übergang am Schulpflichtbeginn.
  * *Vorschlag:* `modul2AusnahmeNochNichtSchulpflichtig ⟨2022, 6, 1⟩ ⟨2029, 8, 31⟩ = true ∧ modul2AusnahmeNochNichtSchulpflichtig ⟨2022, 6, 1⟩ ⟨2029, 9, 1⟩ = false`.
* **`kostenbeteiligung_grenzen` (§ 14 Abs 2 Z 2 mit Hemmung, Z. 666–674):** Der Docstring nennt als verschobenes Ende den `1. 9. 2027`, der Satz prüft bei `hemmungMonate = 12` aber nur `⟨2026, 9, 2⟩` (`true`) und `⟨2027, 9, 2⟩` (`false`), nicht den Grenztag `⟨2027, 9, 1⟩` (`true`) selbst.
  * *Vorschlag:* `kostenbeteiligung true 75 100 (some ⟨2027, 9, 1⟩) ⟨2025, 3, 1⟩ 12 = true` ergänzen.

### 4.4 `AustrianLawLean/IntG/Vereinbarung.lean` — `ohne_gutachten_keine_ausnahme` (Z. 509–513): Anwendungs-Hinweis fehlt im Satz-Docstring
* **Befund:** Im Dateikopf (Z. 115–116) ist korrekt vermerkt, dass `VwGH Ra 2024/22/0124` und `Ra 2019/22/0046` zu § 10 Abs 3 Z 2 (Modul 2) ergangen sind und für § 9 Abs 5 Z 2 (Modul 1) als „Anwendung, kein eigener Rechtssatz“ übertragen werden. Im Docstring des Satzes `ohne_gutachten_keine_ausnahme` (Z. 509–510), der `g.modul1 = .nein ∧ g.modul2 = .nein` gemeinsam beweist, fehlt dieser Hinweis.

### 4.5 `AustrianLawLean/IntG/Strafen.lean` — `verjaehrung_beginnt_mit_nachholung` (Z. 171–173) und `ohne_nachweis_tat_nicht_beendet` (Z. 175–176): Definitionsentfaltungen nicht ausgewiesen
* **Befund:** Beide Sätze sind reine Entfaltungen von `tatAbs1` (`:= rfl`), tragen aber im Docstring keinen Vermerk „ausgewiesen“ (anders als der unmittelbar darüber stehende Satz `verzug_zeitlos_nach_ablauf`, Z. 155).

### 4.6 `AustrianLawLean/Fragen/Integration.lean` — `frage_zertifikat_reicht_nicht` (Z. 60–66): Nur eine der beiden genannten Alternativen im Satz geprüft
* **Behauptung im Docstring (Z. 62):** „Ein Schulabschluss auf Maturaniveau oder die ‚Rot-Weiß-Rot – Karte‘ würde allerdings genügen (§ 9 Abs 4 Z 3 und 4).“
* **Lean-Code (Z. 63–65):** Geprüft wird nur `modul1Erfuellt { nachweisKein with titel := .rwrKarte } = .ja`, nicht zusätzlich `schulabschluss := .ja` (und im ersten Teil nur `Pruefung.bestanden = false`, nicht direkt `modul1Erfuellt nachweisKein = .nein`).

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 4, Klasse 4: 6

## Erledigung

Prüfer: Gemini 4 Neon (medium). Alle Funde wurden am Code und am RIS-Text nachgelesen.

| Fund | Erledigung |
|---|---|
| 3.1 § 10 Abs 4 IntG fehlt | Richtig (`NOR40214333`, Abs 4 im RIS gelesen). `Modul2Nachweis.bescheidNichtErfuellt` ergänzt, `modul2Erfuellt` nimmt dem Nachweis nach Z 1 dann die Wirkung; Zitat im Kopf; Beispiele in `modul2_schwellen` (Nachweis ja, mit Bescheid nein). |
| 3.2 Docstring `sprachzertifikat_allein_besteht_nicht` | Docstring auf die bewiesene Richtung beschränkt, Umkehrung verweist auf `bestanden_gdw`. |
| 3.3 „keine Pflicht nach § 6“ ohne Erklärungspflicht | `drittstaat_wertekurs_nur_mit_sozialhilfe` und `altfall_wertekurs_mit_sozialhilfe` beweisen jetzt auch `erklaerungspflicht = .nein`; Docstrings angepasst. |
| 3.4 „gilt alles“ ab 1. 1. 2015 | `altfall_ohne_deutschkurs_und_pflicht` beweist jetzt Deutschkurs, Wertekurs, Mitwirkungs- und Erklärungspflicht für den Status vom 1. 1. 2015. |
| 4.1 Abfrage zu §§ 4 bis 6 nicht gemacht | Abfragen am 13. 12. 2026 nachgeholt: Zwei Rechtssätze (Ra 2022/10/0012, Ra 2025/10/0147) zu § 16c Abs 1, im Kopf von `IntG.Zielgruppen` wörtlich zitiert; § 16c unter „Nicht modelliert“ aufgenommen. Die Aussage des Prüfers, die Rechtssätze „grenzten §§ 4, 5, 6 Abs 1, 16a und 16c gegeneinander ab“, ist im Wortlaut enger: Sie vergleichen § 16c Abs 1 mit § 6 Abs 1. |
| 4.2 Ausgang `.offen` von `modul2Erfuellt` ohne Beispiel | Zwei Beispiele in `modul2_schwellen` (offener Studienabschluss allein; mit verfehlter ECTS-Schwelle). |
| 4.3 Grenzen | `unmuendig_grenze_beidseitig` (14. Geburtstag), Schulpflichtbeginn (31. 8. 2028 ja, 1. 9. 2028 nein; die vom Prüfer vorgeschlagenen Daten 2029 treffen nicht zu: Das Kind vom 1. 6. 2022 wird am 1. 6. 2028 sechs, `SchPflG.Schulpflicht.beginn` liefert den 1. 9. 2028; ein falscher Docstring-Text („ab 1. 9. 2029“) wurde dabei ebenfalls berichtigt), und Kostenfrist mit Hemmung am letzten Tag (1. 9. 2027). |
| 4.4 Anwendungshinweis | Docstring von `ohne_gutachten_keine_ausnahme` nennt jetzt: Rechtssätze zu § 10 Abs 3 Z 2, für § 9 Abs 5 Z 2 Anwendung ohne eigenen Rechtssatz. |
| 4.5 nicht ausgewiesene Entfaltungen | `verjaehrung_beginnt_mit_nachholung` und `ohne_nachweis_tat_nicht_beendet` als „ausgewiesen“ gekennzeichnet. |
| 4.6 Frage | `frage_zertifikat_reicht_nicht` prüft jetzt beide Wege (Schulabschluss, RWR-Karte) und `modul1Erfuellt nachweisKein = .nein`. |
