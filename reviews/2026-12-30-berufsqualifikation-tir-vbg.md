# Review 2026-12-30: berufsqualifikation-tir-vbg

Zuerst Gesetzestext (TirEUBAG §§ 7 bis 10, 13 bis 17, 19, 22, 35; VbgLDBG §§ 20 bis 26, 29) und eigene Antworten auf die Fragen, dann die
Änderung. Kein Netz, kein RIS, Lean nicht gebaut. Rechtsprechung nicht geprüft.

## Befunde

**1-A (Klasse 1)** `TirEUBAG/Berufsausweis.lean`: `ausweisQualifikation`, Befähigungsnachweis für einen Beruf der höchsten Stufe.
`massnahme` fragt nur nach einer Maßnahme nach § 8 Abs 2 bis 4. Bei Ausbildung `a` und Beruf `e` gibt es keine, sondern die Abweisung
nach § 8 Abs 5. Mit `paragraf7 = .ja`, `rahmen = .nein`, `massnahme = .nein` folgt `some .ausstellen`, für dieselbe Person, die nach
`auflage .a .e` abzuweisen ist (`frage_tirol_abweisung`). § 16 Abs 5 lit a nennt Abs 5 nicht, § 8 Abs 5 verlangt die Abweisung, und der
Antrag auf den Ausweis ersetzt den Anerkennungsantrag (§ 16 Abs 9). Das sind zwei Lesarten, im Code steht still die eine.
Ändern: eigene Eingabe (oder die Niveaus) für § 8 Abs 5, Ergebnis ohne gemeinsamen Rahmen `offen`, Lesart im Kopf, Beispiel.

**2-A (Klasse 2)** `Fragen/BerufsanerkennungVoraussetzungen.lean`: `frage_tirol_wahl`.
„und es keinen gemeinsamen europäischen Ausbildungsrahmen für den Beruf gibt“ ist eine falsche Bedingung. § 11 nimmt die Maßnahme nur weg,
wenn die eigene Ausbildung dem Rahmen entspricht (Abs 1) oder die gemeinsame Ausbildungsprüfung abgelegt ist (Abs 2). Gibt es einen Rahmen,
dem die Ausbildung nicht entspricht, bleibt die Wahl.
Ändern: „… und Ihre Ausbildung keinem gemeinsamen Ausbildungsrahmen entspricht und Sie keine gemeinsame Ausbildungsprüfung abgelegt haben“.
Ebenso klarstellen: `Unterschied.gemeinsamerRahmen` und der Docstring von `auflage_keine_bei_rahmen` meinen die Person, nicht den Beruf.

**2-B (Klasse 2)** `Fragen/BerufsanerkennungVoraussetzungen.lean`: `frage_tirol_praxisjahr`.
Die Antwort „Ja, wenn …“ nennt nur § 7. Die abgeschlossene Ausbildung kann ein bloßer Befähigungsnachweis sein (§ 7 Abs 2 lit b lässt
Stufe a genügen); für einen Beruf der Stufe e ist dann nach § 8 Abs 5 abzuweisen. Sonst kann die Anerkennung an einen Lehrgang oder eine
Prüfung gebunden sein (§ 8 Abs 2 bis 4).
Ändern: beide Vorbehalte nennen; „in diesen Staaten“ ausschreiben (EU, EWR, Schweiz oder gleichgestellt).

**2-C (Klasse 2)** `TirEUBAG/Anerkennung.lean`: `nachweisErfuellt`, Bescheinigung bei der Drittstaatsausbildung.
§ 7 Abs 3: „Die Ausübung der Tätigkeit ist durch eine Bescheinigung des betreffenden Staates nachzuweisen.“ Der Satz folgt auf die
Ausnahme mit den drei Jahren. Die Ausnahme greift im Modell allein mit `drittstaatMonate ≥ 36`; `bescheinigt` liest nur `anerkennungAbs2`.
Ohne Bescheinigung kommt `some .ja`. Unter „Nicht modelliert“ steht, die Nachweise seien „als eine Eingabe geführt“; für diesen Weg gibt
es keine.
Ändern: Bescheinigung als Eingabe von `Ausbildung`, in `nachweisErfuellt` verlangen, Beispiel.

**2-D (Klasse 2)** `VbgLDBG/Berufsausweis.lean`: `partiellerZugangVbg`; `frage_vorarlberg_partiell`.
§ 20 Abs 1 erfasst nur „Ausbildungsnachweise, die Angehörigen der Mitgliedstaaten der Europäischen Union von einer zuständigen Stelle eines
Mitgliedstaates ausgestellt worden sind“, Abs 5 erweitert auf Gleichgestellte. Das ist weder Eingabe noch ausgewiesene Annahme; „Nicht
modelliert“ führt Abs 5 als „Verfahren und Berufsbezeichnung“. Die Frage antwortet ohne diese Bedingung mit „Ja“.
Ändern: Eingabe oder Annahme im Kopf, in der Antwort „mit einem Nachweis aus einem EU-Staat (oder gleichgestellt)“.

**2-E (Klasse 2)** `Fragen/BerufsanerkennungVoraussetzungen.lean`: `frage_tirol_beschwerde`.
„Ja“ ohne Einschränkung. § 17 gilt nur für den Ausweis nach § 14 Abs 1 lit c (Berufe, die nicht unter lit b fallen). Für Berufe der
öffentlichen Gesundheit oder Sicherheit mit Nachprüfung läuft ein Antrag für einen anderen Staat nicht über § 17 (vgl. § 19 Abs 1), und
§ 17 Abs 4 gibt dort keine Beschwerde. Ob lit b mit „in Tirol“ das so abgrenzt, lässt der Wortlaut nicht ganz klar.
Ändern: „für einen Beruf, der nicht die öffentliche Gesundheit oder Sicherheit betrifft“, auch im Docstring von `beschwerdeBerechtigt`.

**2-F (Klasse 2)** `pruefungRechtzeitig` (TirEUBAG § 19 Abs 1), `dokumentenpruefungRechtzeitig` (VbgLDBG § 24 Abs 3).
Beide Sätze sagen „binnen eines Monats“ ohne Beginn. Das Modell zählt ab Einlangen, ohne das als Lesart zu nennen (bei § 17 Abs 5 gilt der
fehlende Beginn als Grund, nicht zu rechnen). Bei unvollständigem Antrag (Mängelbehebungsauftrag in derselben Umgebung) kann der Monat erst
später beginnen.
Ändern: als Lesart mit Gegenlesart in beide Köpfe; nach dem Monat ab Einlangen allenfalls `offen`, solange der Antrag nicht vollständig war.

**3-A (Klasse 3)** `TirEUBAG/Anerkennung.lean`, „Nicht modelliert“: unvollständig.
§ 12 (Ausbildungen anderer Länder, sinngemäß) fehlt, ebenso § 6 und § 9 Abs 3 erster Satz (Berücksichtigung teilweisen Ausgleichs beim
Umfang). Das Prüfblatt behauptet, § 12 stehe unter „Nicht modelliert“; das stimmt nicht.

**3-B (Klasse 3)** `VbgLDBG/Berufsausweis.lean`: `ausweisDienstleistungVbg`.
§ 22 Abs 3 lit b verlangt andernfalls den Bescheid über den wesentlichen Unterschied und die Gelegenheit zur Eignungsprüfung.
`.nachBerufsvorschriften` sagt davon nichts, und der Kopf führt es nicht als nicht modelliert.

**4-A (Klasse 4)** `TirEUBAG/Anerkennung.lean`: Docstring von `Praxis` nennt ein Feld `ausbildungNiveau` mit `none`; es heißt
`ausbildungVorhanden : Bool`.

**4-B (Klasse 4)** `Berufsanerkennung/Voraussetzungen.lean`: Der Docstring von `ausweis_ausstellen_gdw` behauptet auch „fehlen beide, ist
unter Auflage anzuerkennen“; das beweist der Satz nicht (nur das Beispiel danach, an einem Fall). Die Lesart „Ausweis bei gemeinsamem
Ausbildungsrahmen“ gilt nicht für Tirol bei `massnahme = .ja` (dort `offen`).

**4-C (Klasse 4)** `beschwerdeBerechtigt`: `erledigt` heißt „innerhalb der Frist erledigt“. Wird nach Fristende, aber vor `tag`
ausgestellt, liefert die Funktion `.ja`, obwohl es keine Nichtausstellung mehr gibt. Als Annahme nennen (kein Ausweis und kein Bescheid bis
`tag`).

**4-D (Klasse 4)** `dreiTage` (Warnung, Löschung) rechnet im Frühjahr 2020 die Verlängerung für Entscheidungsfristen mit, obwohl der Kopf
selbst sagt, es sei keine Frist eines Verfahrens nach dem AVG. Das Ergebnis ist nur `offen`; die Anwendung als Lesart kennzeichnen.

**4-E (Klasse 4)** VbgLDBG § 25 Abs 6 (`VbgLDBG.ausstellungNachMangel`, bestehend) rechnet die drei Wochen ohne die Verschiebung der
Vorfrist, `dreiWochenNach` mit ihr: Endet die Vorfrist am 6. Jänner 2027, ist der 28. Jänner in Vorarlberg `nein`, in Tirol `offen`. Die
Wochenfrist ohne Mängelauftrag ist in Vorarlberg weiter „nicht gerechnet“, in Tirol gerechnet. Angleichen.

**4-F (Klasse 4)** § 3 VbgLDBG (Abs 4) und § 3 Abs 2 TirEUBAG: Einbringung beim einheitlichen Ansprechpartner gilt bzw. wirkt als
Einbringung; das bestimmt den Tag `einlangen`. Im Prüfblatt stehen beide als „ohne Wirkung“, die Köpfe nennen es nicht.

## Prüfblatt, Stichprobe „ohne Wirkung“

Nachgelesen: VbgLDBG §§ 1 bis 8 (nur § 3 wirkt mittelbar, 4-F), VbgLDBG §§ 11 bis 18 aus dem Text (keine Frist oder Voraussetzung für die
gerechneten Ansprüche), TirEUBAG §§ 30 bis 32 (Zuständigkeit, Daten, Verweisungen). Sonst kein Einwand. Abschnitt 3 nicht geprüft.

## Ohne Befund

Zitate in „…“ der neuen Köpfe stimmen mit dem Wortlaut überein (von Hand verglichen). Niveaupaare des § 8 Abs 3 bis 5, Höchstdauer
§ 9 Abs 1, Wochenfristen, `dreiWochenNach` und die Beispieltage, Stichtage 1. 1. 2016 und 13. 5. 2016 (letzterer nur gegen den Fassungshinweis
LGBl. Nr. 58/2016, nicht gegen die RIS-Fassungsliste), Kreis der Warnungen in § 29 Abs 1 gegenüber Abs 4, Fragen zu Abweisung, Lehrgangsdauer
und Ausweis in Vorarlberg.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1-A | `ausweisQualifikation` hat die Eingabe `niveauSperre`; liegt sie vor und fehlt § 7 nicht, ist die Antwort `offen`; Lesart im Kopf. |
| 2-A | Frage und Docstring stellen auf die Ausbildung bzw. die abgelegte Prüfung ab. |
| 2-B | Antwort nennt Ausgleichsmaßnahme, Abweisung nach § 8 Abs 5 und die Staaten. |
| 2-C | Eingabe `drittstaatBescheinigt`; die Ausnahme gilt nur mit Bescheinigung. |
| 2-D | Eingabe `nachweisVonMitgliedstaat` in `partiellerZugangVbg`, Frage angepasst. |
| 2-E | Frage nennt den Berufskreis des § 14 Abs 1 lit c; Docstring ebenso. |
| 2-F | Beginn ab Einlangen als Lesart in beiden Köpfen. |
| 3-A | §§ 6, 12 und § 9 Abs 3 Satz 1 unter „Nicht modelliert“. |
| 3-B | Vorarlberg hat den Ausgang `unterschiedFeststellen`. |
| 4-A, 4-B | Docstrings berichtigt. |
| 4-C | Eingabe `spaeterErledigt`, dann `offen`. |
| 4-D | Im Kopf beider Module als Frist mit Verlängerung genannt (`dreiTage` rechnet sie mit). |
| 4-E | Nicht geändert: `ausstellungNachMangel` ist ein bestehendes Modell und rechnet mit dem eingegebenen Ablauf; `dreiWochenNach` rechnet zusätzlich das gerückte Ende. |
| 4-F | Prüfblatt berichtigt: der Tag des Einlangens ist Eingabe. |
