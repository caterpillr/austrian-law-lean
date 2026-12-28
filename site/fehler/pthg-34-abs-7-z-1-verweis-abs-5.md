---
titel: PThG 2024 § 34 Abs 7 Z 1 nennt für den Beginn die Fristen des Abs 5, nicht die der Entscheidung
bestimmung: § 34 Abs 7 Z 1 Psychotherapiegesetz 2024
art: Verweis erfasst die Entscheidungsfristen nicht
issue: keines
modul: AustrianLawLean/PsychThG/Dienstleistung.lean
kurz: Die Fristen für die Entscheidung über die Nachprüfung stehen in § 34 Abs 4, die Regel über den Beginn nennt nur die Fristen des Abs 5.
---

## Wortlaut

§ 34 Abs 7 Z 1 PThG 2024 (geltende Fassung, `NOR40261805`): Die Dienstleistung darf in Fällen der Nachprüfung „nach positiver Entscheidung der für das Gesundheitswesen zuständige Bundesministerin bzw. des für das Gesundheitswesen zuständige Bundesministers oder nach Ablauf der in Abs. 5 angeführten Fristen“ aufgenommen werden.

## Die Absätze davor

§ 34 Abs 4 enthält die Fristen der Behörde: Unterrichtung „innerhalb eines Monats nach vollständiger Meldung“ und Entscheidung „spätestens innerhalb von zwei Monaten nach Vorlage der vollständigen Unterlagen“. § 34 Abs 5 nennt nur eine Frist, die Gelegenheit zur Eignungsprüfung „innerhalb eines Monats ab Zustellung der Entscheidung“, und setzt eine Entscheidung voraus.

## Folge

Verstreicht die Monatsfrist des Abs 5, ohne dass die Behörde die Eignungsprüfung ermöglicht, deckt der Verweis den Beginn nach dem Wortlaut. Sind die Fristen des Abs 4 ohne Entscheidung verstrichen, nennt der Verweis sie nicht; ob die Dienstleistung dann beginnen darf, ist offen. Ob es sich um ein Redaktionsversehen handelt, haben wir nicht belegt; Materialien und Richtlinie sind nicht gelesen.

## Rechtsprechung

Nicht gefunden (OGH und VwGH, Normsuche `PThG 2024 §34`, abgefragt am 28. Dezember 2026: je 0 Treffer).

## Was das Modell tut

`PsychThG.Dienstleistung.beginnZulaessig` gibt nach Ablauf der Fristen des Abs 4 ohne Entscheidung und bei nicht ermöglichter Eignungsprüfung `offen`. Auch im zweiten Fall, den der Wortlaut deckt, bleibt das Modell bei `offen`, weil fraglich ist, ob der Verweis insgesamt so gemeint ist.
