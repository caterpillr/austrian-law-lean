# Semantische Prüfung 2: Landes-Parteienförderung (Vbg, Sbg, Ktn)

Geprüft: `VbgPFG/Foerderung`, `SbgPFG/Foerderung`, `KtnPFG/Foerderung`, `Fragen/LandesParteienfoerderung` gegen die Gesetzestexte (ohne RIS-Abruf).
Klassen: 1 falsch, 2 weicht ab oder überzieht, 3 kleiner, 4 Prosa. Inoffiziell, keine Rechtsauskunft.

## Funde

### Klasse 1

**F1. Salzburg: Der Sockelbetrag 2026 ist nicht der Betrag von 112 950 Euro.**
`SbgPFG/Foerderung.lean`, Lesarten („Dass für 2026 der Betrag des Gesetzestexts … gilt, ist eine Lesart“), Befunde, `grundsockelCent`;
`Fragen/…`, `sbg_zwei_mitglieder_2026` („Antwort: Ja, wenn …“).
§ 4 Abs 2 idF LGBl 82/2013 gilt seit 2014 (§ 16 Abs 3). § 4 Abs 4 wertsichert ihn jährlich gegenüber dem Vorjahr. Ausgesetzt war das nach § 16
nur „ab dem Jahr 2019 bis zum Ende der 16. Gesetzgebungsperiode“ (Abs 7) und für 2026 (Abs 10). Für 2015 bis 2018 und die Jahre nach der
16. Periode bis 2025 lief die Wertsicherung. Die Aussetzung für 2026 lässt daher die Anpassung dieses Jahres weg und setzt den Betrag nicht
auf 112 950 Euro zurück. Der Sockel 2026 ist der bis 2025 wertgesicherte Betrag (seine Höhe steht nicht im Text; steigt der Index, liegt er
über 112 950 Euro). Die Lesart ist nicht vertretbar, die Frage nach 363 699 Euro „für 2026“ führt in die Irre.
Vorschlag: Frage ohne Jahr 2026 („mit dem Betrag des Gesetzestexts“), Lesart streichen, § 16 Abs 3, 7 und 10 nennen.

**F2. Vorarlberg: „Zurückgezahlt wird genau dann etwas, wenn die Höchstsumme überschritten ist“ ist falsch.**
`VbgPFG/Foerderung.lean`, Befunde (dritter Punkt) und Docstring `rueckzahlung_null_gdw` („zurückzuzahlen ist genau dann nichts, wenn …“).
§ 12 Abs 1 lit b bis g ordnen Rückzahlungen auch ohne Überschreitung an (z. B. anonyme Spende, widmungswidrige Verwendung); lit b steht im selben
Befund. Bewiesen ist nur: `rueckzahlungWahlwerbung a w = 0 ↔ wahlwerbungZulaessig a w`, also allein lit a.
Vorschlag: beide Sätze auf „nach § 12 Abs 1 lit a“ einschränken.

### Klasse 2

**F3. Salzburg: „Der Sockelbetrag ist wertgesichert, außer im Jahr 2026“** (Befunde). Auch 2019 bis zum Ende der 16. Gesetzgebungsperiode war
§ 4 Abs 4 nicht anzuwenden (§ 16 Abs 7). Der Kopf verschweigt das.

### Klasse 3

**F4. Kärnten, `Partei.monatsentgeltCent` und Lesarten:** § 3 Abs 4 nimmt das Monatsentgelt, auf das „im Jänner eines Kalenderjahres“ Anspruch besteht
(Schema I, b, Stufe 19, ohne Zulagen). „Im Jänner“ fehlt in Docstring, Lesarten und Frage; wer einen Wert nach einer Erhöhung im Jahr eingibt, rechnet falsch.

**F5. Salzburg, `Landtagspartei.mitglieder`:** § 4 Abs 3 verlangt „ihr zugehörigem Mitglied … das in einem ihrer Wahlvorschläge … enthalten war“.
Die erste Voraussetzung (Zugehörigkeit) fehlt in Docstring und Lesarten; ein ausgetretenes Mitglied würde mitgezählt.

**F6. Vorarlberg, Wahljahr:** § 5 ändert den Anspruch im Jahr einer Landtagswahl (altes und neues Ergebnis je Monat ein Zwölftel; Abs 4 eigene
Auszahlung). `sockel`, `sofortTeil` und der Befund „mit drei erhält sie den vollen Sockelbetrag“ setzen ein Jahr ohne Wahl voraus. § 5 steht nur
unter „Nicht modelliert“, nicht als Annahme (anders als Sbg und Ktn); „voll“ steht zudem unter der Bedingung des § 3 Abs 5.

### Klasse 4

**F7. Kärnten, `ktn_bericht_16_juni_verspaetet`:** „Der Anspruch erlischt dadurch noch nicht“ lässt weg, dass schon ab dem Fristablauf die
Überweisungen ruhen (§ 2 Abs 4 K-PFG; im Kopf unter „Nicht modelliert“ erwähnt).

## Ohne Befund

Beträge und Faktoren (130 000; 2,85; 90 %; 10 %; dreifach; 1,11; 100 000; 360 000; 7; 40), Grenzen (≥ 1, ≥ 3 Abgeordnete, ≤), Fristtage und
Wochentage (30. 9., 1. 9., 15. 6.), Rechenbeispiele (363 699; 695 000; 1 500).

## Erledigung

Alle Funde am Gesetz und an den Modulen geprüft und behoben:
- F1: Die Lesart »112 950 Euro gilt 2026« ist gestrichen; § 16 Abs 7 und 10 sind genannt, `grundsockelCent` ist nur der Betrag des Gesetzestexts, die Frage fragt danach.
- F2: Befund auf § 12 Abs 1 lit a eingeschränkt.
- F3: Befund nennt § 16 Abs 7 und 10.
- F4: Jännerentgelt in Lesarten, Feld und Frage.
- F5: »ihr zugehörig« in Lesarten und Frage.
- F6: Wahljahr (§ 5) als Annahme in Lesarten und Befund.
- F7: Frage nennt das Ruhen der Überweisungen (§ 2 Abs 4) als nicht modelliert.
