# Bericht: FinStrG Paket 9, §§ 143 bis 170 (Strafverfügung, Beschwerde, Bundesfinanzgericht, Wiederaufnahme, Wiedereinsetzung), 23. 12. 2026

Branch `finstrg-paket-9`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Dieser Bericht beschreibt den Stand nach dem Review; die Änderungen stehen in `2026-12-23-finstrg-paket-9-review.md` unter „Erledigung“.

## Was dazukommt

* `FinStrG/Strafverfuegung.lean`: §§ 143 bis 149 (Strafverfügung, Einspruch, vereinfachte Strafverfügung des Zollamts, unbekannter Aufenthalt, selbständiges und abgesondertes Verfahren).
* `FinStrG/Beschwerde.lean`: §§ 150 bis 156 (Berechtigung, Aufschub, Säumnis, Inhalt, Verzicht, Zurücknahme, Mängel).
* `FinStrG/Beschwerdeverfahren.lean`: §§ 157 bis 163, 169, 170 (Verhandlung und Entscheidung des Bundesfinanzgerichts, Amtsrevision, Berichtigung, Aufhebung).
* `FinStrG/Wiederaufnahme.lean`: §§ 165 bis 168 (Wiederaufnahme, Wiedereinsetzung).
* `Fragen/FinanzstrafrechtRechtsmittel.lean`: acht Fragen.
* `FinStrG/Geltung.lean`: eine Novelle (1. März 2014) mit Grenztag; sonst nur Überschriften.

§ 164 ist aufgehoben. Wiederverwendet: `BAO.Fristen`, `Erkenntnis` (Frist, Belehrung, Einbringungsstelle), `Abstimmung`, `Behoerden`, `Verhandlung`, `Verjaehrung`, `Zustaendigkeit`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `grundlageGenuegt`, `strafverfuegungErlaubt` | § 143 Abs 1, 3 | „zu dem der Beschuldigte Stellung zu nehmen Gelegenheit hatte, ausreichend geklärt“; „Eine Strafverfügung ist ausgeschlossen“ |
| `widerrufBis`, `verzichtBindet`, `einspruchVerzichtet` | § 145 Abs 3, § 154 | „binnen drei Tagen schriftlich oder zur Niederschrift widerrufen“; „der Inhalt der zu erwartenden Strafverfügung bekannt war“ |
| `einspruchWirksam`, `folge` | § 145 Abs 1, 2, 4, 5 | „tritt die Strafverfügung außer Kraft“; „Erheben nur Nebenbeteiligte rechtzeitig Einspruch“ |
| `geringfuegig`, `vereinfachteErlaubt`, `zollVerzichtWiderrufbar` | § 146 | „darf nur erlassen werden, wenn“; „bis zu einem Höchstausmaß von 3 000 Euro“ |
| `verhandlungErlaubt`, `zustellweg` | §§ 147, 148, § 56 Abs 3 | „persönlich Kenntnis erlangt hat“; „hat jedoch zu unterbleiben“ |
| `abgesondert` | § 149 Abs 1, 5 | „ohne sein Verschulden nicht zugezogen“; „Nach Ablauf von drei Jahren“ |
| `massnahmenfristEnde` | § 150 Abs 2 | „ab dem Wegfall dieser Behinderung“ |
| `darfErkenntnisAnfechten`, `aufschub` | § 151, § 152 Abs 2 | „soweit das Erkenntnis nicht auf Einstellung lautet“; „hat aufschiebende Wirkung“ |
| `anfechtbar`, `darfAktAnfechten` | § 152 Abs 1 | „soweit nicht ein Rechtsmittel für unzulässig erklärt ist“; „derjenige“, „an den der angefochtene Bescheid ergangen ist“; dazu § 93 Abs 7, § 99 Abs 3a und 6 |
| `auszusetzen` | § 152 Abs 2, § 165 Abs 5, § 166 Abs 2 | „nicht öffentliche Rücksichten die sofortige Vollziehung gebieten“ |
| `saeumnisbeschwerde`, `nachholfristErlaubt`, `verlaengerungErlaubt`, `saeumnisende` | § 152 Abs 3, § 161 Abs 5 | „innerhalb von sechs Monaten nicht entschieden“; „Frist bis zu drei Monaten“; „kann einmal verlängert werden“ |
| `inhalt`, `fehlend`, `erledigung` | §§ 153, 156 | „als zurückgenommen gilt“ |
| `beschwerdeVerzichtet`, `zuruecknehmbar` | §§ 154, 155 | „nach Verkündung oder Zustellung“; „bis zur Unterzeichnung der Rechtsmittelentscheidung“ |
| `amtspartei` | § 159 | „erforderlich oder zweckmäßig“ |
| `bfgVerhandlung`, `bfgUmlaufbeschluss` | § 160 | „es sei denn“; „und keine Partei die Durchführung einer mündlichen Verhandlung in der Beschwerde beantragt hat“ (Schlussteil, für lit a bis d); „Unterbleibt nach Abs. 2 oder 3 eine mündliche Verhandlung“ |
| `entscheidung`, `strafeErlaubt` | § 161 Abs 1, 3, 4 | „grundsätzlich in der Sache selbst“; „nur bei Anfechtung durch den Amtsbeauftragten zulässig“ |
| `alsHaetteErBeschwerde`, `verfallsfolge` | § 161 Abs 2, 3 | „als wäre auch von diesen Personen eine Beschwerde eingebracht worden“; „so ist der Verfall aufzuheben“ |
| `bfgBraucht`, `empfaenger` | §§ 162, 163 | „soweit zutreffend“ |
| `amtsrevisionBis` | § 169, § 26 Abs 1 VwGG | „mit der Zustellung der Entscheidung an den Amtsbeauftragten“ |
| `berichtigung`, `aufhebung` | § 170 | „bis zum Eintritt der Verjährung der Strafbarkeit“; „nur innerhalb eines Jahres nach Eintritt der Rechtskraft“ |
| `betreiben`, `pruefe`, `fristOffen` | § 165, § 31 Abs 2 | „im abgeschlossenen Verfahren nicht geltend gemacht werden konnten“; „innerhalb von drei Monaten“ |
| `standDanach`, `rechtszug`, `strengerErlaubt` | § 166 (und §§ 145, 161, 170) | „darf die Entscheidung im wiederaufgenommenen Verfahren nicht ungünstiger lauten“ |
| `wiedereinsetzung`, `entscheider`, `beschwerdegang` | §§ 167, 168 | „binnen Monatsfrist nach Aufhören des Hindernisses“; „gleichzeitig mit dem Wiedereinsetzungsantrag nachzuholen“; „Nach Ablauf eines Jahres“ |

Aus der Rechtsprechung und nicht aus dem Gesetz: Einspruch durch nicht Zugelassene unwirksam (VwGH 88/16/0201), Akteneinsicht nach Abschluss anfechtbar (Ro 2023/16/0010), Ersatzfreiheitsstrafe unter dem Verschlechterungsverbot und keine gleiche Strafe bei geringerer Schuld (2003/14/0086, 2009/16/0099, 2006/14/0047), strengere Strafe nach Einspruch (2002/14/0073) und nach Aufhebung wegen Unzuständigkeit (83/15/0161), Wiedereinsetzung nur bei verfahrensrechtlichen Fristen (2013/16/0215).

## Umkehrschlüsse

Die erste Durchsicht hat zwei übersehen: `darfAktAnfechten` verneinte Beschwerderechte, die §§ 93 und 99 eigens einräumen, und `anfechtbar` übertrug einen Rechtssatz zur Akteneinsicht auf alle Anordnungen. Beides ist berichtigt. Als `nein` geblieben sind die Berechtigung zur Beschwerde ohne eigenes Recht (Rechtsmittel gibt es nur, soweit ein Gesetz sie einräumt; VwGH Ra 2026/16/0048 zu § 152) und die Fälle mit „nur“, „darf nur“ oder einem Verbot. `nichtGeregelt` oder `none` liefern `abgesondert`, `aufschub`, `berichtigung`, `aufhebung`, `betreiben`, `pruefe` und `wiedereinsetzung`; `offen` ist `bfgUmlaufbeschluss`, wenn die Verhandlung schon nach § 160 Abs 1 nicht nötig war.

## Befunde

* **Der Einspruch eines Nebenbeteiligten hilft dem Beschuldigten nicht,** und beim Bundesfinanzgericht eingebracht wahrt er die Frist nicht, anders als eine Beschwerde.
* **Von seinen eigenen Schritten setzt den Beschuldigten nach dem Gesetz nur der Einspruch gegen eine Strafverfügung einer strengeren Strafe aus,** nicht seine Beschwerde und nicht sein Antrag auf Wiederaufnahme. Ausnahme nach dem VwGH: Eine unzuständige Behörde hatte entschieden.
* **Eine Einstellung kann der Beschuldigte nicht anfechten, der Amtsbeauftragte schon,** wenn ein Spruchsenat entschieden hat.
* **In den vier Fällen des § 160 Abs 2 sichert nur ein Antrag in der Beschwerde die Verhandlung.** Dann kann das Gericht nur absehen, wenn alle Parteien verzichten.
* **Beim Bundesfinanzgericht verhandelt auch der Einzelrichter öffentlich,** der Einzelbeamte der Finanzstrafbehörde nie.
* **Nach einer Bestrafung kann die Behörde wegen neuer Tatsachen nicht zum Nachteil wiederaufnehmen.**
* **Seit 20. Juli 2024 fehlt in § 146 der Widerruf des Verzichts;** ob § 145 Abs 3 noch hilft, ist offen.

## Auslegungen, bitte prüfen

Alle stehen mit beiden Lesarten im Kopf der Module; das Ergebnis ist jeweils `offen`, soweit nicht anders gesagt.

* **Widerruf des Verzichts bei der vereinfachten Strafverfügung seit 2024.**
* **Beschuldigter, der nicht Adressat eines Bescheides ist.**
* **Verzicht auf die Beschwerde vor der Verkündung.**
* **Fristen, die an einem freien Tag enden:** Säumnis (§ 152 Abs 3), Nachholung, drei Jahre (§ 149 Abs 5), ein Jahr (§ 168 Abs 4, § 170 Abs 4) und § 31 Abs 2.
* **Verlängerung der Verjährungsfrist nach der Rechtskraft** (§ 165 Abs 6 mit § 31 Abs 2).
* **Andere Verfahrensanordnungen als die Akteneinsicht nach Abschluss des Verfahrens.**
* **Hindernis, das vor der versäumten Frist endete** (§ 167).
* **Ersatzfreiheitsstrafe von einem Tag und Wertersatz statt Verfall** unter dem Verschlechterungsverbot.
* **Andere Finanzordnungswidrigkeiten in der vereinfachten Strafverfügung vor 20. Juli 2022.**
* **Behörde holt die Entscheidung nach, die Verspätung war nicht überwiegend ihre Schuld** (§ 152 Abs 3 gegen § 161 Abs 5).
* **Umlaufbeschluss in den Fällen des § 160 Abs 1** und bei Schweigen eines Mitglieds.
* **Aufhebung nach § 170 vor der Rechtskraft.**
* **Antrag des Amtsbeauftragten auf Wiederaufnahme wegen lit a oder e** und ob die Entscheidung danach strenger sein darf.
* **Strengere Entscheidung nach Wiederaufnahme von Amts wegen:** `ja`, weil § 166 Abs 6 nur den Antrag nennt und die Wiederaufnahme nach einer Einstellung sonst sinnlos wäre.

## Gesucht

VwGH, OGH und VfGH nach Norm zu jedem Paragraphen; Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Materialien: ErläutRV 874 und 2007 BlgNR XXIV. GP, 24 und 896 BlgNR XXV. GP, 190 BlgNR XXVI. GP, 1534 und 2598 BlgNR XXVII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Beweiswiederholung (§ 158), Vorlagebericht (§ 156 Abs 3), Kosten des Kurators (§ 147), Höhe des Wertersatzes, Verhältnis des § 160 zu Art 6 EMRK und Art 47 GRC. Was weggelassen ist, steht im Kopf jedes Moduls unter „Nicht modelliert“.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Acht Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren, mit dem Stand von main nach StVG Paket 5: ohne Fehler und Warnung.
* **Mutation nach dem Review,** getötete von gültigen Mutanten: Strafverfuegung 115 von 118, Beschwerde 93 von 95, Beschwerdeverfahren 132 von 133, Wiederaufnahme 98 von 101. Vier der neun Überlebenden zeigten fehlende Beispiele in `widerrufBis`, `beschwerdeVerzichtet` und `bfgUmlaufbeschluss`; diese sind ergänzt, und die drei Funktionen haben beim zweiten Lauf keine Überlebenden. Die übrigen fünf sind gleichwertig (vertauschte Seiten von `Wertung.und`).
* **Schlussteile:** Im reinen Text ist nicht zu sehen, ob Worte nach einer Aufzählung nur zur letzten lit gehören; so war § 160 Abs 2 zuerst falsch gelesen. Alle 375 FinStrG-Dokumente in `stand/` sind deshalb nach der Auszeichnung des RIS durchsucht. Die gefundenen Schlussteile sind durchgesehen, die mit einer Bedingung (§§ 23, 33, 40, 165) auch gegen den Code; kein weiterer Fehler.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, bei der Rechtsprechung auch, ob das Zitat aus der genannten Entscheidung stammt.
* **Doppelte Satznamen:** keine neuen.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
