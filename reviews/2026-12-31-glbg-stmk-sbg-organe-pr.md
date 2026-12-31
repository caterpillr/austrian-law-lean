# Review: StLGBG 2023 (Ausschreibung, Bevorzugung, Organe, Berichte)

Unabhängige Gegenprüfung von `StmkLGlBG/Foerderung.lean`, `StmkLGlBG/Organe.lean`, `StmkLGlBG/Berichte.lean` und
`Fragen/GleichbehandlungSteiermark.lean`. Maßstab: die gespeicherten RIS-Texte (Einzeldokumente `LST…`, Gesamtfassung zum
31. 12. 2026, Fassung zum 21. 7. 2026). Kein Bau und kein RIS-Abruf; die Beispiele wurden nicht nachgerechnet, nur gelesen.
Die Fragen und die Kernrechnungen (Kundmachung, Vorrang, Ausbildung, Beschluss, Einberufung, Berichtsjahre 100/150/250,
Entgeltauskunft, Abberufung) stimmen mit dem eigenen Ergebnis überein. Ein Fund der Klasse 1 wurde nicht sicher festgestellt.

## Klasse 2: Aussage sagt mehr oder anderes als Gesetz oder Code

1. **`Organe.ruhtWegenAbwesenheit` prüft den Geltungsbeginn nicht.** Der Kopf sagt: „Das Gesetz gilt seit 1. 6. 2023; für
   frühere Tage geben die Funktionen mit Datum `none`“. Die Funktion liefert für Beginn 1. 1. 2020, Ende 30. 6. 2020, Tag
   1. 5. 2020 `.ja`. Das Gesetz (§ 58) trat erst am 1. 6. 2023 in Kraft.
   Behebung: Ergebnis `Option Wertung` mit `none` vor `geltungsbeginn`, oder den Kopfsatz auf die Funktionen einschränken,
   die wirklich prüfen.

2. **Kopf von `Organe.lean`, „Geltungsbeginn“, zählt die Änderungen unvollständig auf.** § 58a Abs 2 nennt auch § 40 Abs 1 und 2,
   § 40 Abs 11 und § 50 Abs 3 Z 2. Bei § 40 Abs 1 und 2 ändert sich der Inhalt: früher „§§ 5, 8, 10, 11 und 12“ und
   Gleichstellungsgebot „§ 13 bis § 16“ (Abs 2 lit b: „§ 13 bis § 15“), heute „§§ 5, 8, 9, 10, 11 und 12“ und „§ 13 und § 14“.
   Behebung: die drei Stellen mit dem Unterschied nennen.

3. **`Organe.antragsberechtigt` / `Antragsteller.bediensteter`:** Der Docstring sagt „oder eine Verletzung des
   Gleichstellungsgebotes behauptet“. § 40 Abs 2 Z 2 lit b verlangt die Verletzung „nach § 13 und § 14“, lit a die nach
   „§§ 5, 8, 9, 10, 11 und 12“. Wer eine Verletzung nach § 15 oder § 16 behauptet, ist danach nicht antragsberechtigt; nach
   dem Docstring wäre `behauptet = true`. Es gibt auch keinen Stichtag, obwohl sich der Kreis am 22. 7. 2026 geändert hat.
   Behebung: die Paragraphen in den Docstring schreiben und sagen, dass nur die heutige Fassung gemeint ist (oder Stichtag).

4. **`Berichte.lean`, „Nicht modelliert“ und `@nicht-modelliert … p44 … abs1`:** „§ 44 Abs 1 Z 1 bis 5, 7 bis 14 und 16 …
   Aufgaben und Befugnisse ohne Frist oder Rechtsfolge.“ Z 11 hat eine Frist: Der Beauftragte „ist verpflichtet, mindestens
   einmal im Jahr Besprechungen mit den Kontaktpersonen abzuhalten“.
   Behebung: Z 11 modellieren (Zahl der Besprechungen im Jahr, mindestens eine) oder die Begründung berichtigen.

5. **`Foerderung.vorrang`, Docstring:** Für das stärker vertretene Geschlecht bleibe die Antwort offen, „außer das Verhältnis
   ist schon ausgewogen“. Der Code gibt auch bei `nichtGeringerGeeignet = .nein` und bei zählender Härte `.nein`
   (`kern.und .offen`). Behebung: „offen, soweit nicht schon eine andere Voraussetzung fehlt“.

## Klasse 3 und 4

6. (3) **`Berichte.benachrichtigungRechtzeitig` lässt die Verschiebung offen, ohne § 42 Abs 4 zu nennen.** Im Abschnitt
   „Gutachtenerstellung“ ordnet § 42 Abs 4 an: „§ 6 Abs. 1, §§ 7, 13, 14 bis 16, 18 bis 22, 32, 33, 45 sowie § 46 AVG sind
   sinngemäß anzuwenden.“ Die Benachrichtigung, ob das Gutachten erstellt wird (§ 40 Abs 7), gehört zu diesem Verfahren. Dann
   gilt § 33 Abs 2 AVG, und das Beispiel (Beginn 6. 3. 2027, Tag 22. 3.) wäre `.ja` statt `.offen`.
   Behebung: mit § 33 AVG rechnen, oder § 42 Abs 4 nennen und begründen, warum er die Frist der Vorsitzenden nicht erfasst.

7. (3) **`Organe.bestellweg .gemeinde = some .gemeinderat`** gilt für jede Gemeinde. § 47 Abs 4 nennt den Gemeinderat nur „In
   einer Gemeinde mit mindestens fünfzehn Bediensteten“; `kontaktpersonPflicht` lässt kleinere Gemeinden offen.
   Behebung: Größe als Eingabe und darunter `none`.

8. (4) **Tags in § 47:** `@key …/p47…/abs2` deckt auch „Vor der Bestellung ist die Gleichbehandlungskommission zu hören“, `abs4`
   auch die Mitteilung an den Beauftragten. Beides steht nur im Docstring, nichts rechnet es. Behebung: Tags auf Sätze
   einschränken und den Rest als nicht modelliert führen.

9. (4) **`Organe.bestellbar`** gibt `.ja` für „Darf die Person als Kontaktperson bestellt werden?“, prüft aber nur den
   Ausschluss des Abs 6 (nicht etwa das Einvernehmen nach Abs 2). Behebung: Docstring „kein Ausschluss nach Abs 6“.

10. (4) **`Foerderung.kundmachung`:** `vergangen = 10` gibt `.darfKundgemacht`. Das stimmt nur für vollendete Arbeitstage; am
    zehnten Tag selbst sind Einwände noch „innerhalb von zehn Arbeitstagen“ möglich. Behebung: Docstring „vollendete
    Arbeitstage nach dem Einlangen“.

11. (4) **`Foerderung.laufzeitJahre`** ist eine Konstante, die keine Funktion und kein Satz liest; die acht Jahre Laufzeit
    (§ 16 Abs 3) sind damit nicht abgebildet, obwohl `abs3` als Stelle getaggt ist.

12. (4) **Kopf `Foerderung.lean`:** Der Fassungsvergleich nennt nicht, dass § 13 Abs 2 früher auf den „Dienstzweig oder …
    Funktionsgruppe“ abstellte, heute auf die „Funktions- bzw. Entlohnungsgruppe“. Die Überschrift „Schweigen im Schweigen“
    ist unverständlich (besser: „Einwände innerhalb der Frist“).

13. (4) **`Berichte.lean`, Befunde:** `erstes_jahr_je_groesse` belegt nur das Schweigen vor 2031 bei 100 bis 149, nicht das
    Erstjahr 2027 für 150 bis 249. **`kommissionsberichtZulaessig`** nennt eine fehlende Veröffentlichung „unzulässig“; § 51
    Abs 1 ordnet zwei Pflichten an (etwa `kommissionsberichtPflichtenErfuellt`).

## Geprüft ohne Fund

§ 7 Abs 1 bis 4, § 14, § 37, § 39 Abs 1, 2 und 7, § 40 Abs 3 bis 5, 7 und 9, § 43 Abs 1 bis 3, § 44 Abs 1 Z 6 und 15,
§ 50 Abs 2 und 3, § 51 Abs 1 bis 5, § 51a, § 57b; die Angaben zum Beschluss VwGH 2009/12/0147.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `ruhtWegenAbwesenheit` gibt vor dem 1. 6. 2023 `offen`; Kopf angepasst. |
| 2 | Behoben: Kopf nennt § 40 Abs 1, 2, 11 und § 50 Abs 3 Z 2. |
| 3 | Behoben: Docstring nennt die Paragraphen der heutigen Fassung. |
| 4 | Behoben: Begründung bei § 44 Abs 1 berichtigt, Z 11 genannt. |
| 5 | Behoben im Docstring von `vorrang`. |
| 6 | Belassen (`offen` ist kein falsches Ergebnis); § 42 Abs 4 im Docstring genannt. |
| 7 | Behoben: `Dienststelle.gemeinde` trägt die Zahl der Bediensteten; unter 15 `none`. |
| 8 | Belassen: die übrigen Teile dieser Absätze sind Verfahrensschritte ohne Rechnung. |
| 9, 10, 12, 13 | Behoben im Text (Docstrings, Kopf, Befunde). |
| 11 | Belassen: Die Zahlen stehen als Konstanten; gerechnet wird in `programmStichtag`. |
