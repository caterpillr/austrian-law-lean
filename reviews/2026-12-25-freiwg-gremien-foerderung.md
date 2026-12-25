# Review: FreiwG Organisation, Freiwilligenrat, Fonds, Fahrtkosten, Geltung (25. 12. 2026)

## Umfang

`AustrianLawLean/FreiwG/{Organisation,Rat,Fonds,Fahrtkosten,Geltung}.lean`, `Fragen/Freiwilligenorganisation.lean`,
die geänderten „Nicht modelliert“-Listen (`Dienste.lean`, `Traeger.lean`), `site/build.py`, Prüfblatt. Kein Build.

## Vorgehen

1. Nur Gesetzestext, frühere Fassungen und Fragen: alle Fragen selbst beantwortet, Grenztage selbst gerechnet.
2. Danach Vergleich mit dem Modell. Zusätzlich im RIS: § 4 (Stand 1. 6. 2025), §§ 6, 7, 12 (vor und nach dem 31. 8. 2021),
   Judikatur „FreiwG §13a“ (VwGH, Justiz: je 0 Treffer, bestätigt). `verify/zitate_gate.py`: keine Meldung zu FreiwG
   (Exit 1 wegen Meldungen in anderen Dateien, hier nicht untersucht).

## Funde

### Klasse 1

1. `Fahrtkosten.rueckersatzCent`: § 13a Abs 4 betrifft Fälle, in denen die Voraussetzungen für eine **kostenlose Benützung**
   fehlten, und den „hierfür geleisteten Fahrpreis“, setzt also voraus, dass der Bund die Fahrt getragen hat. Die Funktion
   fragt das nicht. Sie verlangt bei jeder nicht anspruchsbegründenden Fahrt Ersatz an den Bund: auch für eine selbst
   bezahlte Privatfahrt, einen selbst bezahlten Flug oder das eigene Fahrzeug (`rueckersatzCent … { zweck := .privat } 500 =
   some 500` steht als Beispiel). Nötig: Eingabe „Fahrt auf Kosten des Bundes (kostenlos benützt)“, sonst 0 bzw. `none`.

### Klasse 2

2. `Fahrtkosten.voraussetzungen`, `bar`: Abs 1 ersetzt die „**notwendigen** Fahrtkosten“. Das Merkmal fehlt als Eingabe, als
   Annahme und unter „Nicht modelliert“; `.ja` kommt ohne Prüfung.
3. `Organisation.passErfuellt`: Der Dateikopf nennt die zweite Lesart (nur das Verlangen muss in die sechs Monate fallen). Bei
   rechtzeitigem Verlangen und später Ausstellung gibt die Funktion trotzdem hart `.nein`, obwohl nach dieser Lesart erfüllt
   wäre. Kein Satz zeigt den Unterschied; asymmetrisch zum späten Verlangen (`offen`). Entweder `offen` oder Satz mit
   Gegenlesart. Die Antwort „Der 28. Oktober wäre zu spät“ (`frage_pass_feiertag`) hängt daran.
4. `Fonds.Zuwendung.zulaessig`: (a) Dass Abs 1a (Notstand) den Zweck des Abs 1 ersetzt („können auch“), ist eine Lesart,
   steht aber nicht unter „Lesarten“. (b) `.ja` ohne die ausschließlich gemeinnützigen Zwecke (§ 36 Abs 3, nur als
   Eigenschaft des Fonds ausgeklammert) und ohne die Voraussetzungen der Richtlinien (§ 37). Die Annahme gehört an das Ergebnis.
5. `Fonds.Vorfall.verschulden`: Verschulden ist eine Rechtsfrage, hier `Bool` statt `Wertung`; ein Feld für zwei getrennte
   Ereignisse (Verspätung, Bedingung).

### Klasse 3

6. `Fragen…frage_fonds_anspruch`: Frage „Kann ich verlangen?“, Antwort „Nein“, der Satz beweist aber `zulaessig = .ja`. Kein
   Satz und keine Definition bildet § 38 Abs 1 ab; die Kernaussage ist unbewiesen. Ebenso „Anspruch besteht in keinem Fall“
   (§ 2 Abs 3, `frage_ohne_pass`) und der Docstring von `zulaessig`.
7. `Rat.lean`, Befunde: „bei 20 Mitgliedern genügen sechs Stimmen“ gilt nur bei 10 oder 11 Anwesenden; bei 20 Anwesenden
   braucht es 11. Richtig: „können sechs genügen“.

### Klasse 4

8. `Organisation.zuwendungCent`: Kopf sagt „`none`: Diese Fassung nennt keinen Betrag“. § 41 Z 3 nannte 2020 bis 31. 8. 2023
   einmalig 600 000 Euro; `.anerkennungsfonds` gibt dort `none`. „keinen Jahresbetrag“ schreiben.
9. `Geltung.altTraegerGilt`, Docstring: Der Beginn 1. 1. 2016 wird mit „Abschnitt 4a (Abs 3)“ begründet; § 46 Abs 4 spricht von
   Abschnitt 4 und nennt keinen Beginn. Als Lesart kennzeichnen (Anknüpfung an Abs 3: §§ 25, 26, § 27 Z 3 bis 8).
10. `Fonds.Zuwendung`: natürliche Person mit `traegerOderOrganisation := true` ergibt `.ja`, obwohl Träger und Organisationen
    juristische Personen sind (unmögliche Eingabe nicht abgefangen).
11. `Organisation.berichtRechtzeitig`, `passErfuellt`: ohne Stichtag, antworten auch für Zeiten vor dem 1. 9. 2023 (§ 4a gab es
    nicht; statt Pass Tätigkeitsnachweis). Im Docstring nennen.
12. Prüfblatt: §§ 18 bis 20 „no effect“ stimmt für § 20 nicht (Zuständigkeit der Arbeits- und Sozialgerichte, ASGG
    sinngemäß); § 11 „Pflichten ohne Zahl“: Abs 3 nennt „mindestens jedoch einmal jährlich“. § 42 hat eine Rechtsfolge
    (abgabenrechtlich KöR), in `Fonds.lean` richtig als nicht modelliert geführt.

## Ohne Befund

Zitierte frühere Fassungen (§ 3 „nur dann“, § 4 „jährlich“ bis 30. 9. 2026, § 27a 720 000 / 1 200 000 / 3 000 000, § 32 fünf
Jahre, § 41), Inkrafttretensdaten (1. 9. 2023, 1. 10. 2023, 1. 10. 2026, rückwirkend 1. 1. 2023, Ende der befristeten Sätze
31. 8. 2021). Grenztage 27. 10. 2026, 1. 10. 2026, 30. 9. 2026, 2. 3. 2026 stimmen mit der eigenen Rechnung. Die übrigen
Antworten der Fragen decken sich mit Schritt 1.

## Ergebnis

Ein Fund der Klasse 1 (`rueckersatzCent`), vier der Klasse 2, zwei der Klasse 3, fünf der Klasse 4. Vor der Übernahme
mindestens Funde 1 bis 4 und 6 beheben.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Fahrtkosten.Fahrt.aufKostenDesBundes` neu; `rueckersatzCent` ersetzt nur den vom Bund geleisteten Preis; Beispiel dazu. |
| 2 | `Fahrtkosten.Fahrt.notwendig` (Wertung) neu, in `voraussetzungen` eingerechnet. |
| 3 | `Organisation.passErfuellt` gibt bei verspäteter Ausstellung `offen`; Kopf, Sätze und Frage angepasst. |
| 4 | Lesart zu § 36 Abs 1a im Kopf; `gemeinnuetzig` (Abs 3) als Wertung; Funktion in `gesetzlicheSchranken` umbenannt, Richtlinien als nicht geprüft genannt. |
| 5 | Zwei getrennte Wertungen `verschuldenVerspaetung` und `verschuldenBedingung`; `klauselGrund` ist eine `Wertung`. |
| 6 | Frage umgestellt auf „Darf der Fonds gewähren?“; der fehlende Anspruch (§ 38 Abs 1) steht nur in der Antwort als Wortlaut. |
| 7 | Befundtext in `Rat` nennt 10 oder 11 Anwesende. |
| 8 | Lesart „Beträge“ nennt die einmalige Zuwendung von 600 000 Euro. |
| 9 | Beginn 1. 1. 2016 als Lesart im Kopf von `Geltung`, Docstring berichtigt. |
| 10 | Abs 1a nur für juristische Personen (`Empfaenger.istJuristisch`). |
| 11 | Docstrings von `passErfuellt` und `berichtRechtzeitig` nennen die Fassung seit 1. 9. 2023. |
| 12 | Prüfblatt berichtigt. |

Nach der Prüfung auf Datumsfehler zusätzlich: `Rat.Enthebungsgruende.zuEntheben` nimmt den Stichtag (§ 32 Abs 5 Z 4 gibt es
erst seit 1. 9. 2023), `Fonds.Zuwendung.gesetzlicheSchranken` ebenso (§ 36 Abs 1a seit 15. 5. 2020); `passErfuellt`,
`berichtRechtzeitig` und `nachnominierungRechtzeitig` geben für Tage vor der gerechneten Fassung `none`. Jedes neue Modul hat einen
Abschnitt „Geltungsbeginn“.
