---
titel: PThG 2024 § 55 Abs 4 Z 2 verweist für die Meldepflicht auf den falschen Absatz
bestimmung: § 55 Abs 4 Z 2 Psychotherapiegesetz 2024
art: Verweis auf das falsche Ziel
issue: keines
modul: AustrianLawLean/PsychThG/Berechtigung.lean
kurz: Die Meldepflicht beim Ausscheiden aus der Fachausbildung steht in § 17 Abs 4, die Strafbestimmung verweist auf Abs 5.
---

## Wortlaut

§ 55 Abs 4 Z 2 PThG 2024 (geltende Fassung, `NOR40261826`, ebenso BGBl. I Nr. 49/2024) bestraft, wer „der in § 17 Abs. 5 enthaltenen Meldepflicht“ zuwiderhandelt.

## Die Absätze davor

§ 17 Abs 4 (`NOR40261788`) verlangt, „das Ausscheiden aus der Fachausbildung … nachweislich unverzüglich zu melden“. § 17 Abs 5 enthält keine Meldepflicht: „Bei Ausscheiden aus der Fachausbildung ist die Person aus der Berufsliste (Psychotherapie) zu streichen.“

## Folge

Gemeint ist offenbar § 17 Abs 4. Ob eine Bestrafung wegen der unterlassenen Meldung trotz des Verweises auf Abs 5 möglich ist, ist wegen des Bestimmtheitsgebots offen.

## Rechtsprechung

Nicht gefunden (OGH und VwGH, Normsuche `PThG 2024 §55` und `PThG 2024 §17`, abgefragt am 27. Dezember 2026: je 0 Treffer).

## Was das Modell tut

`PsychThG.Strafen` rechnet den Tatbestand, gibt für die unterlassene Meldung aber nie ein sicheres Ja: Die Strafbarkeit ist `offen`. Die Meldepflicht selbst und die Streichung aus der Berufsliste stehen getrennt davon (`Strafen.ausscheidenGemeldet`, `Strafen.zuStreichen`).
