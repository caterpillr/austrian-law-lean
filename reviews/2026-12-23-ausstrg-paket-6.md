# AußStrG Paket 6: §§ 143 bis 164 (Verlassenschaftsverfahren, erster Teil)

Stand: 23. Dezember 2026, Branch `ausstr-6`. Ohne Gate, ohne Vollbau, nicht gepusht.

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

`stellen.py --streng` auf den acht Modulen und `Beschluesse`: 113/113 Absätze, 192/192 Sätze zugeordnet.

## Lesarten

* **§ 153 Abs 1 Satz 1, Klammerung:** offen. Ob die Bedingung zu den Eintragungen nur zum letzten Glied gehört oder alle erfasst, ist in keiner der durchsuchten Entscheidungen entschieden (2 Ob 83/19y, 4 Ob 73/08a und 8 Ob 15/14k geben sie beim Wert wieder, 2 Ob 21/26s ohne sie). Das frühere Modell folgte dem Wortlaut in eine Richtung.
* **§ 146 Abs 2:** Ob Fremdgelder und Kassenschlüssel auch ohne Bezug zum öffentlichen Dienst erfasst sind, bleibt offen.
* **§ 157 Abs 3:** Keine Präklusion; die Person wird nur nicht beigezogen, solange sie nicht nachholt. Bei Schutzberechtigten zusätzlich Verständigung des Pflegschaftsgerichtes.
* **§ 157 Abs 2:** 366 Tage Bedenkzeit sind offen (Schaltjahr).
* **§ 162 Satz 2:** Vertreten kann nur ein Rechtsanwalt, auch unter der Grenze; über der Grenze besteht Vertretungspflicht.
* **§ 164:** Gleichtag von Erklärung und Feststellung oder Bindung bleibt offen.
* **§ 154 Abs 2 Z 3:** Abrundung (Annahme); es wird nie mehr verteilt als die Aktiven (bewiesen).

## Spannungen

* RS0125147 (Nachholung, solange keine Endentscheidung über das Erbrecht erfolgt ist) und § 164 (bis zur Bindung an den Einantwortungsbeschluss). Das Modell folgt § 164.
* RS0153197 (2026) und RS0122476 (2007) zum Umgang mit unschlüssigen Erbantrittserklärungen. Nicht modelliert.
* § 151 und § 152 Abs 1 zählen die Urkunden nicht gleich auf.

## Übergangsrecht

| Bestimmung | gilt | Anknüpfung | Quelle |
|---|---|---|---|
| §§ 143 bis 185 insgesamt | Verfahren erstmals anhängig nach dem 31. Dezember 2004, wenn sie nicht früher hätten eingeleitet werden können | Anhängigkeit | § 205 |
| § 143 Abs 2, § 147 Abs 4, § 150, § 153, § 154 Abs 1, § 160a | Todesfälle ab 17. August 2015 | Todestag | § 207k Abs 3 |
| §§ 145, 145a, 155, 156, 158 | Verfahren anhängig ab 1. Jänner 2017 | Anhängigkeit | § 207k Abs 1 und 2 |
| §§ 151, 152 | ab 1. Jänner 2017 | Tag der Handlung | § 207k Abs 1 |
| § 145a Abs 3, § 154 (2. ErwSchG) | ab 1. Juli 2018, Verfahren anhängig nach dem 30. Juni 2018 (§ 154 Abs 2 in `Geltung` erst ab 23. Mai 2019, gelesene Fassung) | Anhängigkeit | § 207m Abs 1 |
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
| `abhandlungUnterbleibt`, Aktiven bis 5 000 Euro, Eintragung nötig | unterbleibt | offen | § 153 Abs 1 |
| `abhandlungUnterbleibt`, von Gesetzes wegen, Eintragung nötig, Aktiven darüber | unterbleibt nicht | offen | § 153 Abs 1 |
| Todesfälle bis 16. August 2015 | Grenze 5 000 Euro (Kopf: alter Text bis 31. Dezember 2016, falsch) | 4 000 Euro, Eintragungen schließen aus | § 207k Abs 3 |
| `abhandlungUnterbleibtStreng` | Gegenlesart als eigene Funktion | entfallen (offen statt zwei Antworten) | § 153 Abs 1 |
| `Verlassenschaftsverfahren.ausgang` mit kleinen Aktiven ohne Angabe zu Eintragungen | unterbleibt | Angabe verpflichtend; mit Eintragung offen | § 153 Abs 1 |
| `ausgang`, Todesfall vor 2005 | Antwort | keine Antwort | § 205 |
| `ermaechtigung` | ja/nein, unabhängig vom Unterbleiben | `ermaechtigung153` setzt das Unterbleiben voraus; österreichisches Recht erst ab 17. August 2015 verlangt | § 153 Abs 2 |
| `ueberlassungAnZahlungsStatt` | ohne Datum | vor 17. August 2015 ohne Voraussetzung des österreichischen Rechts; vor 2005 keine Antwort | § 154 Abs 1 |
| `verteile` | Kosten als ein Betrag, alle Forderungen | sechs Ränge des § 47 Abs 2 IO, nur unbestrittene oder bescheinigte Forderungen | § 154 Abs 2 |
| `bedenkzeitZulaessig`, 366 Tage | unzulässig | offen | § 157 Abs 2 |
| `folgeSaeumnis`, schutzberechtigte Person | nur Pflegschaftsgericht verständigen | zusätzlich nicht beigezogen | § 157 Abs 3 |
| `ohneRuecksichtMoeglich` | nach mehr als sechs Monaten | Frist nach § 23 (`fristEnde158`), Folge nur mit Hinweis in der Bekanntmachung | § 158 |
| `spaeteErklaerung` | drei Stände | Tage der Erklärung, Feststellung und Bindung, Gleichtag offen | § 164 |
| `einleitung`, Auslandslage, Todesfall vor 17. August 2015 | Antwort nach neuem Recht | keine Antwort | § 143 Abs 2 |
| Frage `frage_kleiner_nachlass` | unterbleibt ohne Weiteres | unterbleibt, wenn nichts einzutragen ist; sonst offen | § 153 Abs 1 |

Geänderte Signaturen: Die Funktionen zu §§ 143 bis 164 sind aus `Verlassenschaftsverfahren` in die neuen Module gewandert. `Lage` verlangt `todestag` und `eintragungNoetig`; `ausgang` liefert `Option Ausgang` mit dem Fall `offen`. Angepasst: `Faelle/HermannsTestament`, `Fragen/Testament`, `Fragen/Notargebuehren`, `GKTG/Amtshandlungen`.

## Rechtsprechung

Rechtssätze (Justiz) zu §§ 143 bis 164 abgefragt, alle Treffer geholt; zu § 145 sind die 142 Treffer nur nach Überschriften gesichtet (überwiegend früheres Recht). Zu § 153 zusätzlich Volltexte (22 Entscheidungen, nach Eintragungen und Einantwortung durchsucht). VfGH-Normabfragen zu §§ 143, 145, 153, 154, 157, 158, 159, 162, 163, 164: keine Treffer. VwGH nicht abgefragt. Die Einordnung steht je Modul im Kopf.

## Nicht modelliert

Je Modul im Kopf. Wesentlich: Zuständigkeit nach der EuErbVO (Eingabe), alte Fassungen vor den genannten Stichtagen (kein Ergebnis), Rangordnung innerhalb der IO-Gruppen, Aufforderung der Gläubiger (§ 174), Überlassung als erblos (§§ 184 f), Erbschaftsklage (dort).

## Mutationstest

`tools/mutiere.py`, `-j 1`, über die sieben Module des Pakets und `Geltung`.

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `Todesfallverfahren` | 72 | 71 | 1 |
| `Nachlasssicherung` | 61 | 59 | 2 |
| `AbhandlungUnterbleiben` | 40 | 36 | 4 |
| `ZahlungsStatt` | 58 | 55 | 3 |
| `Erbantrittsverfahren` | 67 | 65 | 2 |
| `Erbrechtsfeststellung` | 52 | 52 | 0 |
| `Verlassenschaftsverfahren` | 22 | 22 | 0 |
| `Geltung` | 452 | 390 | 62 |

Die 12 Überlebenden der sieben Module sind gleichwertig:

* 5 mal vertauschte Argumente von `Wertung.oder` oder `Wertung.and` (`zuErheben`, `sicherung147` zweimal, `ermaechtigung153`, `bedenkzeitZulaessig`).
* 7 mal ein anderer Paragraf oder Absatz in `Geltung.stand`/`nurGeltend` mit demselben Stichtag (§§ 153/154 und 155/156: 17. August 2015 und 1. Jänner 2017; § 156 Abs 3 und § 157 Abs 3: 1. August 2018).

In `Geltung` überlebt kein Mutant auf den Zeilen dieses Pakets (die neuen Anfangstage sind je an beiden Randtagen belegt). Die 62 Überlebenden liegen in Zeilen aus früheren Paketen (`fassungAb` zu §§ 101 bis 115 und die Stichtage zu §§ 104a bis 107b) und sind nicht behandelt.

Der erste Lauf fand fehlende Tests (Inventaranlässe, `istBedingt`, Listen, Gleichtag in `spaeteErklaerung`, `Verteilung.gesamt`, Fortsetzungsantrag im alten Recht, Randtage); diese sind ergänzt.

## Nicht geprüft

* Kein Gate, kein Vollbau, keine Linkprüfung der API (`verify/ApiIndex.lean`).
* `verify/kernlogik.py` meldet, dass der Bestand der Bool-Voreinstellungen gesenkt werden kann (`Verlassenschaftsverfahren` 16 auf 15); die Bestandsdatei ist nicht geändert.

## Prüfungen

Grün: `check_sources.sh --ohne-tests`, `zitate_gate.py` (kein Fehlzitat aus diesem Paket), `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py` (0 harte Verstöße), `stellen.py --streng`, `hinweise.py` (0 Fehler), keine doppelten Satznamen, `module_erzeugen.py --pruefen`, die geänderten Module samt direkten Aufrufern mit `--wfail`.
