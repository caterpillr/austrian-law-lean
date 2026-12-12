# Review: Dienstleistungsscheckgesetz (DLSG §§ 1, 2 Abs 3, 3 Abs 2, 4, 10)

Datum: 13. 12. 2026. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig vom Autor.

Geprüft: `AustrianLawLean/DLSG/Geltungsbereich.lean`, `AustrianLawLean/DLSG/Scheck.lean`,
`AustrianLawLean/DLSG/Pflichten.lean`, `AustrianLawLean/Fragen/Dienstleistungsscheck.lean`,
`AustrianLawLean/Faelle/Dienstleistungsscheck.lean`, dazu die Integration (`site/befunde.md`, `site/module.md`,
`site/build.py`).

Quellen: Über das Gate selbst nachgelesen: §§ 1, 2, 3, 4, 10 DLSG (Gesetzesnummer 20004105, Fassung vom 13. 12. 2026) und
die VwGH-Rechtssätze zu `DLSG §1` (drei Treffer: Ra 2021/08/0127 L05, Ro 2018/09/0007 J01 und J02). Die Module, Fragen und
der Fall bauen ohne Warnung (`lake build ... --wfail`, 28 Jobs). Die Einträge „in Kraft seit“ und die Änderungsnachweise
(BGBl. I Nr. 30/2014, `NOR40161707`) habe ich nicht gesondert abgefragt.

## Ergebnis in Kürze

* Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung): **keine.** Grenze inklusive (`≤`), Befristung
  (`ja` bis Vortag, `offen` am Tag, `nein` danach), Frist „Ablauf des nächsten Kalendermonates“ und die Rundung
  (`100 * zuschlag ≤ 2 * wert < 100 * zuschlag + 100`) habe ich in beide Richtungen nachgerechnet; sie stimmen mit Gesetz
  und Docstrings überein (z. B. 3333 Cent: Aufschlag 66, UV 36, Verwaltungskosten 30; Frist 31. 1. 2026 bis 28. 2. 2026).
* Klasse 2: **ein** Fund (Erfassung ohne Arbeitsberechtigung widerspricht § 4 Abs 6 und der eigenen Lesart von § 10).
* Klasse 3: **vier** Funde.
* Klasse 4: **sieben** Funde.

Wörtlichkeit: Alle Gesetzeszitate (§ 1 Abs 1 bis 4, § 2 Abs 3 Satz 2, § 3 Abs 2, § 4 Abs 2, 3, 4, 6, § 10) stimmen
Zeichen für Zeichen mit dem RIS-Text überein. Die Wortlaute von Ra 2021/08/0127 (L05), Ro 2018/09/0007 J01 und J02 sind
richtig zitiert, ECLI und Datum stimmen. Keine stillen Tatsachen-Defaults (`Einsatz` hat nur `haushaltstypisch := .offen`),
kein `Wertung` auf `Bool` gepresst, Kleene-Reihenfolge „feststehend schlägt offen“ stimmt (Beispiele
`beispiel_erfasst_und_gegenproben`).

---

## Klasse 2: direkte sachliche Widersprüche

### 2.1 „Nicht arbeitsberechtigt“ macht den Einsatz zu „nicht erfasst“, obwohl § 4 Abs 6, § 10 und die Lesart in `Pflichten` das Gegenteil voraussetzen

* **Dateien:** `DLSG/Geltungsbereich.lean`, `erfasst` (Z. 152 bis 159) und `erfasst_nein_bei_feststehendem_ausschluss`
  (Z. 174); `DLSG/Scheck.lean`, `scheck_gueltig_ohne_berechtigung` (Z. 137) und Befund Z. 43 bis 44; `Fragen/...`,
  `frage_erstmalig_ermahnung`.
* **Behauptung:** Scheck-Befund: „Ein Scheck gilt auch ohne Arbeitsberechtigung, der Einsatz fällt dann aber nicht unter das
  Gesetz (§ 1 Abs 1 und 2 ...)“.
* **Befund:** § 4 Abs 6 („Der Dienstleistungsscheck ist auch gültig, wenn der Arbeitnehmer nicht arbeitsberechtigt ... ist“) und
  § 10 (Ermahnung bzw. Geldstrafe nach dem DLSG) setzen voraus, dass das DLSG auch auf solche Arbeitsverhältnisse anzuwenden
  ist. Das Modell selbst liest in `Pflichten` § 10 so, dass „alle übrigen Merkmale des § 1 Abs 1“ gemeint sind (`uebrigeMerkmale`,
  Spannung im Kopf). In `Geltungsbereich.erfasst` dagegen ist fehlende Arbeitsberechtigung ein Ausschlussgrund. Wer
  `erfasst` für denselben Einsatz berechnet, den `frage_erstmalig_ermahnung` bewertet (unberechtigt, alle übrigen Merkmale
  erfüllt), erhält `nein`, die Folge aber `ermahnung`. Es gibt keine Funktion, die `uebrigeMerkmale` aus dem `Einsatz` ableitet;
  die beiden Module sind nur über die Handeingabe verbunden.
* **Vorschlag:** `erfasst` in zwei Schritte teilen (übrige Merkmale ohne Berechtigung; Berechtigung getrennt), die erste
  Funktion als Eingabe für `folge` verwenden und den Scheck-Befund anpassen (die Spannung auch in `Geltungsbereich` nennen).

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 `scheck_gueltig_ohne_berechtigung` beweist keine Gültigkeit des Schecks

* **Datei:** `DLSG/Scheck.lean`, Z. 135 bis 139; Befund Z. 43; `site/befunde.md` (neuer Eintrag nicht betroffen).
* **Behauptung:** „Die Gültigkeit des Schecks hängt nicht von der Arbeitsberechtigung ab“.
* **Tatsächlich:** Der Satz ist wörtlich `erfasst_nein_bei_feststehendem_ausschluss`; im Modell gibt es kein Prädikat „Scheck
  gültig“. § 4 Abs 6 wird nicht abgebildet, nur als Name geführt. Entweder ein `gueltig`-Prädikat (konstant `true`, als Wortlaut
  ausgewiesen) einführen oder den Satz als „Ausgewiesen: Wiederholung“ kennzeichnen und den Befund auf „nicht modelliert“
  zurückstufen.

### 3.2 `verwaltungskosten_traegt_dienstgeber` beweist nur Arithmetik

* **Datei:** `DLSG/Scheck.lean`, Z. 129 bis 133; Befund Z. 41 bis 42.
* **Behauptung:** „Dienstgeber trägt die Verwaltungskosten (§ 4 Abs 3 Satz 3)“, „den allein der Dienstgeber zahlt“.
* **Tatsächlich:** bewiesen ist `preisFuer e - e.wert = zuschlag e.wert`. Wer zahlt, ist im Modell nicht abgebildet (keine
  Parteien, kein Zahlungsfluss). Der Satzname behauptet mehr, als bewiesen ist.

### 3.3 „Zerteilen hilft nicht“: `entgeltgrenze_teilmenge` beweist die andere Aussage

* **Datei:** `DLSG/Geltungsbereich.lean`, Z. 188 bis 197; Befund Z. 54 bis 55; `beispiel_zwei_arbeitgeber` (Z. 255).
* **Behauptung:** Befundtitel „Zerteilen hilft nicht“, Docstring „Umgekehrt rettet das Zerteilen einer überschrittenen Summe
  keinen Teil“.
* **Tatsächlich:** bewiesen ist nur: Liegt die Summe in der Grenze, liegt jeder Teil darin (Teilsumme ≤ Summe), eine
  Monotonie von Summen. Dass das Zerteilen nicht hilft, ergibt sich aus der Definition (`erfasst` sieht die ganze Liste) und
  höchstens aus dem Beispiel `[400, 400]` gegenüber `[400]`. Der Satz ist trivial und passt nicht zum Titel. Auch „je Arbeitgeber, nicht
  je Arbeitnehmer insgesamt“ (`beispiel_zwei_arbeitgeber`) ist nicht abgebildet: Das Modell hat keinen Arbeitgeber in der
  Eingabe, der Aufrufer wählt die Liste; das Beispiel vergleicht nur zwei Listen.

### 3.4 Rechtssatz J02 auf alle übrigen Merkmale des § 1 Abs 1 übertragen

* **Datei:** `DLSG/Pflichten.lean`, `folge` (Z. 145 bis 150), `ausserhalb_abs1_ist_auslbg` (Z. 169), Befund Z. 58 bis 60,
  Spannung Z. 36 bis 46.
* **Behauptung:** „Rechtsprechungssatz (J02): Fällt das Arbeitsverhältnis nicht unter § 1 Abs 1 (Wertung `nein`) ... § 28 AuslBG“.
* **Tatsächlich:** Der Rechtssatz J02 steht im Zusammenhang mit J01 (Bauarbeiten außen, also dem Merkmal „einfache
  haushaltstypische Dienstleistungen“). Der Wortlaut sagt „nur das Eingehen eines Arbeitsverhältnisses nach § 1 Abs. 1“. Dass jedes
  fehlende Merkmal (Entgeltgrenze überschritten, länger als ein Monat, juristische Person als Arbeitgeber, kein Scheck vereinbart)
  dieselbe Folge hat, ist eine Verallgemeinerung (Analogie, nach AGENTS § 3 zu kennzeichnen), kein Inhalt des Rechtssatzes.
  Auch die Spannungsangabe „Das Modell liest § 10 (wie der VwGH) so, dass alle übrigen Merkmale gemeint sind“ ist nicht im
  Rechtssatz enthalten; „Wörtlich ist § 10 leer“ ist die Folgerung des Autors, nicht des Gerichts. Außerdem ist fraglich, ob
  J02 „über den Wortlaut hinausgeht“, denn § 10 Satz 4 nimmt nur „solche“ Verwaltungsübertretungen von § 28 AuslBG aus; die
  Aussage folgt ohne Weiteres aus dem Gesetzestext. Dann wäre sie Quelle im Kopf, kein Rechtsprechungssatz.

## Klasse 4: kleinere Unschärfen

### 4.1 Befund nennt einen Satz, den es nicht gibt

* `DLSG/Scheck.lean`, Befund Z. 36: `preis_unabhaengig_vom_uv_satz`. Der Satz heißt `zuschlag_unabhaengig_vom_uv_satz`
  (und beweist die Unabhängigkeit des Aufschlags, nicht des Preises). `site/module.md` nennt den richtigen Namen.

### 4.2 Befund auf der Startseite verweist auf den falschen Satz

* `site/befunde.md` (neuer Eintrag): „der Scheck kostet 622,20 Euro (`DLSG.Scheck.preis_zerlegung`)“. `preis_zerlegung` beweist
  die Zerlegung, nicht 622,20 Euro; das zeigt `DLSG.Scheck.beispiel_preis_mit_zuschlaegen`. Dass der Scheck über der Grenze
  liegt, zeigt `beispiel_ueber_grenze_mit_zuschlaegen`; `entgeltgrenze_ohne_zuschlaege` ist nur die entfaltete Definition
  `fuerGrenze`.

### 4.3 `entgeltgrenze_ohne_zuschlaege` ist ein Entfaltungssatz und nicht ausgewiesen

* `DLSG/Geltungsbereich.lean`, Z. 178 bis 186: `fuerGrenze` ist `uebrigesEntgelt`; der Beweis ist `rfl`. Der Docstring nennt VwGH
  Ra 2021/08/0127 als Stütze, das Urteil bestätigt aber nur den Gesetzeswortlaut (der Kopf sagt das zu Recht). Nach AGENTS § 3
  gehört im Docstring der Satz „Ausgewiesen (entfaltet die Definition)“ dazu; der Satz steht auch in der Tabelle der Module als
  Hauptsatz. Ähnlich ist `haushaltstypisch_bauarbeiten_aussen` (Z. 262) eine Rechnung mit Eingabe `.nein`; es gibt keinen Typ für
  die Tätigkeit, der Satz beweist daher nichts über Bauarbeiten, und `frage_hausanbau_verputzen` setzt die Antwort in die Eingabe
  (die Gleichsetzung „Hausanbau außen verputzen = Bauarbeiten an der Außenseite eines Hauses“ ist zudem eine Subsumtion des
  Autors, nicht des VwGH).

### 4.4 Entgelt des Einsatzes in `entgelteImMonat` nicht erzwungen

* `DLSG/Geltungsbereich.lean`, `Einsatz.entgelteImMonat` (Z. 139): Der Docstring verlangt „einschließlich dieses Einsatzes“; der
  Typ erlaubt die leere Liste, dann ist die Grenze stets eingehalten (`summeFuerGrenze [] = 0`). Ein eigenes Feld `entgelt :
  Scheckentgelt` und `entgelteImMonat` für die übrigen Einsätze wäre ehrlicher. Auch das Befristungsende vor dem Beginn
  liefert `offen`, nicht `nein` (ehrlich, aber ein eigener Fall ohne Beispiel).

### 4.5 Fall: Schecks „am 20. Mai“ erhalten

* `Faelle/Dienstleistungsscheck.lean`, Sachverhalt Z. 13 bis 14 und `fall_frist`: Nach § 2 Abs 2 DLSG ist „jeweils unmittelbar
  nach Beendigung der Beschäftigung am jeweiligen Arbeitstag“ mit Scheck zu entlohnen, die Schecks für einen Einsatz vom 5. bis
  20. Mai würden also an den einzelnen Arbeitstagen übergeben. Das Ergebnis der Frist bleibt gleich (alles Mai), aber der
  Sachverhalt widerspricht der Pflicht, auf der die Frist beruht. Besser: „Sie erhält die Schecks jeweils am Arbeitstag, der
  letzte am 20. Mai“.

### 4.6 `frist` und `rechtzeitig` ohne Untergrenze

* `DLSG/Pflichten.lean`, `rechtzeitig` (Z. 96): Eine Abgabe vor dem Erhalt zählt als rechtzeitig (`le abgabe frist`). Harmlos,
  aber der Docstring spricht von „am Tag `abgabe` für am Tag `erhalten` empfangene Schecks“; ein Satz oder Hinweis mit der
  Voraussetzung `erhalten ≤ abgabe` fehlt. Außerdem ist die Rechtsfolge einer verspäteten Übermittlung im Gesetz nicht
  geregelt; das Modell sagt das nicht (nur „rechtzeitig“ als Bool).

### 4.7 Befristung: `plusMonate` mit Klemmregel für Monatsende

* `DLSG/Geltungsbereich.lean`, `hoechstensEinMonat` (Z. 144 bis 148) und `beispiel_befristung_monatsende`: Bei Beginn am 29., 30.
  oder 31. des Monats klemmt `plusMonate` auf den Monatsletzten, und die Wertung `ja` endet dann einen bis drei Tage vor dem
  „entsprechenden“ Tag (31. 1. bis 27. 2. `ja`, 28. 2. `offen`). Das ist als Lesart ausgewiesen und das Beispiel zeigt den
  Fall; nur der Kopf nennt die Klemmregel nicht als eigene Annahme (`§ 902 ABGB` ist nicht herangezogen, und der RIS-Text
  zur Fristberechnung nach Monaten wurde nicht gelesen). Als Hinweis, kein Fehler.

---

## Prüfung der übrigen Punkte (ohne Fund)

* **Nicht-Leerheit:** Jeder Ausgang von `erfasst` (`ja`, `nein`, `offen`), `hoechstensEinMonat` (alle drei) und `folge` (alle
  fünf Konstruktoren) wird von einem Beispiel erreicht (`beispiel_erfasst_und_gegenproben`, `beispiel_befristung_grenzen`,
  `beispiel_folgen`). Die Grenze inklusive ist beidseitig gesichert (`grenze_genau`, `rechtzeitig_grenze`,
  `ermahnung_dann_geldstrafe`, `preis_beispiel` mit 49 und 50 Cent).
* **Rundung:** `zuschlag` rundet nach unten (`wert * 200 / 10000`), der Verwaltungskostenanteil ist der Rest. `zuschlag_zwei_vh`
  beweist genau die im Docstring behauptete Richtung. Dass der Verwaltungskostenanteil bei Krumm-Beträgen größer ist als
  0,9 vH des Entgelts abgerundet wäre (3333 Cent: 30 statt 29 Cent), ist als Lesart ausgewiesen.
* **Fragen:** Alle sieben Fragen stimmen mit den Theoremen überein; die Fachbegriffe sind die des Gesetzes („Entgeltgrenze“,
  „Ablauf des nächsten Kalendermonats“, „erstmalige Übertretung“). Bei `frage_erstmalig_ermahnung` ist die Annahme „übrige
  Merkmale liegen vor“ genannt (siehe 2.1 zur Lücke zu `erfasst`).
* **Integration:** `site/build.py` (`THEMA_GESETZ` mit `DLSG`, `FRAGEN_GRUPPE`), `site/module.md` und `site/befunde.md`
  sind eingetragen; die Spannung in `Pflichten` hat damit ein Zuhause. Siehe 4.2 zum Verweis im Befund.

## Erledigung

Hinweis: Die GPT-Reviewer waren beim Lauf nicht erreichbar; der Bericht stammt von einem frischen Agenten ohne Kontext des Autors.

| Fund | Erledigung |
|---|---|
| Klasse 2: `erfasst` und § 10 | `Geltungsbereich.uebrigeMerkmale` ergänzt (ohne Arbeitsberechtigung, `erfasst_eq`); `Pflichten.folge` nimmt sie als Eingabe, `fall_verputzen` leitet sie aus dem Einsatz ab; J02-Übertragung als Analogie gekennzeichnet |
| Klasse 3: `scheck_gueltig_ohne_berechtigung`, `verwaltungskosten_traegt_dienstgeber`, `entgeltgrenze_teilmenge` | umbenannt bzw. als ausgewiesen gekennzeichnet; Befunde auf das Bewiesene zurückgenommen (§ 4 Abs 6 und Tragung nicht modelliert; Zuordnung zu Arbeitgeber und Monat nicht modelliert) |
| Klasse 4: Satzname, `befunde.md`, Ausweisung, leere Liste, Fall, Untergrenze, Klemmregel | Name korrigiert (`zuschlag_unabhaengig_vom_uv_satz`), Verweis in `site/befunde.md` geändert, Sätze ausgewiesen, leere Liste und Klemmregel im Kopf genannt, Fall: Schecks nach jedem Arbeitstag, `rechtzeitig` mit Untergrenze (Abgabe nicht vor Erhalt) |
