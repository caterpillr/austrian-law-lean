# Review Psychologengesetz 2013 §§ 12a bis 12j (Anerkennung, Dienstleistung)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Zweiter Leser. Zuerst blind aus den RIS-Texten (§§ 12, 12a bis 12j, 47, 50) und den Fragen ohne Antworten, dann Vergleich mit dem Diff.
Nichts gebaut: Grenzbeispiele sind aus den Definitionen und den `decide`-Sätzen abgelesen oder von Hand gerechnet. Gelaufen:
`tools/zitate.py` (OK), `tools/hinweise.py` (0 Fehler), `tools/stellen.py` (24 Fehler, siehe G-1).

Pfade: `A` = AustrianLawLean/PsychG/Anerkennung.lean, `D` = …/PsychG/Dienstleistung.lean, `F` = AustrianLawLean/Fragen/PsychologenAnerkennung.lean.

## Gate

**G-1. `tools/stellen.py A D` endet mit 24 Fehlern.**
* Drei Schlüssel gibt es nicht, weil die Sätze im Schlussteil stehen: `p12a/abs2/satz2` (A:193), `p12b/abs5/satz4` (A:302),
  `p12e/abs1/satz2` (A:407). Richtig wohl `abs2/s1/satz1`, `abs5/s1/satz2`, `abs1/s1/satz2` (Ausgabe von `tools/saetze.py` prüfen).
* Ohne Zuordnung: § 12a Abs 3, § 12g Abs 2, § 12 Abs 1 bis 6 und 8 bis 10, § 50 Abs 1 bis 10. Die §§ 12 und 50 gelten als beansprucht,
  weil A:8–10 ihre Nummern in der „Fassung“-Zeile nennt. Dazu Warnungen, u. a. § 12b Abs 5 Satz 2 und Abs 7 Satz 2 (weder modelliert
  noch unter „Nicht modelliert“).

## Befunde

### K1 (falsches Rechtsergebnis)

**K1-1. Einbringung beim einheitlichen Ansprechpartner: Die vier Monate beginnen nach dem DLG später.**
A:247–254 (`entscheidungRechtzeitig`), A:77–78 (§ 12b Abs 4 „nicht modelliert“), F (`frage_vier_monate`).
§ 12b Abs 4: „§ 6 Dienstleistungsgesetz, BGBl. I Nr. 100/2011, (Verfahren über den einheitlichen Ansprechpartner) ist entsprechend anzuwenden.“
§ 6 Abs 4 Satz 3 DLG (`NOR40202675`, gelesen): „Behördliche Entscheidungsfristen beginnen erst mit dem dritten Werktag nach der Einbringung.“
`MTDG.Anerkennung.entscheidungsfristOffen` rechnet das schon (Eingabe `eapBeginn`).
Beispiel: vollständig beim Ansprechpartner am Montag, 2. Februar 2026. Beginn 5. Februar, Ende 5. Juni. Modell und Frage sagen: am
3. Juni ist die Frist vorbei.
Ob § 12b Abs 3 („ab Einlangen … beim einheitlichen Ansprechpartner“) als speziellere Regel vorgeht, ist eine Lesart. Ein festes
`nein` ist nicht gedeckt. Vorschlag: `eapBeginn : Option Datum` wie im MTDG, bei Abweichung `offen`; Frage um „direkt beim Ministerium“
ergänzen; DLG § 6 ins Prüfblatt (Abschnitt 2 fehlt er).

### K2 (unehrlicher Typ, unmarkierte Lesart, fehlende Voraussetzung mit Folge)

**K2-1. Die Verschiebung von Behördenfristen ist fest verdrahtet.** A:236–238 (`behoerdenfrist`), A:336–342 (`imiMeldungRechtzeitig`).
Vollständig am 3. Jänner 2026: `entscheidungRechtzeitig` am 4. Mai `ja`. Rechtskraft 1. April 2026: IMI am 7. April `ja`. Beides sind
Höchstfristen zulasten der Behörde. AGENTS.md verlangt dort beide Enden und dazwischen `offen`, solange weder Text noch Rechtssatz die
Verschiebung anordnet, oder eine ausgewiesene Lesart mit Satz. A tut das nur beim Höchstalter der Nachweise (`nichtAelterAls`).
Für die drei Tage des § 12b Abs 7 (Meldung nach Art 56a der Richtlinie) ist auch der Rahmen § 33 Abs 2 AVG nicht belegt.
Vorschlag: `offen` (3. bis 4. Mai, 4. bis 7. April) oder Lesart und Gegenlesart an der Definition nennen und am Beispiel zeigen.

**K2-2. Ein ausgesetztes Verfahren läuft im Modell weiter in die Säumnis.** A:252–254.
`entscheidungRechtzeitig` kennt die Aussetzung nach Abs 5 nicht. Vollständig 2. Februar, Aussetzung beantragt 2. März, Tag 3. Juni:
`nein`. Ob und wie die vier Monate ruhen, sagt der Text nicht. Vorschlag: Eingabe „ausgesetzt“ mit Ausgang `offen`, mindestens eine
ausgewiesene Annahme.

**K2-3. `berechtigtNachAnerkennung` passt nicht für die Anerkennung ohne Auflage.** A:328.
`massnahmeErfuellt && eingetragen`: Wer ohne Ausgleichsmaßnahme anerkannt und eingetragen ist, bekommt mit `false true` die Antwort
„nicht berechtigt“. Die Anerkennung selbst ist keine Eingabe. § 12b Abs 6 Satz 1 spricht nur von Fällen mit Auflage.
Vorschlag: Eingaben `anerkannt`, `massnahmeVorgeschrieben`, `massnahmeErfuellt`, `eingetragen`.

**K2-4. Teilzeitumrechnung beim Drittlanddiplom.** A:66 (Annahmen) gegen A:104–105.
§ 12a Abs 5 Z 2 sagt „drei Jahre“ und, anders als Abs 7, nichts zur Teilzeit. Die Annahme „Teilzeit umgerechnet“ macht aus drei Jahren
in halber Teilzeit 18 Monate und damit `nein`. Vorschlag: Die Umrechnung auf Abs 7 beschränken, bei Abs 5 Teilzeit `offen`.

### K3 (Voraussetzungen, Scheinmodelle, überzogene Angaben)

**K3-1. Voraussetzungen des Textes fehlen ohne Hinweis.**
* `dienstleistungZulaessig` (D, § 12h Abs 1): „von ihrem ausländischen Arbeitsort aus“ steht im Docstring, ist aber keine Eingabe.
* `bescheinigung12a`, `bescheinigung12h` (D): „zum Zweck der (vorübergehenden) Dienstleistungserbringung in einem anderen“ Staat und
  „auf Antrag“ fehlen.
* `fortsetzungVollstaendig` (A:285): Die „ergänzenden Qualifikationsnachweisen und Nachweisen über Berufserfahrung“ fehlen;
  `false false false false = true` heißt auch ohne sie „vollständig“. Umbenennen oder Eingabe ergänzen.
* A:73–74: Verhältnismäßigkeit und Gutachten seien „Wertungen oder Eingaben“. `Vergleich` hat für beide keine Eingabe; `massnahmeNoetig`
  trägt trotzdem `@key p12a/abs4` und kann ohne Verhältnismäßigkeit `ja` sagen.

**K3-2. Identitätsfunktionen als Modell.** `meldepflichtig`, `anzeigeAnHerkunftsstaat`, `nachpruefungMoeglich` (D),
`zusatzausbildungNoetig`, `meldungZuKorrigieren` (A) geben ihre Eingabe zurück (AGENTS.md: „eine Identität sind kein Modell“).
`frage_meldung_vor_anreise` beweist das „Ja, vorher“ u. a. mit `meldepflichtig true = true`. Die Antwort hängt an keiner geprüften
Voraussetzung (rechtmäßige Ausübung, vorübergehend). Außerdem sagt `meldungZeitgerecht false false` auch dann `nein`, wenn kein
Aufenthalt nötig und damit nichts vorzulegen ist: die beiden Funktionen verbinden.

**K3-3. Entfaltende Sätze als Schlüsselsätze.** `staatsangehoerigkeit_unerheblich` (`rfl`), `ohne_eintragung_keine_berechtigung`
(entfaltet `&&`), `dringlich_nachher` (`rfl`) stehen in Modultabelle und Befunden ohne Kennzeichnung als ausgewiesen.

### K4 (Prosa)

1. A:268–269 (`aussetzungBeantragbar`): „ist zu beantragen“. § 12b Abs 5: Der Antragsteller „ist … berechtigt“. Ein Recht, keine Pflicht.
2. F, `frage_staatsangehoerigkeit`: „Das Gesetz stellt alle Personen den EU-Bürgern gleich.“ Abs 6 gilt „in Bezug auf die Anwendung der
   Richtlinie 2005/36/EG“; D führt die Reichweite selbst als offen.
3. F, `frage_drittland_abschlusspruefung`: Die Frage sagt nicht, dass die Ausbildung postgraduell ist (§ 12i), der Satz setzt es voraus.
4. `antritte_genau_drei`: Der Text sagt „höchstens zweimal“, also höchstens drei Antritte.
5. A, Geltungsbeginn: § 51 nicht erwähnt. EWR-Psychologengesetz und -verordnung traten mit Ablauf des 31. Dezember 2024 außer Kraft;
   sie sind das ungelesene „Recht davor“. Im Prüfblatt steht § 51 unter „kein Einfluss“.
6. `gastlehreZulaessig`: `false` heißt „diese Ausnahme greift nicht“, nicht „darf den Beruf hier nicht ohne Anerkennung ausüben“
   (etwa bei Berufssitz in Österreich). Docstring-Frage umformulieren.
7. `@key p12d/abs1` an `sachgebietZuPruefen`: Abs 1 (Begriff und Ort der Prüfung) bildet die Funktion nicht ab.

## Blindvergleich

Gleich: alle Fragen außer der Einschränkung zu K1-1; 2. Juni 2026 (vier Monate ab 2. Februar); Bestätigung 2. April 2026; Einstellung ab
3. März 2028; Strafregisterauszug vom 2. Mai am 3. August `offen`; Lehre ab 15. März 2026: 6. März sicher, 7. und 8. `offen`.
Abweichend: ab 3. Jänner 2026 (blind: 3. bis 4. Mai offen) und IMI ab 1. April (blind: 4. bis 7. April offen), siehe K2-1.

## Prüfblatt, Stichproben

* §§ 16, 49a, 51 nachgelesen: §§ 16 und 49a wie angegeben ohne Einfluss auf die modellierten Regeln; § 51 siehe K4-5.
  § 12k: im RIS nichts gefunden, wie angegeben.
* Rechtsprechung: `judikatur "PlG 2013 §12a" --gericht Vwgh` wiederholt: 0 Treffer (nur Rechtssätze).
* Die Zitate in „…“ der beiden Module bestehen `tools/zitate.py`.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| G-1 (`stellen`) | Schlüssel berichtigt, fehlende Stellen mit `@key` oder `@nicht-modelliert` zugeordnet; 0 Fehler, es bleiben Warnungen zu Ziffern und Sätzen. § 12a Abs 3 ist jetzt `wesentlicherUnterschied`. |
| K1-1 (§ 6 Abs 4 DLG) | `entscheidungRechtzeitig` hat die Eingabe `beginnNachDlg`; wo beide Lesarten auseinandergehen, `offen` (`ansprechpartner_offen`). |
| K2-1 (Höchstfristen) | `hoechstfrist`: `offen` zwischen rechnerischem und verschobenem Ende, auch bei der IMI-Meldung; nur die Frist zur Fortsetzung (Handlung des Antragstellers) rückt fest. |
| K2-2 (Aussetzung) | Eingabe `ausgesetzt`, dann `offen`. |
| K2-3 (Anerkennung ohne Auflage) | `berechtigtNachAnerkennung` hat die Eingaben `anerkannt` und `massnahmeVorgeschrieben`. |
| K2-4 (Teilzeit in Abs 5) | `Nachweis.drittland` hat `teilzeit`; dann `offen`. |
| K3 fehlende Voraussetzungen | ausländischer Arbeitsort, Antrag und Zweck der Bescheinigungen, ergänzende Qualifikationsnachweise, Verhältnismäßigkeit als Eingaben ergänzt. |
| K3 Identitätsfunktionen | entfernt, die Stellen als `@nicht-modelliert` geführt; die Frage zur Anreise rechnet mit `meldungZeitgerecht`. |
| K3 entfaltende Sätze | als ausgewiesen gekennzeichnet und aus der Modultabelle genommen. |
| K4 | „kann beantragen“, „höchstens“, „postgraduell“, engere Antwort zur Staatsangehörigkeit, § 51 beim Geltungsbeginn, Docstring zu `gastlehreZulaessig`, Schlüssel p12d/abs1. |
