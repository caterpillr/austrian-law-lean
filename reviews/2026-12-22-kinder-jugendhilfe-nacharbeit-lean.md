# Review (nur Lean-Aussagen): Kinder- und Jugendhilfe, Nacharbeit (22. 12. 2026)

Umfang: B-KJHG §§ 37, 39, 41, 44; WKJHG §§ 33, 36; K-KJHG §§ 4, 48; dazu Fall 1.30 und die beiden Fragen-Dateien. Geprüft gegen den
vorgelegten Gesetzestext, ohne RIS und ohne Lean-Build. Zeilennummern sind aus dem Diff berechnet.

Ergebnis: Klasse 1 kein Fund. Keine unerfüllbaren Voraussetzungen, keine ungelesenen Parameter. Alle Antworten der Fragen beginnen mit
Ja, Nein oder Offen. Die Datumsbeispiele zu § 36 (Wochentage, Schalttag) stimmen nach Handrechnung.

## Klasse 2: Widerspruch zum Text

**2.1 Widerruf: Beglaubigungspflicht, die der Text nicht nennt.** `AustrianLawLean/BKJHG/Verfahren.lean`, `Beurkundung.pflicht` (Z. 340)
und `beurkundung` (Z. 354). Der Konstruktor bedeutet laut Docstring „Der Träger hat zu beurkunden (und zu beglaubigen)“.
`beurkundung .widerrufAdoptionszustimmung true` liefert genau diesen Wert. § 44 Abs 3 Satz 2 sagt nur „so hat er auch ihren Widerruf
zu beurkunden“. Vorschlag: Docstring auf „zu beurkunden; in den Fällen des Abs 1 und Abs 3 Satz 1 auch zu beglaubigen“ ändern.

## Klasse 3: überzogen oder nicht mitbewiesen

**3.1 „keine Rechtsprechung im RIS“.** `AustrianLawLean/BKJHG/Mitteilung.lean`, Zeile „-- Modultabelle:“ (Z. 93). Der Abschnitt
`## Rechtsprechung` sagt selbst, dass Vfgh und Landesverwaltungsgerichte nicht abgefragt wurden. Vorschlag: „bei Justiz und Vwgh keine
Treffer“ oder den Zusatz streichen.

**3.2 Höhe des Vermögens „offen“ ohne Grund.** `BKJHG/Verfahren.lean`, `Gegenstand.einkommenshoehe` und `Gegenstand.erfasst`
(Z. 104, 139). Der Konstruktor umfasst „Höhe von Einkommen oder Vermögen“. Begründet wird das Offene nur damit, dass
„Beschäftigungsverhältnis“ das Entgelt umfassen könnte. Für Vermögen trägt das nicht: § 39 nennt es nur als Ziel der Ermittlung, nicht als
Gegenstand der Auskunft. Beispiel: Vermögensstand, erfragt beim Arbeitsmarktservice, ergibt `.offen`. Vorschlag: den Konstruktor auf das
Entgelt beschränken (Vermögen ist `sonstiges`) oder die zweite Lesart für Vermögen begründen.

**3.3 Geber und Gegenstand frei kombinierbar ist eine Lesart, fest verdrahtet.** `BKJHG/Verfahren.lean`, `## Modell` (Z. 43) und
`auskunft_arbeitgeber_arbeitslosigkeit` (Z. 236). Der Kopf sagt „nach dem Wortlaut“, der Docstring des Satzes sagt „Lesart“. Die
Aufzählung kann auch verteilend gelesen werden (jeder zu seinem Bereich). Dann wäre das `.ja` für den Arbeitgeber zu Geldleistungen aus
Arbeitslosigkeit falsch. Der Unterschied steht nur in Prosa. Vorschlag: im Kopf „Lesart“ schreiben oder die Frage als Eingabe mit
`.offen` führen.

**3.4 Entfaltungen der Definition als Befund oder Schlüsselsatz, nicht ausgewiesen.** `befreit_gdw` (Fallunterscheidung mit `decide`),
`auskunft_einkommenshoehe_offen` (der Wert `.offen` steht wörtlich in `Gegenstand.erfasst`), `auskunft_ja_gdw`
(`BKJHG/Verfahren.lean`); `pflicht_nein_wenn_rolle_sonstige`, `pflicht_ja_gdw`, `abs2_grenze` (`BKJHG/Mitteilung.lean`);
`wkjhg_keine_hilfe_ab_21`, `kkjhg_keine_hilfe_ab_21` (beide JungeErwachsene). Sie stehen in „-- Modultabelle:“ oder `## Befunde`, ohne
den Vermerk „Ausgewiesen“. Vorschlag: Vermerk ergänzen und in der Modultabelle die Monotoniesätze bevorzugen.

## Klasse 4: Unschärfen

* **4.1** `BKJHG/Mitteilung.lean` (Z. 53) und Docstring von `pflicht`: `nein` heiße „keine Mitteilungspflicht nach § 37“. `pflicht`
  rechnet nur Abs 1 und 3, Abs 1a steht in `pflichtAbs1a`. Besser „nach § 37 Abs 1 und 3“.
* **4.2** `BKJHG/Verfahren.lean`, `## Befunde` (Z. 51): „Fehlt eine feststehende, ist das Ergebnis nein, auch wenn die Mitwirkung offen
  ist“ belegt nur `auskunft_nein_wenn_kein_ersuchen`. Für Einzelfall und unterhaltspflichtige Person rechnen die Beispiele nur mit
  Mitwirkung `.ja`. Ein allgemeiner Satz oder zwei Beispiele mit `.offen` fehlen. „Die Einkommenshöhe bleibt offen“ gilt nur, wenn die
  übrigen Voraussetzungen erfüllt sind und die Mitwirkung nicht `.nein` ist.
* **4.3** `WKJHG/JungeErwachsene.lean` und `KKJHG/JungeErwachsene.lean`, `## Befunde` „Fehlt eine Bedingung des Abs 1“: Die Sätze
  `…_ohne_erziehungshilfe` und `…_dringend_nicht_notwendig` gelten nur für Alter 19 mit Zustimmung und `weiterNotwendig = .ja`. Die
  allgemeine Aussage ist nicht bewiesen und gilt so auch nicht (bei `weiterNotwendig = .nein` ist es immer `.nein`). Zusatz „bei sonst
  erfüllten Voraussetzungen“ ergänzen.
* **4.4** `WKJHG/JungeErwachsene.lean`, `rueckwirkendMoeglich`: Die Obergrenze (`.nein` nach drei Jahren) ist im Kopf als Lesart
  ausgewiesen, aber kein Satz zeigt den Unterschied zur anderen Lesart, und sie ist keine Eingabe.
* **4.5** `AustrianLawLean/Fragen/JungeErwachsene.lean`, `frage_wien_19_offen`: „Ist die Hilfe „ja“?“ fragt nach dem Modellwert. Besser
  „Darf mir die Hilfe gewährt werden?“.

## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 | Docstring von `Beurkundung.pflicht`: beglaubigen nur nach Abs 1 und Abs 3 Satz 1; Satz 2 nennt nur das Beurkunden. |
| 3.1 | Modultabelle nennt die abgefragten Gerichte (Justiz, VwGH). |
| 3.2 | `einkommenshoehe` ist nur das Entgelt; Vermögen ist `sonstiges`. |
| 3.3 | Freie Kombination von Geber und Gegenstand als Lesart gekennzeichnet, mit dem Satz, der den Unterschied zeigt. |
| 3.4 | Die genannten Sätze sind als ausgewiesen gekennzeichnet und aus den Modultabellen genommen. |
| 4.1 | „keine Pflicht nach § 37 Abs 1 und 3“. |
| 4.2, 4.3 | Befunde auf das Bewiesene eingeschränkt. |
| 4.4 | Docstring von `rueckwirkendMoeglich` nennt die Lesart „höchstens drei Jahre“ (`rueckwirkend_grenze`). |
| 4.5 | Frage lautet „Darf die Hilfe gewährt werden?“. |
