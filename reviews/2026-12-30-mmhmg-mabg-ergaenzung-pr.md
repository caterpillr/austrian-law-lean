# Review vor dem PR: MMHmG und MABG, Ergänzung

Zweite semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig vom ersten Review (nicht gelesen). Keine Rechtsauskunft.

## Geprüft

- `AustrianLawLean/MMHmG/Ergaenzung.lean`, `AustrianLawLean/MABG/Ergaenzung.lean`, `AustrianLawLean/Fragen/GesundheitsberufeMmhmgMabg.lean`, die
  Kommentaränderungen in `MMHmG/Berechtigung.lean`, `MABG/Berechtigung.lean` und `MABG/Ausbildung.lean`, die Zeile „Ohne Aufschulung …“ in
  `site/beitraege/befunde/APneu.md`.
- Geltender Gesetzestext beider Gesetze (die modellierten Paragraphen samt §§ 63, 82, 82a, 89 MMHmG und §§ 26g, 40, 42 MABG), gespeicherte frühere
  Fassungen von § 84 MMHmG und § 40 MABG. Nichts aus dem RIS abgerufen, nichts gebaut; die Gegenbeispiele sind aus den Definitionen abgelesen.
- Entscheidungstexte: VwGH 2005/11/0002 (dazu 2005/11/0055 und 2005/11/0180 in den einschlägigen Absätzen), VwGH Ro 2017/11/0002, VfGH G22/2024.

## Schritt 1: eigene Antworten (vor dem Lesen des Modells)

| Frage | Eigene Antwort | Grenztage |
|---|---|---|
| 35 Stunden Fortbildung in fünf Jahren (Heilmasseurin) | Nein | 39 nein, 40 ja |
| Ärztliches Zeugnis vom 15. 1. 2027, Meldung am 20. 4. 2027 | Nein | 15. 4. ja, 16. 4. nein |
| Drei Berufssitze | Nein | 2 ja |
| Aufschulung als gewerblicher Masseur 2027 nach § 84 | Nein; der Weg über §§ 26 und 50 ff bleibt, ebenso § 84 Abs 7 | 31. 12. 2009 ja |
| Ordinationsassistenz ohne Berechtigung, bis 5 000 Euro | Ja; der Vorrang des Gerichts folgt beim MABG nur aus § 22 Abs 1 VStG | |
| 50 Stunden in fünf Jahren (Trainingstherapie) | Nein (Zeitraum ab 1. 1. 2025) | 60 ja |

Alle sechs Antworten stimmen mit dem Modell überein. An Ausnahmen und Schlussteilen fielen in Schritt 1 auf: § 63 Abs 2 MMHmG (partieller Zugang
ohne Masseurberuf), § 82a Abs 2 MMHmG (spätere Absolventen), § 69 Abs 3 MMHmG (Beginn während der Ausbildung), § 26g Abs 4 MABG.

## Befunde

Klassen: 1 falsches Rechtsergebnis; 2 fehlende Voraussetzung oder Überzeichnung; 3 und 4 kleinere Unschärfen.

| Nr | Kl | Datei, Deklaration | Was ist falsch | Beispiel | Vorschlag |
|---|---|---|---|---|---|
| 1 | 1 | `MMHmG/Ergaenzung.lean`, `spezialBeginnZulaessig` | Verlangt stets `masseur`. § 69 Abs 3 (ebenso §§ 70 Abs 3, 70a Abs 3): „sofern die Ausbildung zum medizinischen Masseur in einem durchgeführt wird, nach Absolvierung der Ausbildungsinhalte des Moduls A, begonnen werden“. Wer in dieser Lage ist, ist noch nicht medizinischer Masseur. | `⟨2026,12,30⟩ .elektro false true false false` ergibt `nein`; der Text erlaubt den Beginn | Eingabe „in Ausbildung zum medizinischen Masseur in einem“ ergänzen; mit `modulA` genügt sie anstelle von `masseur`. Die Spannung zu § 68 Abs 1 („Medizinische Masseure und Heilmasseure können …“) in den Lesarten nennen, sonst `offen`. |
| 2 | 1 | `MMHmG/Ergaenzung.lean`, `Spezialist`, `spezialW` | Der partielle Zugang nach § 63 Abs 2 fehlt. Er steht Personen „ohne Qualifikation als medizinischer Masseur oder Heilmasseur“ zu („ist … ein partieller Zugang zu der entsprechenden Spezialqualifikation zu gewähren“). § 63 steht auch nicht unter „Nicht modelliert“. | Person mit Bescheid über den partiellen Zugang, `medMasseur := false`, `heilmasseur := false`: `nein` | Feld „partieller Zugang nach § 63 Abs 2 gewährt“, je Spezialqualifikation `ja` (nach Entziehung `nein`). `durchfuehrung` bleibt `none`, weil § 62 Abs 3 und 4 diese Personen nicht nennen; das im Docstring sagen. |
| 3 | 2 | `MMHmG/Ergaenzung.lean`, `Spezialist.heilbademeister`, `uebergangsWeg`, `elektroOhnePruefungW` | Eingabe und Docstring verlangen den Titel „beim Inkrafttreten“. § 82a Abs 2: „Für Absolventen dieser Ausbildung sind die §§ 80 bis 82 anzuwenden“ (beim Inkrafttreten laufende, danach abgeschlossene Ausbildungen). Ihnen fehlt damit die Hydro- und Balneotherapie nach § 80 Abs 2. Das Prüfblatt des Pakets sagt zu §§ 82, 82a „keine Wirkung auf die neuen Funktionen“; für § 82a trifft das nicht zu. `MMHmG/Berechtigung.lean` nennt § 82a nur für den Beruf selbst. | Abschluss Mitte 2003 nach § 82a, nach dem Feld-Docstring `heilbademeister := false`: `spezialW … .hydro` ergibt ohne Nachweis `nein` | Docstrings auf „beim Inkrafttreten oder Absolvent nach § 82a Abs 2“ erweitern und `@nicht-modelliert` bzw. `@key` für § 82a setzen. |
| 4 | 3 | `MABG/Ergaenzung.lean`, `gipsAntragW` | Sind beide Wege gesetzt, ergibt ein Stichtag vor dem 25. 4. 2014 `offen`, obwohl der Weg des Abs 1 feststeht (feststehend schlägt offen). | `{ musterGips with nach35b := true }` am 1. 1. 2014: `offen`, richtig `ja` | `offen` nur, wenn `operationsgehilfeOderPflege = false`. |
| 5 | 3 | `MMHmG/Ergaenzung.lean`, `Gewerblich.pruefungNach1986` | § 84 Abs 1 verlangt den Nachweis durch die Prüfung „zum Zeitpunkt des In-Kraft-Tretens“. Der Docstring nennt nur „nach dem 1. 10. 1986“; eine Prüfung von 2005 öffnete Abs 1. | Prüfung 2005, sechs Jahre Ausübung: `aufschulungZulaessigW` `ja` | Docstring: „nach dem 1. 10. 1986 und bis zum Inkrafttreten“. |
| 6 | 3 | `MABG/Ergaenzung.lean`, `otaAuszubildendeNichtEntgegen`; „Nicht modelliert“ | § 26g Abs 4 (Ausbildung im Dienstverhältnis: berufsmäßig „unter Anleitung und Aufsicht“, ohne das Wort Anordnung, „sofern und soweit“ Kenntnisse vorliegen) wird weder modelliert noch genannt. Die Funktion antwortet für diese Auszubildenden ohne Anordnung `nein`; der Docstring deckt nur Abs 2. | `… true false true` | § 26g unter „Nicht modelliert“ und im Docstring als nicht erfassten zweiten Weg nennen. |
| 7 | 4 | `MMHmG/Ergaenzung.lean`, `beginn_ohne_entscheidung_nach_zwei_monaten` | Der Name klingt nach einem Allsatz; bewiesen sind zwei Tage zu einer Meldung, der zweite liegt nach zwei Wochen. | | Umbenennen (etwa `beispiel_beginn_ohne_entscheidung`) oder allgemein beweisen. |
| 8 | 4 | `alle_taten_gleicher_rahmen_mmhmg`, `alle_taten_gleicher_rahmen_mab`, `versuch_gleicher_rahmen_mab` | `rfl`-Sätze, im Docstring nicht als ausgewiesen gekennzeichnet. | | „ausgewiesen“ ergänzen. |
| 9 | 4 | `MABG/Ergaenzung.lean`, `@key p16/abs5` | Der dritte Satz („§ 6 Dienstleistungsgesetz … ist anzuwenden“) ist weder modelliert noch genannt. | | Unter „Nicht modelliert“ aufnehmen. |

## Rechtsprechung und Befund

- **VwGH 2005/11/0002** trägt Modul, Spannung und die Befundzeile „Ohne Aufschulung …“: Der Erwägungsteil legt § 84 Abs 7 in der bereinigten Fassung so
  aus, dass die Ausübung ohne Aufschulung neben dem Leistungsnachweis die Voraussetzungen des § 84 Abs 1 bzw. Abs 2 verlangt; das Zitat steht so im Text.
  Die Entscheidung erging zur damaligen Aufschulungsfrist (31. 12. 2007), was die Aussage nicht berührt. 2005/11/0055 und 2005/11/0180 folgen ihr.
- **VwGH Ro 2017/11/0002** bestimmt die örtliche Zuständigkeit nach § 3 Z 2 AVG, wie das Modul sagt; nebenbei bestätigt er die Lesart zu § 38 Abs 1 bis 4.
- **VfGH G22/2024** (Zurückweisung, Begründung) sagt wörtlich, was `heilmasseureAnstellenW` und der Docstring verwenden. Zu nicht freiberuflich Tätigen
  äußert er sich nicht; `offen` ist richtig.

## Stichproben aus dem Prüfblatt

- MMHmG §§ 82, 82a: § 82 betrifft nur den Beruf des medizinischen Masseurs; § 82a wirkt auf die neuen Funktionen (Fund 3).
- MMHmG § 3a: Anzeigepflicht; § 78 Abs 1 Z 3 nennt § 3a nicht. Keine Wirkung, bestätigt.
- MABG § 2: Verweise in der geltenden Fassung. Keine Wirkung, bestätigt.

## Ohne Fund

Die Grenztage zu § 2 Abs 2, § 3 Abs 3, §§ 44, 46, 46a, 81, 84, 86 MMHmG und §§ 16, 36, 38, 40 MABG, die Stundenzahlen (§§ 52, 69 bis 70a, 84 Abs 3 MMHmG,
§ 26f MABG) und die Strafrahmen entsprechen dem Text.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 1 | `spezialBeginnZulaessig` nimmt die in einem durchgeführte Ausbildung als Eingabe und gibt dort `offen` (§ 68 Abs 1 nennt nur Masseure). |
| 2 | Feld `partiellerZugang` (§ 63 Abs 2) ergänzt. |
| 3 | § 82a Abs 2 bei den Übergangswegen genannt, Abs 1 unter „Nicht modelliert“. |
| 4 | `gipsAntragW` ist nur offen, wenn der erste Weg fehlt. |
| 5 | Feldkommentar zur Befähigungsprüfung berichtigt. |
| 6 | § 26g Abs 4 im Doc-Kommentar und unter „Nicht modelliert“ genannt. |
| 7 | Satz umbenannt in `beginn_ohne_entscheidung_beispieltage`. |
| 8 | Die drei `rfl`-Sätze als ausgewiesen gekennzeichnet. |
| 9 | § 6 Dienstleistungsgesetz unter „Nicht modelliert“. |
