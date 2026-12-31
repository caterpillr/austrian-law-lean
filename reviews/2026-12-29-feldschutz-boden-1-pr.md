# Review (zweiter Durchgang): Tiroler Feldschutzgesetz 2000 und Bgld. Bodenschutzgesetz, 29. 12. 2026

Unabhängige Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Erst wurden nur Gesetzestexte und Fragen gelesen und eigene
Antworten samt Grenzwerten notiert, danach das Modell verglichen. Geprüft: `AustrianLawLean/TirFeldSchG/Feldschutz.lean`,
`AustrianLawLean/BgldBodSchG/Bodenschutz.lean`, `AustrianLawLean/Fragen/FeldschutzBoden.lean`. Nicht beurteilt: frühere Fassungen,
FG 1975 §§ 4 und 18, Verordnungen nach § 10 Bgld. Keine Rechtsauskunft.

Ergebnis: keine Funde der Klasse 1. Die vier Antworten und die Grenzwerte (999/1000 cm, 59/60 Monate, 4/10 und 5/10, 3/4 Jahre,
145/7.300 und 36/2.200 Euro) stimmen mit den eigenen Antworten überein, mit den unten genannten Einschränkungen.

## Klasse 1
Keine.

## Klasse 2

**2.1 Beide Module, `## Rechtsprechung`: „Nicht abgefragt“ ist überholt.** Die Wortsuche beim VwGH, VfGH und OGH ist gelaufen und
Entscheidungen sind gespeichert. Gelesen: VwGH Ra 2017/06/0101 und Ra 2017/06/0109 (25. 4. 2018, ECLI:AT:VWGH:2018:RA2017060101.L00
und …109.L00), Ra 2018/06/0065 (14. 8. 2020), Ra 2015/07/0124 (17. 12. 2015), Ra 2015/07/0047 (16. 11. 2017). Keine entscheidet zu
§ 6 oder § 7 Tirol; § 10 kommt nur im Revisionsvorbringen vor. Sie betreffen § 4 (Erhaltungspflicht verdrängt die Bauordnung nicht;
die Übung nach § 4 Abs 3 muss nicht bis kurz vor das Verfahren reichen; Aussetzung nach § 38 AVG). Am Modell ändern sie nichts.
Zum Bgld. Bodenschutzgesetz brachte die Suche keine Entscheidung.
Vorschlag: Abfrage mit Datum, Gerichten und Suchwort beschreiben, die drei Aussagen zu § 4 als nicht modelliert nennen, den Satz
„ob Gerichte … anders gelesen haben, ist offen“ auf „in der Wortsuche keine Entscheidung dazu“ ändern (LVwG nicht abgefragt).

## Klasse 3

**3.1 Tirol, `## Befunde`, Punkt `auftrag_ausschluss_bleibt`:** „Ist der Auftrag nach § 7 Abs 4 ausgeschlossen, bleibt er es“. Der Satz
zeigt nur lit a am Muster. Vorschlag: Befund auf lit a einschränken.

**3.2 Tirol, `c_strafbar_nur_solange` und `strafbarLitC`:** Der Satz entfaltet nur `&&`, ist nicht als solcher gekennzeichnet und steht
als Schlüsselsatz in der Modultabelle. Vorschlag: im Docstring ausweisen und in der Modultabelle durch `c_strafbar_beispiele` ersetzen.

**3.3 Bgld, `wiese_ohne_hygienisierung_verboten`, `energiewald_nicht_verboten`, `## Befunde`:** „unabhängig von der Mahd-Frist“ und „gilt
nur für lit f“ sind nur an einzelnen Mustern gezeigt. Für § 7 Abs 1 lit a, b, c, d, e und die Hanglage in Abs 2 gibt es keinen Satz;
ein Streichen dieser Glieder in `aufbringungVerboten` bliebe unbemerkt.
Vorschlag: `theorem wiese_nur_hygienisiert (s) (f) (h : f.wiese = true) : aufbringungVerboten s false f = true` und je Glied ein
Beispiel.

**3.4 Bgld, `strafe_grenzen`:** „14 499 nein“ gilt nur ohne VStG § 20: Überwiegen die Milderungsgründe beträchtlich oder ist der
Beschuldigte ein Jugendlicher, kann die Mindeststrafe (145 und 36 Euro) bis zur Hälfte unterschritten werden. Vorschlag: im Kopf unter
„Nicht modelliert“ und am `strafeImRahmen` nennen.

**3.5 Bgld, `aufbringungVerboten`:** `false` heißt nur „kein Verbot nach § 7 Abs 1 bis 3“, nicht „erlaubt“ (§ 6 Abs 2 und 9, § 7 Abs 5
bleiben). Vorschlag: so in den Docstring.

**3.6 Bgld, `befristungZulaessig`:** ganze Jahre; „drei Jahre und ein Monat“ ist nicht eingebbar, obwohl der Text „maximal drei Jahre“
sagt. Im Kopf ausgewiesen. Vorschlag: Monate, `monate ≤ 36`.

## Klasse 4

* Tirol, Abdeckung: § 7 Abs 2 (Antragsrecht) und Abs 3 (Parteistellung, Duldung) fehlen unter „Nicht modelliert“.
* Bgld, Abdeckung: §§ 1, 2 und § 15 Abs 3 (Versuch strafbar) fehlen unter „Nicht modelliert“.
* Tirol, „Nicht modelliert“ zu §§ 8 und 9: Die Frist begründet nur das Auslassen von § 9; das Verbot des § 8 Abs 1 hat keine Frist.
* Tirol, „Nicht modelliert“ zu § 2: Der Halbsatz „nur die Litera des § 10 Abs 1 lit a …“ ist unverständlich.
* Bgld, „Nicht modelliert“ zu §§ 3 und 4: „nur die Strafbestimmung § 15 Abs 2 ist im Muster angelegt“ ist unverständlich (es gibt
  nur den Rahmen `rahmenAbs2`).
* Bgld, `## Befunde`: die Werte zu Abs 2 stehen in `strafe_grenzen_abs2`, nicht in `strafe_grenzen`.
* Tirol, `hoechstCent`: 3.500 und 7.000 Euro sind durch keinen Satz festgelegt (nur Größenvergleich). Vorschlag: ein Satz mit allen
  sechs Beträgen.

## Hinweis zum Gesetzestext (kein Fund am Modell)

Bgld § 3 Abs 1 Z 6 und § 6 Abs 9 verweisen für „Aufbringen“ auf § 2 Z 7 (Müllkompost), § 6 Abs 6 richtig auf Z 8; § 9 Abs 5 nennt den
„Verdacht im Sinne des Abs. 3“, der in Abs 4 steht. Kandidaten für die Seite „Fehler“, erst nach Prüfung der Fassungsgeschichte.

## Drei „ohne Wirkung“-Einträge nachgelesen
Tirol § 3 (Strafe läuft über § 2 Abs 2 lit i), Tirol § 12 und Bgld § 1: bestätigt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Abschnitte „Rechtsprechung“ neu gefasst: Wortsuche, gelesene VwGH-Entscheidungen, LVwG nicht abgefragt. |
| 3.1 | Befund auf lit a eingeschränkt. |
| 3.2 | Als ausgewiesen gekennzeichnet; Befund und Modultabelle nennen `c_strafbar_beispiele`. |
| 3.3 | Satz allgemein bewiesen; je Glied ein Beispiel. |
| 3.4, 3.5 | VStG § 20 und die Bedeutung von `false` im Text genannt. |
| 3.6 | Befristung in Monaten (höchstens 36). |
| Klasse 4 | Lücken unter „Nicht modelliert“ ergänzt, Wortlaut berichtigt, Satz `hoechst_stufen` für die Strafrahmen. |
| Hinweis zum Gesetzestext | Nicht geändert; keine Fehlerseite ohne Prüfung der Fassungsgeschichte. |

## Nachprüfung der Lean-Aussagen (dritter Durchgang)

Ein weiterer Durchgang las nur Modulköpfe, Docstrings und Sätze beider Module, ohne Klasse-1-Fund.

| Fund | Was geschah |
|---|---|
| Eintrag in `site/befunde.md` falsch verkürzt (Müllkompost, Abstand zum Wald, Ende des Auftrags) | Eintrag neu geschrieben. |
| Docstrings `musterGrundflaeche`, `musterBewuchsstand` passen nicht zu den Werten | Berichtigt. |
| „hygienisiert“ bei Klärschlamm und Müllkompost ist eine Lesart | Als Lesart benannt. |
| Befund zu lit a, Satz zu lit c, Wiesenverbot, fehlende Beispiele je Glied | Wie oben bei 3.1 bis 3.3; Beispiele zu lit b und den Ausnahmen ergänzt. |
