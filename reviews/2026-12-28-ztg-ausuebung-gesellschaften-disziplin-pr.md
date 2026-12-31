# Gegenprüfung ZTG 2019 , ohne Build, ohne RIS-Abfragen

Ergebnis: Grenztage der Grundfälle (Anzeige, § 16 Z 4, § 21 Abs 4, § 25 Z 2, § 94 Abs 4, §§ 97/105/108), Höchstmaße, § 117 Abs 13 und die neuen Zeilen in site/meldepflichten.md samt `arbeit_ziviltechniker_ruhen` stimmen mit meiner eigenen Lösung überein. „…“-Zitate stimmen mit der Gesamtfassung. Funde: 1 x Klasse 1, 2 x Klasse 2.

## Klasse 1
1. ZTG/Gesellschaft.lean, `vertretungsmacht` (mit `prokura_ohne_wirkung`, Befund „Keine Prokura“).
   § 29 Abs 6: „In einer Ziviltechnikergesellschaft kann die Prokura nicht wirksam erteilt werden.“
   Das Modell gibt `some organ` zurück: jede Person ohne Organstellung hat sicher KEINE Vertretungsmacht, auch mit Handlungsvollmacht oder Einzelvollmacht. Dazu sagt das ZTG nichts. `_prokuraErteilt` ist ein Scheinparameter, der Satz ist `rfl`.
   Fix: `prokuraWirksam (t) : Option Bool := if fassung2021 t then some false else none`; Vertretungsmacht streichen oder `Option Wertung` (organ → `.ja` nur für zulässiges Organ, sonst `.offen`). `frage_prokura`, Befund, Modultabelle und Docstring nachziehen.

## Klasse 2
2. COVID-Sonderregel § 119 fehlt bei allen Fristen außer § 94 (PRUEFBLATT: „119: COVID, außer Kraft, keine Wirkung“).
   § 119 Abs 1 (gespeicherte Fassung W2 vom 27.7.2021): Der Bundesminister kann durch Verordnung eine Hemmung vorsehen, u. a. für §§ 12 Abs 5 und 7, 16 Abs 6, 13 Abs 2, 16 Abs 1 Z 4, 21 Abs 4, 25 Abs 1 Z 2, 97 Abs 2, 108 Abs 2. Laut § 115 Abs 2 bis 5 galt § 119 in Fassungen bis 31.12.2022. § 94 steht NICHT in der Liste.
   Folge: `erlischtDurchKonkurs`, `erlischtMangelsErsatz`, `anzeigeRechtzeitig`, `genehmigungNoetig`, `ablehnungRechtzeitig`, `ausfertigungRechtzeitig` antworten für 2020 bis 2022 sicher (z. B. Konkurseröffnung 1.10.2019, heute 2.10.2020: `.ja`; Anzeige zu Ereignis 1.4.2020 nach 14 Tagen: `.nein`). Ob eine Verordnung erging, ist nicht gelesen.
   Fix: wie `covidOffen` für Läufe im Ermächtigungszeitraum `.offen`, oder mindestens als Annahme und „Nicht modelliert“ in Ausuebung, Erloeschen, Gesellschaft, Disziplinar ausweisen; PRUEFBLATT berichtigen.
3. ZTG/Ausuebung.lean, `dienstHindert`/`darfAusueben`, Annahme (0): Lehrer plus zweites, privates, überschneidendes Dienstverhältnis gibt sicher `.ja`. Die Gegenlesart ist im Kopf genannt, aber fest verdrahtet, und kein Satz zeigt den Unterschied (AGENTS „Offene Lesarten“).
   § 12 Abs 6: „ausgenommen, die als Lehrer … tätig sind“. Fix: `.offen`, wenn `lehrer` und `dienst = .privat true false`; oder Beispielsatz mit beiden Lesarten.

## Klasse 3
4. Disziplinar, `ersatzfreiheitHoechstTage`: `none` für § 36 liest sich als „keine/unbegrenzt“. Hier wirkt § 16 VStG herein (nach meiner Kenntnis höchstens zwei Wochen, wenn nichts anderes bestimmt ist; nicht nachgelesen). Fix: nach Lesen von § 16 Abs 2 VStG `some 14` mit Fundstelle, sonst im Kopf unter „Nicht modelliert“ nennen.
5. Ausuebung, `genehmigungNoetig`: `none` bei Beginn vor 1.7.2019 mit Berufung auf § 117 Abs 11. Der betrifft „anhängige Verfahren nach dem ZTG 1993“, nicht laufende Vertretungen. Fix: Begründung berichtigen (Nichtbeurteilung als eigene Annahme).
6. Erloeschen, `erlischtDurchKonkurs`: Jahrestag an Samstag, Sonntag oder Feiertag, Bestätigung am nächsten Werktag gibt sicher `.ja`; die anderen Fristen des Pakets sind dort `.offen`. „Bestätigt“ (Beschluss oder Rechtskraft) ist auch nicht benannt. Fix: beides als Lesart nennen, freien Tag `.offen`.
7. Kammer, § 117 Abs 13: „Dies gilt auch für Sonderzahlungen“ fehlt im Modell und unter „Nicht modelliert“ (getrennte oder gemeinsame Stufen). Fix: dort eintragen.
8. Kammer, `anteil`: `eigenes > summe` und `summe = 0` liefern still Anteile über 100 % bzw. 0. Fix: `Option` oder Voraussetzung `eigenes ≤ summe`, `0 < summe`.
9. PRUEFBLATT „keine Wirkung“: § 20 Abs 3 und § 21 Abs 3 („Vertretung nur insoweit zulässig, als die Berufsbefugnisse des Vertreters reichen“), § 86 Abs 4 (mit Ruhen oder Erlöschen enden alle Kammerfunktionen) und § 15 Abs 3 (Signaturberechtigung endet bei Ruhen) haben Rechtsfolgen. Fix: modellieren oder unter „Nicht modelliert“ nennen.
10. site/meldepflichten.md: § 16 Abs 9 (Wiederaufnahme „vorher der zuständigen Landeskammer schriftlich anzuzeigen“) ist eine Meldepflicht ohne Zeile. Fix: dritte Zeile; im Kopf von Erloeschen bleibt „ohne genannte Rechtsfolge“.

## Klasse 4
11. Disziplinar, Befund „Zwei Fristen“: „Verfolgbar ist nur, wer … ein eingeleitetes Verfahren hat“ ist falsch; im ersten Jahr ohne Einleitung gibt `verfolgbar` (richtig) `.ja`. Fix: „… wer binnen eines Jahres eingeleitet wird; bis dahin bleibt er verfolgbar“.
12. Sätze, die nur die Definition entfalten, stehen als Befund oder in der Modultabelle: `gesellschaft_keine_verurteilung`, `prokura_ohne_wirkung`, `hoechstmasse`, `kosten_schuldspruch`, `gewicht_ruhend_halb`, `ruhen_wettbewerb`. Fix: im Docstring als ausgewiesen kennzeichnen bzw. aus der Modultabelle nehmen.
13. Erloeschen, `Verurteilung.erfasst`: „Mehr als einjährig“ steht in „…“, ist aber nicht der Wortlaut („mehr als einjährigen“). Fix: ‚…‘.
14. Fragen, `frage_htl_lehrer`: § 12 Abs 6 verlangt eine öffentliche oder mit Öffentlichkeitsrecht ausgestattete Lehranstalt; die Frage setzt das still voraus. Fix: „an einer öffentlichen HTL“.
15. Disziplinar, `ladungRechtzeitig`: Bool ohne Rücksicht auf freie Tage (Rückwärtsfrist), Annahme (1) sagt aber für Tagesfristen „offen“. Fix: Annahme ausnehmen und Lesart nennen. Bei Ablehnung und Anzeigen fehlt, ob `tag` Aufgabe oder Einlangen ist.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `vertretungsmacht` ersetzt durch `prokuraWirksam` (`prokura_nie`); Frage, Kopf und Modultabelle nachgezogen. |
| 2 | Annahme zu § 119 in den Köpfen der vier Module mit Fristen. Ob eine Verordnung erging, ist nicht geprüft (offene Frage). |
| 3 | Lesart bleibt; `lehrer_zweites_dienstverhaeltnis` zeigt den Unterschied zur Gegenlesart am Beispiel. |
| 4, 5 | Docstrings berichtigt; § 16 VStG nicht modelliert. |
| 6 | `erlischtDurchKonkurs`: Bestätigung am Werktag nach freiem Jahrestag ist `offen`. |
| 7, 9 | Unter „Nicht modelliert“ genannt. |
| 8 | `anteilAm` gibt bei unmöglichen Gewichten `none`. |
| 10 | Keine dritte Zeile: § 16 Abs 9 nennt keine Rechtsfolge und bleibt unter „Nicht modelliert“. |
| 11 bis 15 | Text berichtigt, Entfaltungssätze gekennzeichnet bzw. aus Modultabelle und Befunden genommen. |

Keine Funde der Klasse 1 oder 2 offen.
