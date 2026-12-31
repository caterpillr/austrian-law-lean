# Review: Kinder- und Jugendhilfe, Kärnten (K-KJHKV) und Salzburg (Wohnformen-Verordnung), 31. Dezember 2026

## Methode

Zwei Schritte: zuerst nur die Normtexte (Gesamtfassungen, gespeicherte Abschrift) und die Signaturen, eigene Lösung der Grenzfälle; danach Module und Fragen verglichen. Keine RIS- oder Webabfrage, kein Lean-Lauf, keine Module geändert. K = `AustrianLawLean/KrntKJHKV/Kraefte.lean`, S = `AustrianLawLean/SbgKJHWV/Wohnformen.lean`, F = `AustrianLawLean/Fragen/KjhVerordnungenRest.lean`.

## Befunde

| Funktion | Stelle | Befund |
| --- | --- | --- |
| **Klasse 1** | | |
| `frage_einfuehrung_kaernten`, `einfuehrungslehrgang` (F, K) | § 17 Abs 6, 7 | Wer am 31. 1. 2024 begonnen hat und am 1. 7. 2024 eingesetzt war, ist von § 4 ausgenommen. Die Antwort „Ja“ ist falsch; die Beispiele mit `⟨2024, 1, 31⟩` und `uebergang := false` behaupten für diese Person `versaeumt`. Bei Beginn nach dem 1. 7. 2024 und vor dem 1. 7. 2025 gilt statt drei Jahren der 1. 7. 2028 („zwei Jahre“ vor heute fällt darunter). Ebenso § 16 Abs 6: 1. 7. 2027 (Beispiel mit Beginn 1. 1. 2025 liefe im Modell schon am 1. 1. 2027 ab). Abhilfe: Übergang aus dem Beginn ableiten oder Beispiele und Frage auf Beginn ab 1. 7. 2025 stellen. |
| `plaetzeWohngemeinschaft`, `plaetzeIntensiv` (S) | § 4 Abs 3 lit a, d | „sind acht“ bzw. „sind sechs Betreuungsplätze zu bewilligen“ ist eine feste Zahl, keine Mindestzahl (anders lit c „mindestens vier“). Das Modell sagt `ja` für 9, 30 oder 7 und mehr Intensivplätze. Höchstens `ja` bei genau 8 bzw. 6; darüber `offen` (lit a, geringfügige Abweichung) bzw. `nein`/`offen`. |
| `plaetzeWohngemeinschaft`, `frage_wg_plaetze_salzburg` (S, F) | § 4 Abs 3 lit a Satz 3 | „Geringfügige Abweichungen können außerdem … vorübergehend zugelassen werden“ fehlt ganz. 7 Plätze mit `laendlich := .nein` ergibt `nein`; Docstring und Antwort behaupten, unterschritten werde „nur“ in ländlichen Gebieten. |
| **Klasse 2** | | |
| `auslastungOk` (S) | § 7 Abs 2 | Die Prozentzahl ist die Auslastung, bei der die Kosten gedeckt sein müssen („in folgendem Ausmaß“), keine Mindestannahme. Eine Kalkulation mit 100 % deckt bei 97 % nicht, das Modell sagt aber `ja`. Über 97 bzw. 94: `nein` oder `offen`. |
| `istFachkraft`, `stellvertretung` (K) | § 17 Abs 1 bis 3 | Übergangspersonen (bis zum Ablauf der vier Jahre ab 1. 7. 2023, also heute noch) bleiben Fachkraft bzw. Leitung oder Stellvertretung; Abs 3 hebt Ausschlüsse der §§ 10 bis 12 auf. Funktionen liefern `nein` ohne Eingabe oder Hinweis; „Nicht modelliert“ nennt nur Abs 6 und 7. |
| `wegAbs7` (K) | § 3 Abs 7 | Unter 120 Monaten steht fest, dass dieser Weg ausscheidet; das Modell gibt `offen`. Damit ist `istFachkraft .nein .nein (wegAbs7 0)` offen statt nein (das Beispiel mit `.nein .nein .nein` ist so nie erreichbar). |
| `allgemeineAusbildung` (K) | § 3 Abs 1 | „in der Republik Österreich … abgeschlossen“ fehlt: ausländische Abschlüsse (§ 3 Abs 6, §§ 15, 17) bekommen `ja`, ohne Eingabe und ohne Hinweis. |
| `frage_elementarpaedagogik_kaernten` (F) | § 3 Abs 6, 7 | „Nein, nicht allgemein“ verschweigt die Wege nach Abs 7 (10 Jahre Erfahrung) und Abs 6, die auch Elementarpädagoginnen offenstehen; der Satz zeigt nur Abs 1. |
| `fristPflicht` (K) | § 4 Abs 1, 3, § 16 Abs 6 | `erfuellt` hängt nur an der Zahl der Einheiten am Stichtag: nach Fristablauf nachgeholte Einheiten heißen `erfuellt`. Eingabe als „innerhalb der Frist besucht“ benennen oder Datum führen. |
| **Klasse 3** | | |
| Docstring `allgemeineAusbildung` (K) | §§ 8 bis 12 | „Die Sonderregeln der §§ 5 bis 13 stehen in eigenen Funktionen“ stimmt nicht: § 8 Abs 1, §§ 9, 10, 11, § 12 Abs 1 fehlen (Pädagogik ergibt `ja`, obwohl Schulsozialarbeit nur Z 1 zulässt). |
| Kopf „Jahrestag bei Fristen“, `frage_einfuehrung_kaernten` (K, F) | § 4 Abs 1 | „endet am Tag vor dem Jahrestag“ widerspricht § 902 Abs 2 ABGB (gleiche Zahl, also Jahrestag). Die Antwort „bis zum dritten Jahrestag … nicht rechtzeitig“ lässt die `offen`-Tage weg. |
| Kopf „Nicht modelliert“, `zweiDrittelAusbildung` (K) | § 14 Abs 1, 3 | Abs 3 wird als „Psychotherapie in Ausbildung“ beschrieben; er schließt Abs 1 für §§ 5, 6 Abs 2, 7 Abs 1, 8 Abs 1, 9 Abs 1, 11, 12 aus. Anleitung und Reflexionsgespräch (Abs 1) sind nicht als fehlend genannt. |
| Kopf „Geltungsbeginn“, `abgabeRechtzeitig` (S) | § 22 Abs 1, 5 | § 17 Abs 2 wurde nicht durch LGBl 80/2020 geändert (Abs 5 nennt § 17 Abs 3), sondern zuletzt 2007 (Abs 1). Die Sperre vor 1. 8. 2020 ist vorsichtig, die Begründung falsch. |
| `frage_inkraft_salzburg` (F) | § 21 Abs 1 | Fragt im Präsens nach einer Kundmachung am 15. Juli (Satz: 2025), obwohl die Verordnung längst gilt; Novellen richten sich nach § 22. Als Rechenbeispiel kennzeichnen. |
| **Klasse 4** | | |
| `frage_abgabe_salzburg` (F) | § 17 Abs 2 | Antwort nennt 1. und 2. Juli `offen`, der Satz beweist nur 30. Juni und 3. Juli (Beispiele in S decken es). |
| Fragen (F) | | Die W-Fragen (Strafregister, Abgabe, Inkrafttreten) beginnen nicht mit Ja, Nein oder Offen; keine Änderung nötig. |
| `verurteilungAusschluss` (K) | § 2 Abs 3 | Die Vermutung der Eignung ohne begründete Hinweise ist nicht erwähnt; `offen` ist vorsichtig. |

## Gegenprobe der Fristen

- § 4 Abs 1 (Beginn T, Jahrestag J): J−1 läuft; J noch in der Frist (Modell `offen`, vorsichtig); J+1 bis J+3 nur bei Wochenende oder Feiertag offen (Modell `offen`); J+4 versäumt. Deckt sich, abgesehen vom Übergang (Klasse 1).
- § 17 Abs 2: 30. 6. rechtzeitig; 1. und 2. 7. nur bei Wochenende offen (30. 6. 2029 ist Samstag; 2027 ist es ein Mittwoch), Modell stets `offen`; 3. 7. zu spät.
- § 3 (3 und 10 Jahre), § 4 Abs 3 lit b, c, 5 % (genau 5 % zulässig), § 6 Abs 2, § 10 Abs 2: Zahlen und Ränder stimmen.
- Die geprüften „…“-Zitate in K und S stehen so im Normtext.

## Nicht geprüft

Kein Build (Beweise, `decide`-Beispiele), keine Rechtsprechung, Materialien oder Dokumentnummern, keine Fassungsgeschichte außer § 22 im Text; §§ 8 bis 15 Salzburg nur überflogen; Modultabellen, `stand/` und Webseite nicht angesehen.

## Erledigung

| Befund | Was geschehen ist |
| --- | --- |
| K Klasse 1: Übergang § 17 Abs 6, 7 bei Beginn vor 1. 7. 2025 | behoben: Funktion `uebergangsfall`; alle vier Fristfunktionen geben für diesen Beginn `offen` (außer wenn die Einheiten reichen). Frage auf Beginn August 2025 umgestellt, Beispiel für den Übergangsfall ergänzt. § 16 Abs 6 ebenso. Die 2027/2028-Sonderfristen bleiben nicht gerechnet (im Kopf). |
| S Klasse 1: „sind acht/sechs zu bewilligen“ als Mindestzahl | behoben: genau 8 bzw. 6 ergibt `ja`, mehr `offen`, weniger nach Ausnahme. Beispiele und Frage angepasst. |
| S Klasse 1: geringfügige Abweichung (Satz 3) fehlt | behoben: zweite Wertung `geringfuegig`; Docstring, Kopf und Frage nennen beide Wege. |
| S Klasse 2: Auslastung als Mindestannahme | behoben: genau die Zahl `ja`, höher `offen`, niedriger `nein` (Krise: Schlussteil). |
| K Klasse 2: § 17 Abs 1 bis 3 nicht genannt | Kopf ergänzt: die Eingaben `istFachkraft` und `stellvertretung` müssen die Übergangspersonen schon enthalten; nicht gerechnet. |
| K Klasse 2: `wegAbs7` gibt `offen` statt `nein` unter 120 Monaten | nicht geändert: § 3 Abs 7 ist hinreichend, nicht notwendig (Abs 1 und 6 bleiben möglich). Begründung im Docstring. |
| K Klasse 2: ausländische Abschlüsse (§ 3 Abs 1, §§ 15, 17) | Docstring ergänzt (nur österreichische Abschlüsse im Modell). Eine Eingabe „im Inland abgeschlossen“ ist offen, siehe PR.md. |
| K Klasse 2: nachgeholte Einheiten nach Fristablauf | Docstring und Kopf: `einheiten` sind die innerhalb der Frist besuchten. |
| K Klasse 2: Frage Elementarpädagogik verschweigt Abs 6 und 7 | Antwort ergänzt (zehn Jahre Berufserfahrung reichen, § 3 Abs 7). |
| K Klasse 3: Docstring `allgemeineAusbildung` „§§ 5 bis 13 in eigenen Funktionen“ | korrigiert: §§ 8 bis 12 nicht gerechnet, Hinweis auf ausländische Abschlüsse. |
| K Klasse 3: „Tag vor dem Jahrestag“ (§ 902 ABGB) | Lesart im Kopf neu gefasst: am Jahrestag und drei Tage danach `offen`; ob mit dem Jahrestag oder am Tag davor, ist nicht nachgelesen. |
| K Klasse 3: `zweiDrittelAusbildung`, § 14 Abs 3 | offen: Der Absatz schließt Abs 1 für einige Personen aus; im Kopf nicht ergänzt. Siehe PR.md. |
| S Klasse 3: § 17 Abs 2 „seit 1. August 2020“ | Begründung korrigiert: die Sperre vor 2020 ist „Fassungen nicht gelesen“. |
| F Klasse 3: Frage Inkrafttreten im Präsens | als Rechenbeispiel gekennzeichnet. |
| F Klasse 4: Frage Abgabe nennt 1. und 2. Juli | Beweis um den 1. Juli ergänzt; den 2. Juli zeigen die Beispiele im Modul. |
| K Klasse 4: § 2 Abs 3 Vermutung der Eignung | nicht geändert: `offen` ist vorsichtig und im Kopf nicht genannt; Klasse 4. |
| F Klasse 4: W-Fragen beginnen nicht mit Ja/Nein/Offen | nicht geändert (Form der Fragen, Klasse 4). |
