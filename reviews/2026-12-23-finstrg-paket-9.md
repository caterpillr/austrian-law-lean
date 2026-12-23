# Bericht: FinStrG Paket 9, §§ 143 bis 170 (Strafverfügung, Beschwerde, Bundesfinanzgericht, Wiederaufnahme, Wiedereinsetzung), 23. 12. 2026

Branch `finstrg-paket-9`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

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
| `verhandlungErlaubt`, `zustellweg` | §§ 147, 148 | „persönlich Kenntnis erlangt hat“; „hat jedoch zu unterbleiben“ |
| `abgesondert` | § 149 Abs 1, 5 | „ohne sein Verschulden nicht zugezogen“; „Nach Ablauf von drei Jahren“ |
| `massnahmenfristEnde` | § 150 Abs 2 | „ab dem Wegfall dieser Behinderung“ |
| `darfErkenntnisAnfechten`, `aufschub` | § 151, § 152 Abs 2 | „soweit das Erkenntnis nicht auf Einstellung lautet“; „hat aufschiebende Wirkung“ |
| `anfechtbar`, `darfAktAnfechten` | § 152 Abs 1 | „soweit nicht ein Rechtsmittel für unzulässig erklärt ist“; „derjenige“, „an den der angefochtene Bescheid ergangen ist“ |
| `auszusetzen` | § 152 Abs 2, § 165 Abs 5, § 166 Abs 2 | „nicht öffentliche Rücksichten die sofortige Vollziehung gebieten“ |
| `saeumnisbeschwerde`, `nachholfristErlaubt`, `verlaengerungErlaubt`, `saeumnisende` | § 152 Abs 3, § 161 Abs 5 | „innerhalb von sechs Monaten nicht entschieden“; „Frist bis zu drei Monaten“; „kann einmal verlängert werden“ |
| `inhalt`, `fehlend`, `erledigung` | §§ 153, 156 | „als zurückgenommen gilt“ |
| `beschwerdeVerzichtet`, `zuruecknehmbar` | §§ 154, 155 | „nach Verkündung oder Zustellung“; „bis zur Unterzeichnung der Rechtsmittelentscheidung“ |
| `amtspartei` | § 159 | „erforderlich oder zweckmäßig“ |
| `bfgVerhandlung`, `bfgUmlaufbeschluss` | § 160 | „es sei denn“; „und keine Partei die Durchführung einer mündlichen Verhandlung in der Beschwerde beantragt hat“ (Schlussteil, für lit a bis d); „Unterbleibt nach Abs. 2 oder 3 eine mündliche Verhandlung“ |
| `entscheidung`, `strafeErlaubt` | § 161 Abs 1, 3, 4 | „grundsätzlich in der Sache selbst“ |
| `bfgBraucht`, `empfaenger` | §§ 162, 163 | „soweit zutreffend“ |
| `amtsrevisionBis` | § 169, § 26 Abs 1 VwGG | „mit der Zustellung der Entscheidung an den Amtsbeauftragten“ |
| `berichtigung`, `aufhebung` | § 170 | „bis zum Eintritt der Verjährung der Strafbarkeit“; „nur innerhalb eines Jahres nach Eintritt der Rechtskraft“ |
| `betreiben`, `pruefe`, `letzterTag` | § 165 | „im abgeschlossenen Verfahren nicht geltend gemacht werden konnten“; „innerhalb von drei Monaten“ |
| `standDanach`, `rechtszug`, `strengerErlaubt` | § 166 (und §§ 145, 161, 170) | „darf die Entscheidung im wiederaufgenommenen Verfahren nicht ungünstiger lauten“ |
| `wiedereinsetzung`, `entscheider`, `beschwerdegang` | §§ 167, 168 | „binnen Monatsfrist nach Aufhören des Hindernisses“; „gleichzeitig mit dem Wiedereinsetzungsantrag nachzuholen“; „Nach Ablauf eines Jahres“ |

Aus der Rechtsprechung und nicht aus dem Gesetz: Einspruch durch nicht Zugelassene unwirksam (VwGH 88/16/0201), Akteneinsicht nach Abschluss anfechtbar (Ro 2023/16/0010), Ersatzfreiheitsstrafe unter dem Verschlechterungsverbot und keine gleiche Strafe bei geringerer Schuld (2003/14/0086, 2009/16/0099, 2006/14/0047), strengere Strafe nach Einspruch (2002/14/0073).

## Umkehrschlüsse

Jedes `nein` und `false` ist darauf durchgesehen, ob das Gesetz die Sache wirklich verneint. Geändert: `bfgUmlaufbeschluss` ist jetzt `offen`, wenn die Verhandlung schon nach § 160 Abs 1 nicht nötig war. Als `nein` geblieben sind die Berechtigung zur Beschwerde (Rechtsmittel gibt es nur, soweit ein Gesetz sie einräumt; VwGH Ra 2026/16/0048 zu § 152) und die Fälle mit „nur“, „darf nur“ oder einem Verbot. `nichtGeregelt` liefern `abgesondert`, `aufschub`, `berichtigung`, `aufhebung`, `pruefe` und `wiedereinsetzung`.

## Befunde

* **Der Einspruch eines Nebenbeteiligten hilft dem Beschuldigten nicht,** und beim Bundesfinanzgericht eingebracht wahrt er die Frist nicht, anders als eine Beschwerde.
* **Nur der Einspruch gegen eine Strafverfügung setzt den Beschuldigten einer strengeren Strafe aus,** nicht seine Beschwerde und nicht sein Antrag auf Wiederaufnahme.
* **Eine Einstellung kann der Beschuldigte nicht anfechten, der Amtsbeauftragte schon,** wenn ein Spruchsenat entschieden hat.
* **Wer beim Bundesfinanzgericht eine Verhandlung will, muss sie schon in der Beschwerde beantragen.** Dann kann das Gericht nur absehen, wenn alle Parteien verzichten.
* **Beim Bundesfinanzgericht verhandelt auch der Einzelrichter öffentlich,** der Einzelbeamte der Finanzstrafbehörde nie.
* **Nach einer Bestrafung kann die Behörde wegen neuer Tatsachen nicht zum Nachteil wiederaufnehmen.**
* **Seit 20. Juli 2024 fehlt in § 146 der Widerruf des Verzichts;** ob § 145 Abs 3 noch hilft, ist offen.

## Auslegungen, bitte prüfen

Alle stehen mit beiden Lesarten im Kopf der Module; das Ergebnis ist jeweils `offen`, soweit nicht anders gesagt.

* **Widerruf des Verzichts bei der vereinfachten Strafverfügung seit 2024.**
* **Beschuldigter, der nicht Adressat eines Bescheides ist.**
* **Verzicht auf die Beschwerde vor der Verkündung.**
* **Säumnisfrist, die an einem freien Tag endet.**
* **Behörde holt die Entscheidung nach, die Verspätung war nicht überwiegend ihre Schuld** (§ 152 Abs 3 gegen § 161 Abs 5).
* **Umlaufbeschluss in den Fällen des § 160 Abs 1** und bei Schweigen eines Mitglieds.
* **Aufhebung nach § 170 vor der Rechtskraft.**
* **Antrag des Amtsbeauftragten auf Wiederaufnahme wegen lit a oder e** und ob die Entscheidung danach strenger sein darf.
* **Strengere Entscheidung nach Wiederaufnahme von Amts wegen:** `ja`, weil § 166 Abs 6 nur den Antrag nennt und die Wiederaufnahme nach einer Einstellung sonst sinnlos wäre.

## Gesucht

VwGH, OGH und VfGH nach Norm zu jedem Paragraphen; Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Materialien: ErläutRV 874 und 2007 BlgNR XXIV. GP, 896 BlgNR XXV. GP, 190 BlgNR XXVI. GP, 1534 und 2598 BlgNR XXVII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Beweiswiederholung (§ 158), Wertersatz und Wirkung zugunsten anderer (§ 161 Abs 2 und 3 Satz 2, § 166 Abs 5 und 6 Satz 2), Vorlagebericht (§ 156 Abs 3), Kosten des Kurators (§ 147); mit Gründen in den Modulköpfen.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Acht Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren, mit dem Stand von main nach PR #1317: ohne Fehler und Warnung.
* **Mutation,** getötete von gültigen Mutanten: Strafverfuegung 94 von 94, Beschwerde 86 von 91, Beschwerdeverfahren 96 von 97, Wiederaufnahme 66 von 69. Sechs der neun Überlebenden zeigten fehlende Beispiele in `inhalt`, `bfgVerhandlung` und `betreiben`; diese sind ergänzt, und die drei Funktionen haben beim zweiten Lauf keine Überlebenden. Die übrigen drei sind gleichwertig (vertauschte Seiten von `Wertung.und`).
* **Schlussteile:** Im reinen Text ist nicht zu sehen, ob Worte nach einer Aufzählung nur zur letzten lit gehören; so war § 160 Abs 2 zuerst falsch gelesen. Alle 375 FinStrG-Dokumente in `stand/` sind deshalb nach der Auszeichnung des RIS durchsucht. Die gefundenen Schlussteile sind durchgesehen, die mit einer Bedingung (§§ 23, 33, 40, 165) auch gegen den Code; kein weiterer Fehler.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, bei der Rechtsprechung auch, ob das Zitat aus der genannten Entscheidung stammt.
* **Doppelte Satznamen:** keine neuen.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
