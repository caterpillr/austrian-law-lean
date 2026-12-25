# Semantisches Review vom 25. Dezember 2026: SchFG Zulassung, Strafen, Alkohol, Konzession, Befähigung (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SchFG/Verkehr.lean`, `Strafen.lean`, `Zulassung.lean`, `Konzession.lean`, `Schiffsfuehrer.lean`, die Änderung in
`Befaehigung.lean` und `AustrianLawLean/Fragen/Schifffahrt.lean`.

## Prüfumfang

* Zuerst Gesetzestext (SchFG, Fassung 25. 12. 2026) und die Fragen gelesen, eigene Antworten und Grenzfälle notiert, dann mit dem
  Modell verglichen.
* Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen abgelesen. Keine neue Abfrage der Rechtsprechung.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 5, Klasse 4: 7.**

## Klasse 2: Sachliche Widersprüche

**2.1 `kindDarfFortfuehren` sagt „ja“ ohne den Betriebsführer (§ 85 Abs 4 Satz 2)**
`Konzession.lean`. Sind die Erfordernisse des § 78 nicht gegeben, bedarf das Kind für die weitere Ausübung eines Betriebsführers, der
sie erfüllt. Die Funktion liest dazu nichts und liefert `.ja`. Gegenbeispiel: ein Kind, geboren am 1. 1. 2010, Tod am 1. 1. 2026,
Anzeige am 1. 6. 2026, Stichtag 1. 7. 2026: `.ja`, obwohl das Kind nicht volljährig ist (§ 78 Abs 1 Z 1) und ohne Betriebsführer nicht
ausüben darf.
Vorschlag: Eingabe `erfordernisseOderBetriebsfuehrer : Wertung` (§ 78 erfüllt oder geeigneter Betriebsführer vorhanden), bei
`.offen` Ergebnis `.offen`, bei `.nein` `.nein`; die Beispiele `fortfuehrung_grenzen` anpassen.

## Klasse 3: Unvollständig oder überzogen

**3.1 `ohneZulassungVerwendbar` macht aus „nur dann, wenn“ ein „ja“ (§ 101 Abs 7)**
`Zulassung.lean`. Fahrtauglichkeit ist nur eine notwendige Bedingung (so auch der Docstring), das Ergebnis ist aber `some true`.
Gegenbeispiel: ein fahrtaugliches, ausgenommenes Motorboot, dessen Führer weder geeignet noch befähigt ist: `some true`.
Vorschlag: Ergebnis `Wertung` (`.nein` bei fehlender Fahrtauglichkeit, sonst `.offen`), oder die Funktion so benennen, dass sie nur
den Ausschluss wegen Fahruntauglichkeit meldet.

**3.2 `alkoholAnlass` sagt „kein Anlass“, wenn nichts gemessen ist**
`Verkehr.lean`. `Messung` erklärt `none` als „nicht gemessen“; `alkoholAnlass s g ⟨none, none⟩` ist `some false`.
Vorschlag: bei zwei fehlenden Werten `none`, mit Beispiel.

**3.3 Die Antwort zum privaten Boot verschweigt die Strafbarkeit (§ 42 Abs 2 Z 2)**
`Fragen/Schifffahrt.lean`, `frage_privatboot_alkohol`. Mit 0,6 g/l gilt man nach § 6 Abs 1 als nicht geeignet; wer so ein Fahrzeug als
Schiffsführer führt, begeht eine Verwaltungsübertretung (72 bis 3 633 Euro, Versuch strafbar), wenn keine Ausnahme des § 42 Abs 1
greift. Die Antwort spricht nur von der Aussetzung; ein Laie liest „0,6 ist folgenlos“.
Vorschlag: diesen Satz mit Fundstelle ergänzen.

**3.4 `aufnahmefristZulaessig` prüft nur den Höchstwert (§ 83 Abs 5)**
`Konzession.lean`. Die Frist muss „angemessen“ sein und höchstens ein Jahr betragen. `some true` heißt „zulässig“, auch für eine
Frist von einem Tag und sogar für ein Fristende vor der Erteilung.
Vorschlag: `Wertung` (`.nein` über einem Jahr, sonst `.offen`) oder Umbenennung in „innerhalb der Höchstfrist“; ein Fristende vor der
Erteilung abfangen.

**3.5 `gewerbsmaessig` sagt „nein“, wo § 75 Abs 3 gleichstellt**
`Konzession.lean`. Das Anbieten an einen größeren Personenkreis oder bei Ausschreibungen wird der Ausübung gleichgehalten. Wer nur
anbietet (noch nicht regelmäßig fährt), erhält `some false`. Die Einschränkung steht im Docstring, nicht im Namen und nicht im Ergebnis.
Vorschlag: Eingabe `angebotenImSinnAbs3 : Bool`, die das Ergebnis `some true` macht.

## Klasse 4: Kleinere Unschärfen

**4.1 Entfaltungssätze als Befunde.** `verwendbar_nur_fahrtauglich`, `zeitablauf_keine_rueckgabe`, `gericht_schliesst_ueberall_aus`,
`strenger_andere_nur_paragraph_42`, `grundrahmen_gleich`, `strenge_grenze_nur_gewerbliche_fuehrung`, `unter_der_grenze_offen`,
`verlaesslichkeit_nie_ja`, `kind_ab_vierundzwanzig_nein`, `segel_grenzen` und `faehre_laenger` entfalten nur eine Definition oder
rechnen Beispiele, stehen aber in `## Befunde` oder in der Modultabelle. Vorschlag: im Docstring als ausgewiesen kennzeichnen und als
Schlüsselsätze nur inhaltliche führen (`anlass_nur_bei_beeintraechtigung`, `beeintraechtigt_ohne_aussetzungsanlass`, `kleiner_motor`);
die Aussagen in `## Befunde` als Wiedergabe des Gesetzes formulieren.

**4.2 Antworten für Laien.** `frage_verlaesslich`: sagen, dass die Behörde Nachsicht erteilen muss, wenn keine gleiche oder ähnliche
Straftat zu erwarten ist (§ 79 Abs 4). `frage_altpatent`: sagen, dass man den alten Ausweis auf Antrag durch einen neuen ersetzen
lassen kann (§ 156 Abs 2). `frage_urkunde_zeitablauf`: sagen, dass das Boot, wenn es zulassungspflichtig ist, ohne neue Zulassung
nicht eingesetzt werden darf (§§ 100, 114 Abs 2 Z 1; Ausnahme Erprobung und Überstellung, § 101 Abs 6).

**4.3 `mahnungenGenuegen`, Sperre vor 2000.** Ist `mahnung1` vor dem 1. 1. 2000, ist das Ergebnis `none`; Docstring und Annahmen
nennen das nicht. Vorschlag: Grund nennen oder die Sperre streichen.

**4.4 Vier Wochen.** Die Lesart „am 28. Tag“ ist genannt, die Gegenlesart („28 volle Tage dazwischen“) zeigt kein Satz. Vorschlag: am
Grenztag `.offen` oder ein Beispiel, das beide Lesarten gegenüberstellt.

**4.5 Feste „nein“ und „ja“ bei nicht geprüften Ausnahmen.** `befaehigungEntbehrlich` liefert `some false` auch für Fälle, die unter
§ 119 Abs 1 Z 3 bis 5 oder 9 ausgenommen sein können; `unionszeugnisNoetig` liefert `some true` trotz § 117 Abs 4 und § 119 Abs 1
Z 2; `ausgenommen` liefert `some false`, ohne zu fragen, ob das Fahrzeug im Ausland zugelassen ist (§ 101 Abs 1 Z 1 und 2).
Vorschlag: im Docstring sagen, dass `false` nur „nach diesen Ziffern nicht“ heißt (wie bei `eigeneAusnahme`), bei
`unionszeugnisNoetig` die nicht geprüften Ausnahmen nennen.

**4.6 Befund zum kleinen Motor.** `Schiffsfuehrer.lean`: „ein Verbrennungsmotor unter 4,4 kW nur kein Befähigungszeugnis“ gilt nicht für
Beiboote und die anderen Fälle der Z 7 bis 10, und das Zeugnis entfällt nur bei Sport oder Erholung. Vorschlag: beides dazuschreiben.

**4.7 Feldbeschreibung Werkverkehr.** `Werkverkehr.eigeneGueter` lässt aus § 76 Abs 2 Z 2 lit a „geliehen“ und „vermietet“ aus.
Außerdem ist die Lesart, dass das Fahrzeug- und Besatzungsmerkmal auch für die Arbeitnehmerfahrt (Z 1) gilt, fest verdrahtet; der
Unterschied sollte an einem Beispiel als Lesart ausgewiesen oder offen gelassen werden.

## Ohne Fund

Alkoholgrenzen und Einheiten, Alter nach § 5 Abs 2d, Längen- und Leistungsgrenzen des § 101, die drei Bedingungen des § 102 Abs 6,
Widerrufsgründe, Endtage und Ausstellungsstichtag des § 156 Abs 3, 6 und 7, Stromkilometer des § 121, Strafspannen und
Versuchsstrafbarkeit.

## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 | `kindDarfFortfuehren` hat die Eingabe `erfordernisse` (Voreinstellung `.offen`). |
| 3.1 | `ohneZulassungVerwendbar` gibt `.nein` oder `.offen`. |
| 3.2 | `alkoholAnlass` ohne Messwert `none`. |
| 3.3 | Antwort nennt die Strafbarkeit nach § 42 Abs 2 Z 2. |
| 3.4 | `aufnahmefristZulaessig` gibt `.nein` oder `.offen`; Fristende vor der Erteilung `none`. |
| 3.5 | `gewerbsmaessig` mit Eingabe `angeboten` (§ 75 Abs 3). |
| 4.1 | Die genannten Sätze sind als ausgewiesen gekennzeichnet. Im Maintainer-Commit nachgeholt: ihre Namen stehen nicht mehr in Befunden und Modultabellen (die erste Meldung dazu traf nicht zu). |
| 4.2 | Drei Antworten ergänzt. |
| 4.3, 4.4 | Sperre und Lesart in `mahnungenGenuegen` dokumentiert. |
| 4.5 bis 4.7 | Docstrings und Befund ergänzt; die Lesart zum Werkverkehr steht schon bei `istWerkverkehr`. |
