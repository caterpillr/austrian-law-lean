# Semantische Prüfung: Hilfen für junge Erwachsene (WKJHG, Oö. KJHG, K-KJHG)

Geprüfte Dateien:
- `AustrianLawLean/WKJHG/JungeErwachsene.lean` (§ 33, § 36 Abs 1 WKJHG 2013)
- `AustrianLawLean/OoeKJHG/JungeErwachsene.lean` (§ 48 Oö. KJHG 2014)
- `AustrianLawLean/KKJHG/JungeErwachsene.lean` (§ 48 K-KJHG)
- `AustrianLawLean/Fragen/JungeErwachsene.lean` (Beispielfragen)

## Kurzüberblick zu den fünf Prüfpunkten

1. **Altersgrenzen und Grenzsätze:** `jungerErwachsener (alter : Nat) := 18 ≤ alter && alter < 21` sowie `rueckwirkendMoeglich (jahre : Nat) := decide (jahre ≤ 3)` treffen den Wortlaut (Stichtag Vollendung des 18. Lebensjahres, Ende mit/bis zur Vollendung des 21. Lebensjahres, 3 Jahre rückwirkend). Alle Grenzsätze (`keine_hilfe_unter_18`, `keine_hilfe_ab_21`, `grenze_18`, `grenze_21`, `rueckwirkend_grenze`) sichern im Lean-Code jeweils den letzten zulässigen (`18`, `20`, `3`) und den ersten unzulässigen Wert (`17`, `21`, `4`) korrekt ab. In den Docstrings zu `grenze_21` liegt jedoch ein Off-by-one-Fehler bei der Bezeichnung des Lebensjahres vor (Klasse 4).
2. **Feststehende Ausschlüsse vor Wertungen:** In allen drei Landesmodulen prüft `hilfeMoeglich` die feststehenden Tatsachen vor der Kleene-Verknüpfung `Wertung.Wertung.und`; bei negativem Tatsachenbefund wird unabhängig von offenen Wertungen `Wertung.Wertung.nein` zurückgegeben. Die universellen Ausschlusssätze (`keine_hilfe_ab_21`, `keine_hilfe_unter_18`, `ohne_zustimmung_nein`, `ohne_erziehungshilfe_nein`, `ohne_vereinbarung_nein`) sind ohne Einschränkung der Wertungen bewiesen.
3. **Lesarten:** Die Markierungen für „junger Erwachsener“, „schriftliche Vereinbarung als Voraussetzung“ (OÖ) und „höchstens drei Jahre rückwirkend“ (Wien) sind echte Lesarten. In `KKJHG` ist die Erläuterung zur Lesart „Präsens ‚gewährt werden‘“ jedoch in sich widersprüchlich, und die entsprechende Abgrenzung beim Präteritum („gewährt wurden“) in Wien und Oberösterreich bleibt unmarkiert (Klasse 2).
4. **Befunde in den Dateiköpfen:** Der Ländervergleich zu Altersgrenze und schriftlicher Vereinbarung trifft den zitierten Wortlaut. Mehrere Aussagen gehen jedoch über den gelesenen Normtext hinaus (Aussagen über das gesamte Gesetz trotz Lektüre nur des § 48, Klasse 3) oder widersprechen sich im selben Dateikopf (Klasse 2).
5. **Fragen:** Alle sechs Antworten beginnen mit `Ja`, `Nein` oder `Offen`. Bei `frage_klagenfurt_ohne_vereinbarung_ja` passt jedoch die Antwortpolarität (`Nein`) nicht zum Lean-Ergebnis (`= Wertung.Wertung.ja`), und in zwei Fragen werden Wertungen im Lean-Code stillschweigend auf `ja` gesetzt, obwohl die Frage sie nicht nennt (Klasse 3).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`18 ≤ alter && alter < 21`, `jahre ≤ 3`, `21 ≤ l.alter`, `l.alter < 18`) und alle Grenzsätze zeigen in die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Selbstwiderspruch im Dateikopf zur Rechtsprechungsabfrage
* **Datei / Stelle:** `AustrianLawLean/WKJHG/JungeErwachsene.lean`, Zeilen 22 und 37–39 (`## Lesarten`, `## Rechtsprechung`)
* **Behauptung in Zeile 22:** `## Lesarten (keine Rechtsprechung abgefragt, siehe unten)`
* **Tatsächliche Aussage in Zeilen 37–39:** `Abgefragt: ris.py judikatur "Hilfen für junge Erwachsene Kinder- und Jugendhilfe" --gericht Vwgh --text (0 Treffer) und ris.py judikatur "Kinder- und Jugendhilfegesetz § 33" --gericht Lvwg --text (0 Treffer).`
* **Begründung:** Die Überschrift in Zeile 22 behauptet ausdrücklich, es sei keine Rechtsprechung abgefragt worden, während der unmittelbar darunter verwiesene Abschnitt `## Rechtsprechung` zwei durchgeführte RIS-Judikaturabfragen mit jeweils 0 Treffern dokumentiert.

### 2.2 Widersprüchliche Beschreibung der Lesart „Präsens ‚gewährt werden‘“ (und unmarkierte Gegenstelle in Wien/OÖ)
* **Datei / Stelle:** `AustrianLawLean/KKJHG/JungeErwachsene.lean`, Zeilen 24–26 (`## Lesarten`, „Präsens ‚gewährt werden‘“); im Vergleich zu `AustrianLawLean/WKJHG/JungeErwachsene.lean`, Zeilen 12–13 und 71–72, sowie `AustrianLawLean/OoeKJHG/JungeErwachsene.lean`, Zeilen 14–15 und 69–70
* **Behauptung in `KKJHG` Zeilen 25–26:** `Das Modell liest es wie die Vergangenheitsform in Wien („gewährt wurden“): die Erziehungshilfe lief an diesem Stichtag. **Lesart.** Eine engere Lesart (gerade noch gewährt, nicht schon beendet) ist nicht ausgeschlossen.`
* **Tatsächlicher Sachverhalt:**
  1. Die beiden Sätze widersprechen sich: „die Erziehungshilfe lief an diesem Stichtag“ bedeutet bereits „gerade noch gewährt, nicht schon beendet“. Es kann sich dabei nicht um eine „engere Lesart“ gegenüber der eigenen Modell-Lesart handeln.
  2. Zudem ist im Gesetzeswortlaut das Präsens in Kärnten („bereits Erziehungshilfen gewährt werden“) gerade die engere Formulierung, während die Vergangenheitsform in Wien und Oberösterreich („bereits Erziehungshilfen gewährt wurden“) sprachlich auch bereits vor dem 18. Geburtstag beendete Erziehungshilfen erfassen könnte. In `WKJHG` und `OoeKJHG` ist diese mögliche Lesart-Abgrenzung für `erziehungshilfeBei18` jedoch gar nicht als Lesart markiert.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Pauschale Behauptungen über das gesamte Landesgesetz trotz Lektüre nur des § 48
* **Datei / Stelle:**
  * `AustrianLawLean/KKJHG/JungeErwachsene.lean`, Zeilen 43–44 (`## Befunde`: „Das Gesetz bestimmt den Kreis in Kärnten nicht näher“) und Zeile 21 (`## Lesarten`: „Der Begriff ist im Gesetz nicht definiert“)
  * `AustrianLawLean/OoeKJHG/JungeErwachsene.lean`, Zeile 28 (`## Lesarten`: „Der Begriff ist im Gesetz nicht definiert“)
* **Behauptung:** Das gesamte K-KJHG bestimme den Kreis der „nahen Angehörigen“ nicht näher bzw. K-KJHG und Oö. KJHG definierten „junger Erwachsener“ nicht.
* **Tatsächlicher Stand im Text:** Laut Dateiköpfen (`KKJHG` Zeile 6, `OoeKJHG` Zeilen 6–9) wurde jeweils nur § 48 gelesen; `KKJHG` räumt in Zeilen 49–50 selbst ein, dass die übrigen Bestimmungen des Gesetzes nicht gelesen wurden (anders als `WKJHG` Zeile 24, das zumindest das Inhaltsverzeichnis §§ 1 bis 5 anführt). Ohne Prüfung der übrigen Paragraphen (insbesondere Begriffsbestimmungen) darf nur ausgesagt werden, dass **§ 48** den Begriff nicht definiert, nicht aber das gesamte Gesetz.

### 3.2 Allgemeiner Befund und Docstring durch bloßes Einzelbeispiel gestützt
* **Datei / Stelle:** `AustrianLawLean/KKJHG/JungeErwachsene.lean`, Zeilen 41–42 (`## Befunde`) und Zeilen 101–107 (`ohne_vereinbarung_ist_kein_hindernis`)
* **Behauptung:** „Ohne sie bleibt die Antwort in Kärnten ‚ja‘, wenn die übrigen Voraussetzungen und Wertungen ‚ja‘ sind (`ohne_vereinbarung_ist_kein_hindernis`).“ / Docstring: „bei allen anderen Voraussetzungen ‚ja‘ ist die Antwort ‚ja‘.“
* **Tatsächlicher Lean-Satz:** `ohne_vereinbarung_ist_kein_hindernis` beweist `hilfeMoeglich ... = Wertung.Wertung.ja` ausschließlich für einen einzigen konkreten Fall (`alter := 19`), nicht allgemein für alle zulässigen Alter (`18 ≤ l.alter ∧ l.alter < 21`). Die übrigen zulässigen Alter (`18`, `20`) werden von diesem Satz nicht abgedeckt.

### 3.3 Polaritäts- und Gegenstandsbruch sowie stillschweigend gesetzte Wertung in `frage_klagenfurt_ohne_vereinbarung_ja`
* **Datei / Stelle:** `AustrianLawLean/Fragen/JungeErwachsene.lean`, Zeilen 49–57 (`frage_klagenfurt_ohne_vereinbarung_ja`)
* **Behauptung in Frage/Antwort:** Frage: „Dieselbe Person wie im Beispiel davor, aber in Klagenfurt: Muss es dort eine schriftliche Vereinbarung geben?“ — Antwort beginnt mit **„Nein“** („Nein, § 48 K-KJHG sieht keine schriftliche Vereinbarung vor. Ist alles andere erfüllt und sind die Wertungen ‚ja‘, ist die Hilfe ‚ja‘.“).
* **Tatsächlicher Lean-Satz:** `KKJHG.JungeErwachsene.hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja } = Wertung.Wertung.ja`.
* **Begründung:**
  1. Die Frage ist auf die Vereinbarungspflicht gerichtet und wird mit „Nein“ beantwortet, während das Theorem (entsprechend dem Namen `_ja`) `hilfeMoeglich ... = Wertung.Wertung.ja` beweist — also die andere Frage, ob Hilfe möglich ist. Das Fehlen einer Vereinbarungspflicht in § 48 K-KJHG wird vom Theorem nicht bewiesen (das Feld existiert in `KKJHG.Lage` gar nicht).
  2. „Dieselbe Person wie im Beispiel davor“ verweist auf `frage_linz_ohne_vereinbarung_nein` (Zeilen 38–40), wo nur angegeben ist, dass „die Hilfe notwendig“ ist — nicht, dass sie „**dringend** notwendig“ (§ 48 Abs 1 K-KJHG) ist. Dennoch setzt das Theorem `dringendNotwendig := Wertung.Wertung.ja`, entgegen der Zusage im Dateikopf (Zeilen 9–10: „Wertungen wie ‚dringend notwendig‘ sind dort als ‚ja‘ angenommen, wo eine Frage das ausdrücklich sagt“).

### 3.4 Stillschweigend auf `ja` gesetzte zweite Wertung in `frage_wien_19_offen`
* **Datei / Stelle:** `AustrianLawLean/Fragen/JungeErwachsene.lean`, Zeilen 73–81 (`frage_wien_19_offen`)
* **Behauptung in Frage und Dateikopf:** Die Frage (Zeilen 73–74) nennt nur Alter (`19`), Erziehungshilfe bis 18, Zustimmung und die offene Wertung „dringend notwendig“; zur zweiten Wertung (§ 33 Abs 2: „auf Grund der individuellen Lebenssituation notwendig“) sagt sie nichts. Laut Dateikopf (Zeilen 9–10) werden Wertungen nur dort als „ja“ angenommen, wo die Frage das ausdrücklich sagt.
* **Tatsächlicher Lean-Satz:** Zeile 79 setzt `weiterNotwendig := Wertung.Wertung.ja` und erhält `Wertung.Wertung.offen`.
* **Gegenbeispiel:** Ist `weiterNotwendig := Wertung.Wertung.nein`, liefert `hilfeMoeglich` über `Wertung.Wertung.und .offen .nein` das Ergebnis `Wertung.Wertung.nein`, nicht `offen`. Die stillschweigende Annahme `weiterNotwendig := .ja` ist für das Ergebnis `offen` wesentlich und fehlt im Fragetext.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Nicht existierender Satzname `ausschluss_schlaegt_offen` in `## Befunde`
* **Datei / Stelle:** `AustrianLawLean/WKJHG/JungeErwachsene.lean`, Zeile 43 (`## Befunde`)
* **Behauptung:** `* **Feststehend schlägt offen** (`ausschluss_schlaegt_offen`): Wer 21 ist oder war, hat keinen Anspruch auf Hilfe nach § 33, egal wie die beiden Wertungen ausfallen (`keine_hilfe_ab_21`).`
* **Tatsächlicher Code:** Eine Deklaration `ausschluss_schlaegt_offen` existiert weder in `WKJHG/JungeErwachsene.lean` noch in den übrigen Dateien. (Nebenbefund: „Anspruch“ ist bei einer Kann-Bestimmung — § 33 Abs 1: „können … gewährt werden“ — leicht ungenau.)

### 4.2 Off-by-one im Docstring von `grenze_21` („20. Lebensjahr“ statt „21. Lebensjahr“)
* **Datei / Stelle:**
  * `AustrianLawLean/WKJHG/JungeErwachsene.lean`, Zeile 117 (`grenze_21`)
  * `AustrianLawLean/OoeKJHG/JungeErwachsene.lean`, Zeile 116 (`grenze_21`)
  * `AustrianLawLean/KKJHG/JungeErwachsene.lean`, Zeile 109 (`grenze_21`)
* **Behauptung im Docstring:** „Das letzte Lebensjahr mit Hilfe ist das 20.“ (in `WKJHG` mit Zusatz „(ganze Jahre)“).
* **Tatsächlicher Sachverhalt:** Das 20. Lebensjahr endet mit dem 20. Geburtstag (Vollendung des 20. Lebensjahres). Wer 20 vollendete Lebensjahre alt ist (`alter := 20`, zwischen 20. und 21. Geburtstag), befindet sich im **21. Lebensjahr**, das mit der Vollendung des 21. Lebensjahres (`alter := 21`) endet. Der Lean-Code (`alter := 20` → `.ja`, `alter := 21` → `.nein`) ist korrekt; nur die Prosa verwechselt das Alter in vollendeten Jahren („mit 20 Jahren“) mit dem ordinalen Lebensjahr („21. Lebensjahr“).

### 4.3 Fehlbezeichnung „Lesart der Verselbständigung“ in `## Befunde`
* **Datei / Stelle:** `AustrianLawLean/OoeKJHG/JungeErwachsene.lean`, Zeile 48 (`## Befunde`, „Befristung“)
* **Behauptung:** „ab 2029 gilt der Wortlaut von LOO40025739 (siehe oben), und die Lesart der Verselbständigung entfällt dort.“
* **Tatsächlicher Sachverhalt:** „zur Verselbständigung notwendig“ ist in der geltenden Fassung des § 48 Abs 1 Oö. KJHG 2014 keine Lesart (und in `## Lesarten` auch nicht als solche geführt), sondern ausdrücklicher Gesetzeswortlaut, der als Wertung (`verselbstaendigungNotwendig`) modelliert ist. Ab 2029 entfällt dieser gesetzliche Zweck im Wortlaut, nicht eine Lesart.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 3

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Überschrift „keine Rechtsprechung abgefragt“ | Überschrift in `WKJHG/JungeErwachsene.lean` auf „Lesarten“ gekürzt; der Abschnitt „Rechtsprechung“ bleibt mit den zwei Abfragen (0 Treffer). |
| 2.2 Widerspruch bei „gewährt werden“ | `KKJHG/JungeErwachsene.lean`: Präsens und Präteritum werden gleich gelesen (Erziehungshilfe lief am 18. Geburtstag), die offene Frage der früher beendeten Hilfe steht als Lesart. `WKJHG` und `OoeKJHG` markieren denselben Zeitpunkt jetzt ebenfalls als Lesart. |
| 3.1 Aussagen über das ganze Gesetz | Der Begriff „junger Erwachsener“ wird nur für `§ 48` (OÖ, K) bzw. mit dem Inhaltsverzeichnis (Wien) behauptet; für OÖ und K ist ausdrücklich gesagt, dass andere Paragraphen nicht gelesen sind. |
| 3.2 Einzelbeispiel als allgemeine Aussage | Befund in `KKJHG` umformuliert: kein Vereinbarungsfeld im Modell; das Beispiel `ohne_vereinbarung_ist_kein_hindernis` ist ausdrücklich nur ein Beispiel. Keine allgemeine Aussage. |
| 3.3 Frage „Klagenfurt“ mit „Nein“ und Satz „ja“ | Frage neu gefasst: fragt nach der Vereinbarung und nach der Hilfe; Fragetext nennt die Wertungen („dringend notwendig“, „solange nötig“); Antwort „Nein, …“ und „ja“ passen nun zusammen. |
| 3.4 Frage „Wien 19 offen“ setzt `weiterNotwendig := ja` stillschweigend | Fragetext nennt jetzt „solange nötig, wie es meine Lebenssituation verlangt“. |
| 4.1 Nicht existierender Satzname `ausschluss_schlaegt_offen` | Befund verweist auf `keine_hilfe_ab_21`; „Anspruch“ durch „keine Hilfe mehr erhalten“ ersetzt (Kann-Bestimmung). |
| 4.2 Off-by-one im Docstring `grenze_21` | Prosa jetzt: „letzter Wert sind 20 vollendete Lebensjahre (vor dem 21. Geburtstag)“, in allen drei Modulen. Lean-Code unverändert. |
| 4.3 „Lesart der Verselbständigung“ | `OoeKJHG`: Der Verselbständigungszweck entfällt im Wortlaut der Fassung ab 2029 (keine Lesart). |

Zusätzlich geändert: Fragetext der Frage „Linz“ nennt jetzt Verselbständigung und Dauer ausdrücklich.
Gate nach den Änderungen: `lake build` der vier Module grün, `zitate.py` „OK: Zitate“. Der volle Gate-Lauf ist vor den Änderungen gelaufen (siehe Hinweis im Übergabe-Bericht); die Integrationspunkte bleiben gleich.
