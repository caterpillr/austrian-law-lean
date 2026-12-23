# Bericht: FinStrG Paket 8, §§ 115 bis 142 (Untersuchungsverfahren, Verhandlung, Abstimmung, Erkenntnis), 23. 12. 2026

Branch `finstrg-paket-8`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Untersuchungsverfahren.lean`: §§ 115 bis 124 (Vernehmung, Ladung, Vorführung, Amtshilfe, Nebenbeteiligte, Vorfragen, Einstellung, Amtsbeauftragter).
* `FinStrG/Verhandlung.lean`: §§ 125 bis 128, 130, 135 (Anberaumung, Verzicht, Abwesenheit, Öffentlichkeit, Dolmetscher, Ordnung im Saal, Niederschrift).
* `FinStrG/Abstimmung.lean`: § 125 Abs 4, §§ 129, 131 bis 133 (Beratung, Mehrheit, Enthaltung, Umlaufbeschluss).
* `FinStrG/Erkenntnis.lean`: §§ 134, 136 bis 142, dazu § 150 Abs 2 bis 4 (Verkündung, Spruch, Rechtsmittelbelehrung, Anmeldung, Haft nach dem Erkenntnis).
* `Fragen/FinanzstrafrechtErkenntnis.lean`: sieben Fragen.
* `FinStrG/Geltung.lean`: vier Novellen und ihre Grenztage (`novellen_grenztage_erkenntnis`); sonst nur der Kopf.

Wiederverwendet: `StPO.SenatAbstimmung` (Vergleich), `BAO.Fristen`, `FinStrG.Zeugen` (Vorführung, Ordnungsstrafe), `Einleitung`, `Untersuchungshaft`, `Zustaendigkeit`, `Spruchsenate`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `anhoerung` | §§ 116, 118 | „im Interesse der Wahrheitsfindung untunlich“ |
| `ladungVollstaendig`, `vorfuehrung` | § 117 | „wenn dies in der Vorladung angedroht war“ |
| `ablehnung`, `dateneinsicht` | § 120 Abs 2, 3 | „Abgabenbehörden gegenüber ausdrücklich auferlegt“ |
| `zuziehung` | § 122 | „wenn ihr Aufenthalt bekannt ist“; „wenn die Wichtigkeit der Sache es erfordert“ |
| `gebunden` | § 123 | „von Amts wegen vorzugehen“ |
| `einstellen`, `antragErlaubt`, `beschwerdeMoeglich` | § 124 Abs 1, § 25 Abs 1 | „von der weiteren Durchführung“; „nach Ablauf von sechs Monaten ab der Einleitung“; „ist ein Rechtsmittel unzulässig“ |
| `schrittNachAktenvorlage`, `vorbereitungszeit` | § 125 Abs 1 | „in der Regel“; „ein Zeitraum von wenigstens zwei Wochen“ |
| `deckelCent`, `einzelbeamter` | § 125 Abs 2, § 128 Abs 4 | „kein 10 000 Euro“; „kein 33 000 Euro übersteigender“ |
| `durchfuehrung` | § 125 Abs 3 | „sowie der Amtsbeauftragte“; „wenn das Verfahren einzustellen ist“ |
| `umlaufbeschluss` | § 125 Abs 4 | „wenn keines dieser Mitglieder widerspricht“ |
| `abwesenheitsverfahren` | § 126 | „ohne durch Krankheit, Behinderung oder ein sonstiges begründetes Hindernis abgehalten zu sein“ |
| `dolmetscherNoetig` | § 127 Abs 1 | „gehörlos oder hochgradig hör- oder sprachbehindert“ |
| `nichtOeffentlich` | § 127 Abs 2, 3 | „wenn und solange“; „in dessen Interesse geboten“ |
| `vertrauenspersonen` | § 127 Abs 4 | „zwei an der Sache nicht beteiligte Personen ihres Vertrauens“ |
| `entfernungErlaubt`, `mitteilungspflicht`, `ordnungsstrafe`, `aufnahme` | § 127 Abs 6 bis 9 | „ausnahmsweise“; „nach vorausgegangener Androhung“; „nur über Anordnung des Verhandlungsleiters für die Abfassung der Niederschrift“ |
| `redefolge` | § 130 Abs 2, 3 | „so gebührt dem Beschuldigten jedenfalls das Schlußwort“ |
| `beweisWiederholen` | § 128 Abs 3 | „bei deren Aufnahme er nicht zugegen war“ |
| `niederschriftBraucht`, `niederschriftBekommen` | § 135 | „in Abs. 1 lit. a bis d und g genannten Bestandteile“; „auf Verlangen“ |
| Zählregeln in `Abstimmung` | §§ 131, 132 | „die dem Beschuldigten nachteiligste Stimme der zunächst minder nachteiligen zugezählt“ |
| `ausgang`, `hausarrestAusschluss` | § 136, § 25 Abs 1 | „von der Verhängung einer Strafe abzusehen“; „nicht erwiesen werden kann“; „im Falle einer nach § 15 Abs. 3 verhängten Freiheitsstrafe“ |
| `gruendeNichtOeffentlich` | § 134 | „soweit dabei Verhältnisse oder Umstände zur Sprache kommen“ |
| `erkenntnisBraucht`, `unterschreibt`, `spruchBraucht` | §§ 137, 138 | „die Bezeichnung des erkennenden Spruchsenates“; „die Anrechnung einer allfälligen vorläufigen Verwahrung oder Untersuchungshaft“ |
| `beschwerdefristEnde`, `stelleRichtig` | § 140 Abs 2 bis 4, § 150 Abs 2, 3 | „so wird die Rechtsmittelfrist nicht in Lauf gesetzt“; „eine längere als die gesetzliche Frist“ |
| `anmeldungGenuegt`, `vereinfachteAusfertigung` | § 150 Abs 4, § 141 Abs 3 | „innerhalb einer Woche“; „bei der mündlichen Verhandlung weder anwesend noch vertreten“ |
| `haftZulaessig`, `haftbescheidKorrekt`, `haftDauertNoch` | § 142, § 87 Abs 1, § 88 Abs 2, 6 | „ungeachtet der Sicherheitsleistung“; „jedoch längstens auf die Dauer der im Erkenntnis angeordneten Freiheitsstrafe“ |

Aus der Rechtsprechung und nicht aus dem Gesetz: keine Bindung an Abgabenbescheide (VwGH 2011/16/0238), Bescheinigung des Hindernisses vor der Beschlussfassung (2002/16/0054), Verhandlung ohne wirksame Ladung (2012/16/0123), Einverständnis des Verteidigers (91/16/0093), kein Schuldspruch ohne Einleitung wegen derselben Sache (2009/16/0083), Folge der unterlassenen Belehrung über die Anmeldung (Ra 2021/16/0057).

## Befunde

* **Seit 1. September 2025 schließt das übereinstimmende Verlangen die Öffentlichkeit nicht mehr aus.**
* **Vom 23. Juli 2019 bis 6. August 2020 passten § 58 Abs 2 lit a und § 125 Abs 2 nicht zusammen:** 10 000 gegen 15 000 Euro bei Vergehen nach § 53 Abs 2. Der Fehler ist behoben, eine Fehlerseite ist nicht angelegt.
* **Wer in der Verhandlung war, aber vor der Verkündung ging, muss die Beschwerde trotzdem anmelden,** bekommt aber eine Ausfertigung mit Begründung (§ 150 Abs 4 gegen § 141 Abs 3).
* **Fehlende Rechtsmittelbelehrung:** Die Monatsfrist läuft nicht. **Fehlende Belehrung über die Anmeldung:** Die Woche läuft trotzdem.
* **Drei Mitglieder, drei Strafen: Bringt auch die Teilung der Frage keine Mehrheit, gilt die mittlere.** Enthält sich, wer für den Freispruch war, gilt die niedrigere der beiden anderen.
* **Bei mehreren Taten dürfen sich manchmal alle drei Mitglieder bei der Strafe enthalten;** was dann gilt, regelt § 132 nicht.
* **Der Vorsitzende kann auch bei der Schuld überstimmt werden,** anders als beim kleinen Schöffengericht.
* **Eine Ladung ohne ausdrückliche Forderung des persönlichen Erscheinens trägt keine Vorführung.**

## Auslegungen, bitte prüfen

Alle stehen mit beiden Lesarten im Kopf der Module; das Ergebnis ist jeweils `offen`, soweit nicht anders gesagt.

* **Bindung an Bescheide anderer Behörden und an Strafurteile (§ 123).**
* **Ersuchen ohne bestimmte Person und Dateneinsicht in Gerichtsfällen (§ 120).**
* **Verhandlung genau am 14. Tag nach der Zustellung,** und bis zum nächsten Werktag, wenn dieser ein freier Tag ist.
* **Sechs Monate bis zum Einstellungsantrag:** Das Modell verschiebt ein Ende am Wochenende nicht.
* **Mitteilung nach einer Entfernung wegen Störung** (§ 127 Abs 6 oder 7).
* **Geringfügige Tat (§ 25 Abs 1):** Das Modell stellt ein.
* **Einzelbeamter nach dem Unzuständigkeitsbescheid, wenn sich ein höherer Betrag zeigt.**
* **Fehlende Information über die Folgen des Ausbleibens seit 2022.**
* **Drei oder vier Vertrauenspersonen bei zwei Berechtigten.**
* **Schweigen eines Mitglieds beim Umlaufbeschluss.**
* **Entscheidungsgründe gegen Jugendliche ohne Umstände nach § 48a BAO.**
* **Haft nach § 142 über zwei Monate** (§ 87 Abs 4 sinngemäß) und Fluchtgefahr bei festem Wohnsitz.
* **Zu kurz angegebene Beschwerdefrist:** Es gilt die gesetzliche (§ 93 Abs 5 BAO über § 56 Abs 2).

## Gesucht

VwGH, OGH und VfGH nach Norm zu jedem Paragraphen; Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Materialien: ErläutRV 874 und 2007 BlgNR XXIV. GP, 1534 BlgNR XXVII. GP, 129 BlgNR XXVIII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Registerabfragen und Auslandsverkehr (§ 120 Abs 3 und 4), abgesondertes Verfahren (§ 149), Teilung der Frage bei der Abstimmung (§ 131 Abs 4 Satz 1), Beschwerdeverfahren (§§ 151 ff), Wiedereinsetzung (§ 167), Mitteilung an andere Stellen (§ 141 Abs 2), Amtssignatur (§ 137 lit f).
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Sieben Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren, nach dem Einarbeiten des Reviews und mit dem Stand von main (StVG Paket 4): ohne Fehler und Warnung.
* **Mutation,** getötete von gültigen Mutanten: Untersuchungsverfahren 47 von 51, Abstimmung 41 von 45, Verhandlung 116 von 118, Erkenntnis 87 von 90. Alle Überlebenden sind gleichwertig: vertauschte Seiten von `Wertung.und` oder `Wertung.oder`, bei `schuldig` drei andere Schreibweisen von „mindestens zwei von drei Stimmen“, bei `tatenFuerStrafe` vertauschte Stimmen in der symmetrischen Funktion `schuldig`. Nach dem Review sind nur die geänderten und neuen Funktionen noch einmal geprüft: Untersuchungsverfahren 10 von 12, Abstimmung 3 von 3, Verhandlung 27 von 29, Erkenntnis 32 von 35; die Überlebenden sind vertauschte Seiten von `Wertung.und` oder `Wertung.oder`.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `zitate.py` für die neuen Module ohne Fehlzitat; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, bei der Rechtsprechung auch, ob das Zitat aus der genannten Entscheidung stammt.
* **Doppelte Satznamen:** keine neuen.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
