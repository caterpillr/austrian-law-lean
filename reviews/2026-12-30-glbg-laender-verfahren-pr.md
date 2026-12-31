# Zweitprüfung vor dem PR: Gleichbehandlungsgesetze Tirol, Burgenland, Kärnten

Frischer Prüfer (KI), nur Gesetzestexte und Diff.

## Zweite rechtliche Prüfung: Tir. GlBG, Bgld. GADG, K-LGlBG 2022 (Verfahren, Aufstieg, Websites)

Ergebnis: Klasse 1: ein Fund. Klasse 2: keiner. Klasse 3: drei Funde. Klasse 4: ein Fund. Nur gelesen, nichts gebaut oder geändert.

## Schritt 1 (Fragen vor dem Diff aus dem Gesetzestext beantwortet)
Alle zehn Antworten stimmen mit den Fragen überein (Tirol mindestens 1.500 €; Kärnten Mindestbetrag; Kärnten April 2027 verspätet; Bgld. Belästigung 3 Jahre;
Bgld. Kommission offen; Tirol 4.1.2027 rechtzeitig; Auskunft 4 Wochen; Gemeinde mit 80 ohne Bericht; Hort nur im Burgenland ausgenommen; Kärnten 2 Monate).

## Funde

1. **Klasse 1: `KtnLGlBG/Verfahren.lean`, `fristNachZustellung`** (Hemmung vor Fristbeginn).
   Gesetz, § 35: „Die Einbringung eines Antrages … bewirken die Hemmung der Fristen nach §§ 32 bis 34.“ / „Nach der Zustellung steht der Betroffenen zumindest noch eine Frist von drei Monaten offen.“
   § 34: „binnen eines Jahres ab Beendigung der Belästigung“.
   Die Funktion kennt den Fristbeginn nicht und rechnet den Rest als `ende − hemmungAb`. Wird das Gutachten schon während der Belästigung beantragt, ist der Rest länger als die ganze Frist.
   Beispiel (von Hand gerechnet): Belästigung endet 2.3.2027, `ende` 2.3.2028, `hemmungAb` 2.3.2026, Zustellung 1.1.2027 (vor Fristbeginn).
   `fristNachZustellung (.monate 12) ⟨2028,3,2⟩ ⟨2026,3,2⟩ ⟨2027,1,1⟩` ergibt 1.1.2029; richtig ist 2.3.2028. Das Modell nennt eine rund zehn Monate zu späte Frist.
   Behebung: Parameter `beginn` ergänzen. Liegt `hemmungAb < beginn`, entweder `none`, oder: Zustellung bis `beginn` → `ende`; danach die volle Dauer ab Zustellung.
   Dazu ein Beispiel mit diesem Fall; Docstring bei `none` ergänzen.

2. **Klasse 3: `TirGlBG/Verfahren.lean`, `antragKommissionTir`, Fall `.belaestigung`.**
   § 42 Abs 2: „binnen drei Jahren ab der behaupteten Belästigung“. Die Funktion rechnet ab `beginn`, das vom `vorfall` abweichen darf.
   Wer wie beim Gebot den Kenntnistag übergibt, erhält eine zu lange Frist. Behebung: bei Belästigung ab `vorfall` rechnen (oder `none`, wenn `beginn ≠ vorfall`).

3. **Klasse 3: `beamtenRechtzeitigTir`, `…Bgld`, `…Ktn`** nehmen `beginn` (Kenntnis, Zugang, Ende der Belästigung) auch vor dem `vorfall` an
   und geben ein Ergebnis; die Antragsfunktionen geben dort `none` („unmögliche Eingabe“). Behebung: `!Datum.le vorfall beginn` → `none`
   (nicht beim Zweig ohne Beginn).

4. **Klasse 3: `Grundlagen/LandesWebzugang.lean`, Feld `sonstigeAusnahme` (Docstring).** Er sagt „Karte mit den wesentlichen Informationen barrierefrei“.
   Gesetz (Tir. § 76 Abs 1 lit d, ebenso Bgld. und K): „Online-Karten und Kartendienste, sofern bei Karten für Navigationszwecke wesentliche Informationen in einer barrierefrei zugänglichen Weise digital bereitgestellt werden“.
   Karten ohne Navigationszweck sind ohne diese Bedingung ausgenommen. Behebung: „Online-Karte oder Kartendienst (bei Navigationskarten nur, wenn die wesentlichen Informationen barrierefrei bereitstehen)“.

5. **Klasse 4: `hort_nur_im_burgenland_ausgenommen`** ist ein `rfl`-Satz, der die Definition `schulausnahmeErfasst` entfaltet. Im Docstring als solcher ausweisen (AGENTS.md).

## Geprüft ohne Beanstandung
- Aufstiegsersatz: Tirol §§ 16/17 und Bgld. §§ 26/27: mindestens bzw. bis zu drei Monatsdifferenzen; Kärnten §§ 22/23: mindestens zwölf bzw. mindestens drei. Der Kopfbefund stimmt.
- Website-Ausnahme: Nur das Burgenland nennt Horte; Kärnten nennt Schulen, Kindergärten, Kinderkrippen; Tirol keine. Stichtage und Antwortfristen (2 Monate, 4 Wochen, 2 Monate) stimmen.
- Fristen nach § 23 (Tir.), § 32 (Bgld.), §§ 33, 34, 56 (K), § 42 (Tir.), § 50 (Bgld.), Hemmungsregeln, Verschiebung nach AVG, wo er angeordnet ist.
- Entgeltauskunft und Berichtsjahre samt Schwellen 100/150/250 und erstem Berichtsjahr; Schlichtung (Tir. § 46); Inkrafttreten 1.6.2026, 1.10.2026, 1.1.2022, 12.11.2026.
- Die drei Zeilen in `site/beitraege/fristen/GlBGLaender.md` (Dauer, Beginn, freie Tage, Folge) stimmen mit §§ 42, 50, 56 und der jeweiligen AVG-Verweisung.
- Rechtsprechung: Geschäftszahlen, Daten und ECLI (auch `.L04` bei Ra 2024/12/0082) stimmen mit den gespeicherten Seiten; sechs Treffer zu drei Geschäftszahlen stimmt.
  Die Nulltreffer (Bgld., K) wurden nur anhand der gespeicherten Suchseiten geprüft.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `fristNachZustellung` hat den Fristbeginn als Eingabe; lief die Hemmung schon davor, wird nicht gerechnet (`none`), mit Beispiel. |
| 2 | Bei Belästigung in Tirol muss der Fristbeginn der Tag der Belästigung sein, sonst `none`. |
| 3 | Die drei Beamtenfunktionen geben `none`, wenn eine Frist mit Beginn vor dem Vorfall beginnen soll. |
| 4 | Docstring zu den Online-Karten berichtigt. |
| 5 | Satz als „entfaltet nur die Definition“ ausgewiesen. |
