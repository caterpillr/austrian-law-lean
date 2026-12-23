# AußStrG Paket 6: §§ 143 bis 164 (Verlassenschaftsverfahren, erster Teil)

Stand: 23. Dezember 2026, Branch `ausstr-6`, nach den Korrekturen aus dem [Review](2026-12-23-ausstrg-paket-6-review.md). Ohne Gate, ohne Vollbau, nicht gepusht.

## Umfang

24 Bestimmungen (§§ 143 bis 164 samt 145a und 160a) in sechs neuen Modulen unter `AustrianLawLean/AussStrG/`:

| Modul | Paragrafen |
|---|---|
| `Todesfallverfahren` | 143 bis 146 |
| `Nachlasssicherung` | 147 bis 152 |
| `AbhandlungUnterbleiben` | 153 |
| `ZahlungsStatt` | 154, 155 |
| `Erbantrittsverfahren` | 156 bis 160a |
| `Erbrechtsfeststellung` | 161 bis 164 |

Dazu:

* `Verlassenschaftsverfahren` behält nur §§ 165, 177, 178 (Paket 7) und den Gesamtausgang, der jetzt aus §§ 153 und 154 der neuen Module rechnet.
* `Geltung`: Anfangstage je Absatz für §§ 143 bis 162, § 205 (`anwendbar205`), die Stichtage des § 207k und § 207s (`NOR40271291`). Der Vermerk „nicht modelliert § 207k Abs 3“ ist entfallen.
* Drei Fragen auf der Webseite (`Fragen/Testament`): Frist zum Erbantritt versäumt; Testament gefunden; Konto gesperrt und Begräbnis zu bezahlen. Die Frage, ob es immer eine Abhandlung gibt, war schon beantwortet; die Antwort ist angepasst.

Alle Sätze der Module sind in `stellen.py --streng` zugeordnet oder als nicht modelliert vermerkt.

## Lesarten

* **§ 153 Abs 1 Satz 1:** Ist eine Eintragung erforderlich, unterbleibt die Abhandlung nicht. Die Gegenlesart (Bedingung nur beim letzten Glied) ist verworfen; Begründung im Modulkopf (ErläutRV 688, OGH 2 Ob 83/19y).
* **§ 157 Abs 3:** Keine Präklusion. Bei Schutzberechtigten ist offen, ob sie zusätzlich nicht beigezogen werden; das Pflegschaftsgericht ist zu verständigen.
* **§ 157 Abs 2:** Das Jahr läuft nach dem Kalender ohne die erste Frist; wo das Einrechnen die Antwort ändert, `offen`.
* **§ 162 Satz 2:** Vertreten kann nur ein Rechtsanwalt, auch unter der Grenze; über der Grenze besteht Vertretungspflicht.
* **§ 162 Satz 3:** Bekanntgabe immer, Fristsetzung nur, soweit ein Vertreter fehlt (Lesart).
* **§ 153 Abs 1:** Fortsetzungsantrag nur eines dazu Berechtigten (OGH 2 Ob 21/26s); wer berechtigt ist, ist nicht modelliert.
* **§ 164:** Gleichtag von Erklärung und Feststellung oder Bindung bleibt offen.
* **§ 154 Abs 2 Z 3:** Abrundung (Annahme); es wird nie mehr verteilt als die Aktiven (bewiesen).

## Spannungen

* RS0153197 (2026) und RS0122476 (2007) zum Umgang mit unschlüssigen Erbantrittserklärungen. Nicht modelliert.
* § 151 und § 152 Abs 1 zählen die Urkunden nicht gleich auf.

## Übergangsrecht

| Bestimmung | gilt | Anknüpfung | Quelle |
|---|---|---|---|
| §§ 143 bis 185 insgesamt | Verfahren erstmals anhängig nach dem 31. Dezember 2004, wenn sie nicht früher hätten eingeleitet werden können | Anhängigkeit | § 205 |
| § 143 Abs 2, § 147 Abs 4, § 150, § 153, § 154 Abs 1, § 160a | Todesfälle ab 17. August 2015 | Todestag | § 207k Abs 3 |
| §§ 145, 145a, 155, 156, 158 | Verfahren anhängig ab 1. Jänner 2017 | Anhängigkeit | § 207k Abs 1 und 2 |
| §§ 151, 152 | ab 1. Jänner 2017 | Tag der Handlung | § 207k Abs 1 |
| § 145a Abs 3, § 154 (2. ErwSchG) | ab 1. Juli 2018 in Verfahren, die nach dem 30. Juni 2018 anhängig sind oder werden, auch früher begonnenen (§ 154 Abs 2 in `Geltung` erst ab 23. Mai 2019, gelesene Fassung) | Tag der Handlung oder Verteilung | § 207m Abs 1 |
| §§ 156, 157 Abs 3 | ab 1. August 2018 | Tag der Handlung | § 207o |
| § 146 Abs 4 | ab 1. September 2025 | Tag der Handlung | § 207s (`NOR40271291`) |
| § 162 | verfahrenseinleitender Antrag nach dem 30. Juni 2009 (5 000 statt 4 000 Euro) | Antragstag | BGBl. I Nr. 52/2009 Art 16 Abs 5 |

## Schnittstellen zu anderen Paketen

* **Paket 5** (§§ 116a bis 142): kein gemeinsames Modul geändert außer `Geltung` (nur angehängt und neue Zeilen in `fassungAb`).
* **Paket 7** (§§ 165 bis 185): `Verlassenschaftsverfahren` hält `InventarAnlass`, `inventarErforderlich`, `istBedingt`, `einzuantworten`. `ZahlungsStatt.verstaendigung155` verweist für die Aufforderung auf § 174, `Erbantrittsverfahren` für Widersprüche und Erblosigkeit auf § 184; beides ist nicht modelliert.
* **Beschlüsse** (§ 40): `Erbrechtsfeststellung.spaeteErklaerung` nimmt den Tag der Bindung als Eingabe; `ausstr_bindung_nach40` verbindet ihn mit `Beschluesse.gerichtGebunden`. `Beschluesse` verweist zu RS0132714 jetzt auf `anerkenntnisWiderrufbar`.
* **ZPO-Übergang:** die Grenze in § 162 ist mit `ZPO.Uebergang2009Bis2018.art16Abs5Satz1` durch einen Satz verbunden.

## Geänderte veröffentlichte Ergebnisse

| Modul/Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| `abhandlungUnterbleibt`, Aktiven bis 5 000 Euro, Eintragung nötig | unterbleibt | unterbleibt nicht | § 153 Abs 1 |
| Todesfälle bis 16. August 2015 | Grenze 5 000 Euro | 4 000 Euro, Eintragungen schließen aus | § 207k Abs 3 |
| `abhandlungUnterbleibtStreng` | Gegenlesart als eigene Funktion | entfallen | § 153 Abs 1 |
| `ausgang` | kleine Aktiven unterblieben ohne Angabe zu Eintragungen | Angabe verpflichtend; mit Eintragung wird abgehandelt; vor 2005 keine Antwort | §§ 153, 205 |
| `ermaechtigung` | unabhängig vom Unterbleiben | `ermaechtigung153` setzt das Unterbleiben voraus | § 153 Abs 2 |
| `ueberlassungAnZahlungsStatt` | ohne Datum | vor 17. August 2015 ohne Voraussetzung des österreichischen Rechts; vor 2005 keine Antwort | § 154 Abs 1 |
| `verteile` | Kosten als ein Betrag, alle Forderungen | sechs Ränge des § 47 Abs 2 IO, nur unbestrittene oder bescheinigte Forderungen, Verteilung vor 1. Juli 2018 keine Antwort | § 154 Abs 2 |
| `fristZulaessig` | ab 28 Tagen | auch angemessen | § 157 Abs 2 |
| `bedenkzeitZulaessig` | Tageszahl bis 365 | Daten, Kalenderjahr, Grenzfälle offen | § 157 Abs 2 |
| `folgeSaeumnis` | nur nach versäumter Frist | hängt an wirksamer Aufforderung; bei Schutzberechtigten Nichtzuziehung offen | § 157 Abs 3 |
| `kuratorNoetig` | keine Erklärung | zusätzlich Fristen abgelaufen, noch nicht bestellt | § 157 Abs 4 |
| `ohneRuecksichtMoeglich` | nach mehr als sechs Monaten | Frist nach § 23, ohne Hinweis offen | § 158 |
| `spaeteErklaerung` | drei Stände | Tage der Erklärung, Feststellung und Bindung, Gleichtag offen | § 164 |
| `einleitung` | ohne Gerichtsbarkeit; Auslandslage für jeden Todestag | Gerichtsbarkeit als Eingabe; Auslandsfall vor 17. August 2015 keine Antwort, Todesfälle vor 2005 gar keine | § 143 |
| Frage `frage_kleiner_nachlass` | unterbleibt ohne Weiteres | nur wenn nichts einzutragen ist | § 153 Abs 1 |

Geänderte Signaturen: Die Funktionen zu §§ 143 bis 164 sind aus `Verlassenschaftsverfahren` in die neuen Module gewandert. `Lage` verlangt `todestag` und `eintragungNoetig`; `ausgang` liefert `Option Ausgang`. Angepasst: `Faelle/HermannsTestament`, `Fragen/Testament`, `Fragen/Notargebuehren`, `GKTG/Amtshandlungen`. Nach dem zweiten Review: `verteile` und `beendigungRegistrieren` nehmen den Tag der Verteilung bzw. Handlung (Typ unverändert); `nachtraeglicheVertretungspflichtMitteilen` liefert `Mitteilung162`; `urschriftVerwahren` hat keine Eingabe mehr, `Verwahrort` ist entfallen.

## Rechtsprechung

Rechtssätze (Justiz) zu §§ 143 bis 164 abgefragt, alle Treffer geholt; zu § 145 sind die 142 Treffer nur nach Überschriften gesichtet (überwiegend früheres Recht). Zu § 153 zusätzlich Volltexte (22 Entscheidungen, nach Eintragungen und Einantwortung durchsucht). VfGH-Normabfragen zu §§ 143, 145, 153, 154, 157, 158, 159, 162, 163, 164: keine Treffer. VwGH nicht abgefragt. Die Einordnung steht je Modul im Kopf.

## Nicht modelliert

Je Modul im Kopf. Wesentlich: Zuständigkeit nach der EuErbVO (Eingabe), alte Fassungen vor den genannten Stichtagen (kein Ergebnis), Rangordnung innerhalb der IO-Gruppen, Aufforderung der Gläubiger (§ 174), Überlassung als erblos (§§ 184 f), Erbschaftsklage (dort).

## Mutationstest

`tools/mutiere.py`, `-j 1`, nach den Korrekturen (`Vertretung` nur `nurRechtsanwalt` und `vertreterBefugt6`):

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `Todesfallverfahren` | 86 | 85 | 1 |
| `Nachlasssicherung` | 62 | 60 | 2 |
| `AbhandlungUnterbleiben` | 38 | 34 | 4 |
| `ZahlungsStatt` | 62 | 59 | 3 |
| `Erbantrittsverfahren` | 75 | 73 | 2 |
| `Erbrechtsfeststellung` | 56 | 56 | 0 |
| `Verlassenschaftsverfahren` | 21 | 20 | 1 |
| `Vertretung` (zwei Definitionen) | 7 | 7 | 0 |

Alle 13 Überlebenden sind gleichwertig:

* 5 mal vertauschte Argumente von `Wertung.oder` oder `Wertung.und` (`zuErheben`, `sicherung147`, `sicherungBeiAuslaendischerZustaendigkeit`, `ermaechtigung153`, `bedenkzeitZulaessig`).
* 7 mal ein anderer Paragraf oder Absatz in `Geltung.stand`/`nurGeltend` mit demselben Stichtag (`unterbleiben153`, `ermaechtigung153`, `ueberlassung154`, `verstaendigung155`, `vertreterDurchPflegschaftsgericht`).
* 1 mal `eintragungNoetig` und `fortsetzungsantrag` vertauscht in `ausgang`: `unterbleiben153` behandelt beide gleich.

In `Geltung` (hier nicht neu mutiert) überlebte beim ersten Lauf kein Mutant auf den Zeilen dieses Pakets; die 62 Überlebenden dort liegen in Zeilen früherer Pakete und sind nicht behandelt.

## Nicht geprüft

* Kein Gate, kein Vollbau, keine Linkprüfung der API (`verify/ApiIndex.lean`).

## Prüfungen

Grün: `check_sources.sh --ohne-tests`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py` (0 harte Verstöße), `stellen.py --streng` (sieben Module, `Geltung`, `Beschluesse`: 113/113 Absätze, 192/192 Sätze), `hinweise.py --nur-fehler` (0 Fehler), keine doppelten Satznamen, `module_erzeugen.py --pruefen`, die geänderten Module samt Aufrufern mit `--wfail`.

Nicht grün: `zitate_gate.py` meldet zwei Zitate in `FinStrG/Tatbestand.lean`; die Datei ist in diesem Zweig nicht geändert. Aus diesem Paket kein Fehlzitat.

## Gate

Gate am 23. 12. 2026 auf Stand 4fd60a39: alle Prüfungen grün, auch die Negativkontrollen (sie liefen, weil zwei Tests nachgezogen wurden).
