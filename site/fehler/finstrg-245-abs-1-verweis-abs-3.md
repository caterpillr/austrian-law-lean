---
titel: § 245 Abs 1 FinStrG verweist auf Abs. 3
bestimmung: § 245 Abs 1 Finanzstrafgesetz (FinStrG)
art: Verweis auf das falsche Ziel (Gliederung geändert, Verweis nicht nachgezogen)
issue: keines
modul: AustrianLawLean/FinStrG/GerichtNebenbeteiligte.lean
kurz: Wird eine Sache wegen eines Finanzvergehens für verfallen erklärt und der gefundene Täter später nicht schuldig gesprochen, entschädigt der Bund bestimmte Personen. Für die Frage, wer das ist, verweist das Gesetz auf den falschen Absatz.
---

## Wortlaut

* **§ 245 Abs 1 FinStrG** (`NOR40144971`): „Werden die Täter oder andere an der Tat Beteiligte später entdeckt, aber des Finanzvergehens nicht schuldig erkannt, so sind jene Personen, die durch den Verfall vermögensrechtliche Nachteile erlitten haben (Abs. 3), vom Bund für vermögensrechtliche Nachteile zu entschädigen.“
* **§ 245 Abs 2 FinStrG:** „Klagsberechtigt sind die früheren Eigentümer der verfallenen Gegenstände und Personen, deren Pfand- oder Zurückbehaltungsrechte an den verfallenen Gegenständen nicht anerkannt worden sind.“
* **§ 245 Abs 3 FinStrG:** „Für die Auseinandersetzung zwischen dem Entschädigungswerber und dem Bund sind die §§ 9 und 12 des Strafrechtlichen Entschädigungsgesetzes 2005 (StEG 2005), BGBl. I Nr. 125/2004, dem Sinne nach anzuwenden.“

## Was ungereimt ist

Abs 3 nennt keine Personen, er regelt das Verfahren gegen den Bund. Die geschädigten Personen nennt Abs 2. Das zeigt auch die frühere Fassung. Am Ergebnis ändert der Verweis nichts.

## Fassungsgeschichte

* **1. Jänner 1976:** § 245 (`NOR12043278`) hatte drei Absätze. Abs 1 verwies auf Abs 3, und dort standen die Personen: „Antragsberechtigt sind die früheren Eigentümer der verfallenen Gegenstände und Personen, deren Pfand- oder Zurückbehaltungsrechte an den verfallenen Gegenständen nicht anerkannt worden sind.“ Der Verweis war richtig.
* **12. Jänner 2013:** Mit BGBl. I Nr. 14/2013 entfiel der frühere Abs 2 (Entscheidung auf Antrag, wenn kein Verfahren eingeleitet wird). Die Personen stehen seither in Abs 2, ein neuer Abs 3 verweist auf das StEG 2005. Der Klammerverweis in Abs 1 blieb.

## Aussage der Materialien

Die Erläuterungen zur Regierungsvorlage 2007 BlgNR XXIV. GP (zu Z 70 und 72) sagen nur, die Bestimmungen sollten an das Strafrechtliche Entschädigungsgesetz 2005 angepasst werden. Den Verweis sprechen sie nicht an.

Rechtsprechung: keine gefunden (RIS am 24. Dezember 2026, Norm § 245 FinStrG: VwGH, Justiz und VfGH ohne Treffer). Das Bundesfinanzgericht ist nicht durchsucht.

## Was das Modell tut

`entschaedigung245` in `FinStrG.GerichtNebenbeteiligte` liest den Verweis als Abs 2: Entschädigt werden frühere Eigentümer und Personen mit nicht anerkanntem Pfand- oder Zurückbehaltungsrecht.
