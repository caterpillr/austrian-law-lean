# Review: Anerkennung und Nostrifikation (SanG, MMHmG), Teil B

Von einem Agenten erstellt (unabhängige Gegenprüfung, 31. 12. 2026). Keine Rechtsauskunft.

Geprüft: `SanG/Nostrifikation.lean`, `MMHmG/Anerkennung.lean`, `MMHmG/Nostrifikation.lean`, `Fragen/GesundheitsAnerkennung.lean`,
`GesundheitsAnerkennung/Gemeinsam.lean` (soweit benutzt), die geänderten Zeilen in `MMHmG/Berechtigung.lean` und
`MMHmG/Ergaenzung.lean`. Zuerst wurden eigene Antworten aus dem Normtext gebildet, dann das Modell gelesen. Kein Build, kein RIS-Abruf.

Ohne Fund: Fassungsbeginne (mit der Fassungsliste verglichen), die geprüften Zitate, Zuständigkeitsreihenfolge (§§ 12, 42 Abs 1),
Drei-Jahres-Grenze, Lehraufgaben nur mit Heilmasseur-Berechtigung, geänderte „Nicht modelliert“-Zeilen.

## Klasse 1 (falsches Ergebnis)

1. `MMHmG.Nostrifikation.unterlagenVollstaendig` (§§ 12, 42 Abs 5 Satz 2; `@key` abs5): verlangt `abschlussurkunde` immer. Ist die
   Urkunde nach Z 5 nicht vorlegbar, tritt die kommissionelle Prüfung an ihre Stelle. Die Funktion hat dafür keine Eingabe und sagt
   auch nach bestandener Prüfung `some .nein`, ebenso bei gewährtem Asyl. Der Docstring verweist auf `urkundeErsatz`, das Ergebnis
   berücksichtigt es nicht. Ob Satz 2 nur für Flüchtlinge gilt (er steht im selben Absatz), ist zudem eine nicht ausgewiesene Lesart.

## Klasse 2 (irreführend)

2. `frage_sanitaeter_bestaetigung`: Die Frage nennt keine EU-/EWR-Ausbildung. Die Monatsfrist des § 18 Abs 10 SanG gilt nur für die
   EWR-Anerkennung; bei einer Drittstaatsausbildung läuft die Nostrifikation beim Landeshauptmann (§ 20) ohne diese Frist. „Ja“ ist
   so zu weit. Der Satz zum Frühjahr 2020 ist durch das Theorem nicht belegt.
3. `frage_masseur_reisepass`: (a) § 12 Abs 5 MMHmG nennt Asyl nach dem Asylgesetz 1997; die Frage sagt „als Flüchtling anerkannt“,
   und die Gleichsetzung mit späterem Asylrecht ist nirgends als Lesart genannt (ebenso § 20 Abs 4 SanG, § 42 Abs 5 MMHmG,
   `reisepassNoetig`). (b) „Die übrigen Nachweise brauchen Sie trotzdem“ ist falsch als Allsatz: Von Z 3 und 4 kann abgesehen werden
   (Abs 4), Z 5 kann durch die Prüfung ersetzt werden (Abs 5).
4. `frage_musiktherapie_wahl`: Fundstelle „§ 14a MusThG“ ist falsch. Das Wahlrecht steht im Schlussteil von § 14 Abs 1a
   (so auch `MusThG.Anerkennung.wahlrecht`).
5. `bedingungZulaessig` (`SanG.Nostrifikation`, `MMHmG.Nostrifikation`): „zulässig“ ist `some true` auch bei voller Gleichwertigkeit.
   §§ 20, 12, 42 Abs 8 erlauben Bedingungen nur, „sofern die Gleichwertigkeit nicht zur Gänze vorliegt“; diese Voraussetzung fehlt als
   Eingabe und im Docstring-Vorbehalt des Ergebnisses.

## Klasse 3 (kleiner)

6. `MMHmG.Nostrifikation.berechtigtNachBedingungen`: §§ 13, 43 Abs 3 tragen „Erfüllung bzw. Nichterfüllung“ ein. Ein eingetragenes
   Nichterfüllen ergibt mit `eingetragen = true` `.offen`, obwohl § 11 Z 2 bzw. § 41 Abs 1 Z 2 die Erfüllung verlangen.
7. `urkundeGilt` (SanG § 19, MMHmG §§ 11, 41): „die nicht unter § 18 (§ 10 bzw. §§ 39, 40) fällt“ ist weder Eingabe noch Annahme.
8. `MMHmG.Nostrifikation.urkundeErsatz`: Eine bloß vorlegbare Urkunde ergibt `some true`, als wäre die Gleichwertigkeit nachgewiesen.
   Der Docstring sagt nicht, was `true` bedeutet, und kein Beispiel setzt `urkundeVorlegbar = true`.
9. `unterlagenVollstaendig` (beide): Der Docstring (SanG) sagt „ist das Ergebnis `offen`“, mit `verzicht = .ja` kommt aber `.ja`.
   Gemeint ist offenbar ein von der Behörde gewährter Verzicht; das sollte dort stehen.
10. `MMHmG.Anerkennung.drittlanddiplom` und `frage_masseur_drittland`: Nötig ist die Bescheinigung des Staates über drei Jahre
    (§ 10 Abs 2 Z 2), nicht nur die Ausübung; Parametername, Docstring und Antwort lassen sie weg.
11. `MMHmG.Anerkennung`: Die Lesart „nicht wesentlich verschieden heißt gleichwertig“ (§ 10 Abs 1) und dass die Eingabe die
    Berufserfahrung einschließt (Abs 5) stehen im SanG-Gegenstück, hier nicht. `lehrgangOrdnungsgemaess` lässt „in Österreich“
    (Abs 6) weg.
12. `@key p10/abs10`, `abs11`, `abs12`: decken ganze Absätze, nicht modelliert sind § 6 DLG (Abs 10), das Recht auf Aussetzung
    (Abs 11 Satz 1) und Unterrichtung samt Überprüfung der Meldung (Abs 12 Satz 2).
13. `frage_masseur_eintragung`: „Nein“ ohne Vorbehalt; § 44 (modelliert in `MMHmG/Ergaenzung.lean`) erlaubt mit Bewilligung des
    Landeshauptmanns Heilmasseur-Tätigkeiten unter Aufsicht zur Fortbildung.
14. §§ 63 bis 66 MMHmG (Anerkennung und Nostrifikation von Spezialqualifikationen; § 63 Abs 3 wendet § 10 an) sind weder modelliert
    noch in einer „Nicht modelliert“-Liste als solche genannt.

Stichprobe zum Prüfblatt (nicht als modelliert geführt): MMHmG §§ 44, 46a, 63 und SanG § 16 nachgelesen. §§ 44 und 63 wirken auf
Fund 13 und 14, sonst ändert sich nichts.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | behoben: Eingaben für die Ersatzprüfung; bei gewährtem Asyl `ja`, sonst `offen` |
| 2 | behoben: Frage nennt die in einem EU-Staat erworbene Ausbildung; das Theorem belegt das Frühjahr 2020 als `offen` |
| 3 | behoben: Frage nennt das Asylgesetz 1997, `asylGewaehrt` ist eine Wertung mit genannter Lesart, der Allsatz ist gestrichen |
| 4 | behoben: § 14 Abs 1a |
| 5 | behoben: `bedingungZulaessig` braucht das Ergebnis der Gleichwertigkeit |
| 6 | behoben: Eingabe und Docstring von `berechtigtNachAuflage` verlangen die eingetragene Erfüllung |
| 7 | behoben: Eingabe, ob die EWR-Regel gilt; dann `none` |
| 8 | behoben: `urkundeErsatz` entfernt, die Ersatzprüfung ist Teil von `unterlagenVollstaendig` |
| 9 | behoben: Docstring nennt die Verzichtsentscheidung |
| 10 | behoben: Parameter `monateBescheinigt`, Frage nennt die Bescheinigung |
| 11 | behoben: Lesart im Kopf, Eingabe `inOesterreich` |
| 12 | behoben: Schlüssel auf Sätze eingeschränkt |
| 13 | behoben: Frage auf die Tätigkeit als medizinischer Masseur eingeschränkt; § 44 betrifft Heilmasseure |
| 14 | behoben: §§ 63 bis 66 im Kopf als nicht modelliert genannt |
