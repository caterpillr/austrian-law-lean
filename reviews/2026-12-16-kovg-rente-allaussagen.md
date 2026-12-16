Gemini nicht verfügbar (Kontingent); Review durch einen Claude-Subagenten.

# Review: KOVG/RenteAllaussagen.lean und drei Fragen in Fragen/Kriegsopfer.lean (16. 12. 2026)

Gegenstand: § 11 Abs 1 und 2 KOVG 1957 (`NOR40094969`), Modell in `KOVG/Rente.lean`, `KOVG/Minderung.lean`,
`Grundlagen/Lebensalter.lean`. Geprüft gegen den Normtext in `.ris-cache/NOR40094969.txt` (kein RIS-Zugriff, kein Netz).
`lake env lean AustrianLawLean/KOVG/RenteAllaussagen.lean` läuft ohne Meldung durch; kein `sorry`, `axiom`, `native_decide`.

## Von Hand nachgerechnet (ohne Beanstandung)

* Hundertsätze: 20 → 10; 22 → none; 25 → Stufe 30 → 20; 70 → 60; 75 → Stufe 80 → 80; 80 → 80; 85 → Stufe 90 → 100;
  100 → 100; 105 → none (`mitumfasst 105 = 110`, `prozentVon 110 = none`). Stimmt mit `beispiele_hundertsaetze`.
* Schritte in Fünferschritten: +10 (20→25, 30→35, 40→45, 50→55, 60→65), 0 (25→30, …, 75→80, 85→90, 90→95, 95→100),
  +20 genau bei 70→75 (60→80) und 80→85 (80→100). `sprung_stellen` und `satz_mono` (Voraussetzungen `20 ≤ a`, `a % 5 = 0`,
  `b % 5 = 0`, `a ≤ b`, `b ≤ 100`) sind richtig; die Induktion braucht `m < 100` und bekommt es.
* `grundrente_genau`, `voll_genau`, `erwerbsunfaehig_gdw_hundert`: Richtung und Grenzen stimmen (85 = Stufe 90; 22 und 105
  haben `none`).
* Beginn der Erhöhung: Geburt 14. 12. 1966 (Mann) → 1. 1. 2027; Geburt 1. 12. 1966 → 1. 12. 2026; Frau 14. 12. 1966 → 1. 1. 2022;
  Geburt 31. 12. → 1. 1. des übernächsten Kalenderjahres der Vollendung (Jahreswechsel richtig); Geburt 1. 1. → 1. 1. (60 bzw. 55 Jahre später).
  Geburt 29. 2. 1968: Frau 1. 3. 2023 (Geburtstag 28. 2. 2023), Mann 1. 3. 2028 (2028 ist Schaltjahr, Geburtstag 29. 2.). Stimmt.
  Der Februar-Fall ergibt dasselbe, wenn man den Geburtstag stattdessen auf den 1. 3. legt und mit Ablauf des Vortags rechnet.
* Wortlaut-Zitate Abs 1 (Satz 2) und Abs 2 stimmen mit dem Cache überein; NOR, Datum "seit 1. 1. 2008" stimmen.
* Hundertsatz 0 wird nirgends als "kein Anspruch" ausgegeben; `satz` ist als Hilfsdefinition ausgewiesen. Fragen 1 bis 3 haben
  ehrliche Antworten (Nein / Datum mit Lesart-Hinweis / Offen).

## Klasse 1 (falsch)

Keine.

## Klasse 2 (irreführend oder Lücke)

**2.1 Lesart der Vollendung im Kopf und in `erhoeht_iff` ist nicht die, die das Ergebnis trägt (Geburt am Monatsersten).**
`RenteAllaussagen.lean`, Kopf (Befund `erhoeht_iff`, Annahme 2) und Docstring `erhoeht_iff`, ebenso die Frage
`frage_sechzig_dezember` ("Lesart: … mit Beginn des Geburtstags") und `site/befunde.md` (Eintrag "KOVG § 11"): Es heißt, das Lebensjahr
sei "mit Beginn des Geburtstags vollendet (`vollendetAmAnfang`, gleichwertig mit Vollendung mit Ablauf des Vortags)". Das stimmt für den
Zeitpunkt der Vollendung, aber nicht für das Ergebnis von Abs 2 ("Monat, der auf die Vollendung folgt"). Wer am 1. 12. 1966 geboren ist,
hat das 60. Lebensjahr nach "Beginn des Geburtstags" am 1. 12. 2026 vollendet; der folgende Monat wäre dann der Jänner 2027. Das Modell
(`erhoehungBeginn`, `beispiele_erhoehung`: 1. 12. 1966 → 1. 12. 2026) rechnet dagegen mit Vollendung am 30. 11. 2026 (Ablauf des
Vortags, VwGH 95/08/0240, so auch der Docstring von `Rente.erhoehungBeginn`). `erhoeht_iff` ist daher nur unter der Ablauf-des-Vortags-
Lesart eine Umsetzung des Wortlauts; die rechte Seite ("`vollendetAmAnfang` am Ersten des Stichtagsmonats") ist eine
Umformulierung, die den Unterschied verdeckt. Für alle Geburtstage außer dem Monatsersten sind beide Lesarten gleich. Vorschlag: im
Kopf, bei `erhoeht_iff` und `frage_sechzig_dezember` die Lesart als "Vollendung mit Ablauf des Vortags des Geburtstags; für Geburt
am Monatsersten beginnt die Erhöhung am Geburtstag selbst" benennen und das Beispiel Geburt 1. 12. als Lesart-Beispiel kennzeichnen
(Unterschied zur Lesart "Beginn des Geburtstags": 1. 12. 2026 gegen 1. 1. 2027). Die Behauptung "gleichwertig" einschränken.

**2.2 "Alle anderen Werte sind nicht geregelt" vermischt "nicht geregelt" mit "kein Anspruch".**
`grundrente_genau` (Docstring: "alle anderen Werte sind nicht geregelt") und der Kopf-Befund `grundrente_genau` ("der Wert 22 ist nicht
geregelt, nicht 'keine Grundrente'"; Annahme 1: "Rohwerte über 100 vH sind nicht geregelt"). `grundrentenProzent m = none` hat drei
Bedeutungen: m < 20 (feststehend keine Grundrente nach § 7 Abs 1 bzw. § 9 Abs 1 Satz 3, z. B. 15 und 19; die Rente selbst fehlt, Modell
`Rente.grundrente_15_keine`), m über 100 (keine Minderung, Eingabefehler) und Zwischenwerte wie 22 (nicht geregelt, Lesart). Nur die
dritte Gruppe ist "nicht geregelt". Die Aussage des Satzes (isSome ↔ …) ist richtig, aber die Prosa darunter sagt für m < 20 das
Gegenteil dessen, was `Rente.lean` und `Minderung.lean` sagen. Vorschlag: Docstring und Befund auf "kein Hundertsatz im Modell; bei
m < 20 steht fest, dass es keine Grundrente gibt, bei Zwischenwerten wie 22 ist es nicht geregelt (Lesart), über 100 ist es keine
Minderung" ändern. Der Satz `rente_ohne_grundrentenstufe` und die Frage 3 sind davon nicht betroffen.

**2.3 Frage `frage_frau_schalttag`: Antwort gibt ein festes Datum, das von der Lesart des Schalttags abhängt.**
`Fragen/Kriegsopfer.lean`, `frage_frau_schalttag`: Die Antwort "Ab 1. 3. 2023" steht im Fettdruck der Antwort, der Hinweis "Lesart
des Modells" erst am Ende. Legt man den Geburtstag in einem Nicht-Schaltjahr auf den 1. 3. und liest die Vollendung mit Beginn des
Geburtstags (siehe 2.1), wäre es der 1. 4. 2023. Das Modell hat dafür keinen Offen-Ausgang. Kein Fehler im Modell, aber die
Antwort sollte "Im Modell: …" einleiten und die Alternative nennen (oder auf die Ablauf-Lesart verweisen, bei der beide Schalttag-Lesarten
auf den 1. 3. führen).

## Klasse 3/4 (Prosa)

**3.1** Docstring `sprung_stellen`, Klammer "(die Stufen 70 und 80 vH liegen dann im Hundertsatz 60 und 80)": gemeint ist wohl
"70 vH hat 60, 75 vH hat 80; 80 vH hat 80, 85 vH hat 100". Wie geschrieben passt sie nur zum ersten Sprung (der zweite führt von 80 auf
100, nicht auf 80) und mischt Rohwert und Stufe. Neu formulieren.

**3.2** Kopf, "Fassung: RIS, geltende Fassung am 16. Dezember 2026": Der Cache (`GF_10008166_2026-12-14.html`, `hash_stand`
2026-12-14 in `stand/KOVG-1957-10008166.json`) und `KOVG/Rente.lean` und `KOVG/Minderung.lean` nennen den 14. Dezember 2026. Das
Modul hat nichts am 16. 12. neu aus dem RIS gelesen; Datum auf den Abrufstand (14. 12.) setzen.

**3.3** Befund `voll_genau` im Kopf: "Der Satz 100 gilt genau ab dem Rohwert 85" gilt für Rohwerte in Fünferschritten (der Satz
setzt `isSome` voraus); dazu die Voraussetzung nennen (sonst liest man es für 86 mit). Ebenso `satz_mono` im Kopf: "zwei Rohwerte in
Fünferschritten" ist dort richtig genannt.

**3.4** Docstring `erhoehung_spaetestens_naechster_monat`: "die Verzögerung beträgt also weniger als ein Monat" ist eine Folgerung
aus dem Satz, nicht sein Inhalt; im Rahmen der Lesart (2.1) gilt sie ab dem Tag der Vollendung, nicht ab dem Geburtstag. Harmlos.

## Zusammenfassung

Das Modul und die Fragen rechnen richtig, alle Sätze sind bewiesen und stimmen mit dem Normtext überein; Hauptpunkt ist die
Benennung der Lesart der Vollendung (2.1), die für den Fall Geburt am Monatsersten nicht "Beginn des Geburtstags" ist.

Anzahl der Funde: Klasse 1: 0; Klasse 2: 3; Klasse 3/4: 4.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Lesart im Kopf, bei `erhoeht_iff`, in `frage_sechzig_dezember` und in `site/befunde.md` auf „Ablauf des Vortags des Geburtstags“ geändert; Geburt am Monatsersten (1. 12. 1966 → 1. 12. 2026, Gegenlesart 1. 1. 2027) ausdrücklich genannt; „gleichwertig“ gestrichen. |
| 2.2 | Docstring `grundrente_genau`, Befund und Annahme 1: drei Bedeutungen von `none` (unter 20 keine Grundrente, über 100 keine Minderung, Zwischenwerte nicht geregelt). |
| 2.3 | Antwort beginnt mit „Im Modell“ und nennt, dass die Gegenlesart (1. 3. als Geburtstag, Ablauf des Vortags) dasselbe Datum ergibt. |
| 3.1 | Klammer in `sprung_stellen` neu: 70→75 (60 auf 80), 80→85 (80 auf 100). |
| 3.2 | Fassung: abgerufen am 14. Dezember 2026. |
| 3.3 | Befund `voll_genau` nennt die Voraussetzung Fünferschritte. |
| 3.4 | Docstring `erhoehung_spaetestens_naechster_monat`: Lesart und Bezugstag genannt. |
