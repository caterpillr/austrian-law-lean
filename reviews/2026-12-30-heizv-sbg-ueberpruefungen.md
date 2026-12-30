# Review 30. 12. 2026: Salzburger Heizungsanlagen-Verordnung 2010, Überprüfungen, Mängel, Meldungen, Brennstoffe (`SbgHeizV/*.lean`, `Fragen/HeizungSalzburg.lean`)

Die Grundregeln (Intervalle, Schwellen, Stufen des § 29 Abs 3, Brennstoffgrenzen) stimmen. Es gibt drei Funde der Klasse 1.

## Blindantworten (vor dem Lesen des Modells, nur Normtext)

| Frage | Eigene Antwort | Vergleich |
|---|---|---|
| Erdgaskessel 20 kW | Alle drei Jahre; raumluftabhängig ohne mechanische Abgasanlage jährlich (§ 25 Abs 1 Z 1, Z 3). Ausnahmen des § 24 Abs 1 gehen vor. | gleich |
| Kaminofen | Nein (§ 24 Abs 1 Z 3); die außerordentliche Überprüfung (§ 27, § 15 Abs 4) bleibt. | gleich |
| 40 kW, nur durch Tausch | Grundfrist 8 Wochen; ohne unzumutbare Belästigung höchstens 1 Jahr, bei kleinen Überschreitungen (100 % / 20 %) höchstens 3 Jahre; „20 %“ anteilig oder in Punkten ist offen; BHKW anders (§ 29 Abs 3, 4a). | gleich, Antworttext siehe Nr. 12 |
| Tausch am 6. 9. 2027 | Schriftlich an die Überwachungsstelle bis 4. 10. 2027 (§ 12 Abs 2). | gleich |
| Heizöl leicht, 100 kW | Nein, nur über 400 kW Nennwärmeleistung (§ 21 Abs 1). | gleich |
| Wohnhaus 1 200 m² | Ja (§ 14 Abs 1 Satz 3). | gleich |

Grenztage: 6. 9. 2027 + 4 Wochen = 4. 10. 2027; 5. 6. 2027 + 4 Wochen = 3. 7. 2027 (Samstag); 3. 5. 2027 + 2 Wochen = 17. 5. 2027 (Pfingstmontag), + 4 Wochen = 31. 5. 2027; 1. 10. 2026 + 8 Wochen = 26. 11. 2026; 1. 6. 2026 + 2 Monate = 1. 8. 2026 (Samstag); Fenster zum Stichtag 15. 3. 2027: 1. 12. 2026 bis 30. 6. 2027. Alle stimmen mit dem Modell überein.

## Funde

| Nr | Datei:Deklaration | Klasse | Befund | Änderung |
|---|---|---|---|---|
| 1 | `SbgHeizV/Errichtung.lean`: `zusammengerechnet` | 1 | § 39 Abs 2 Satz 2 nimmt Anlagen, die bis 20. 12. 2018 in Betrieb gingen, von § 20b aus. Die Funktion nimmt nur das Datum der jüngeren Anlage: eine Altanlage (2010) mit einer neuen (2022) und gemeinsamer Abgasanlage gibt `.ja`. Ob die Altanlage mitzurechnen ist, sagt der Text nicht; nach seinem Wortlaut ist § 20b auf sie nicht anzuwenden. | Beide Daten als Eingabe; beide alt: `.nein`; gemischt: `.offen`; Satz dazu. |
| 2 | `SbgHeizV/Ueberpruefungen.lean`: `pruefer` | 1 | Beginnt der Zeitraum an einem freien Tag (Stichtag im April: 1. 1.), ergibt die Mitteilung am nächsten Werktag fest `.ueberwachungsstelle`. Der Docstring entscheidet „rückt nicht“ ohne Beleg, gegen die eigene Regel im Kopf („Fristen“) und gegen AGENTS 3.2 (offene Lesarten). Die Mitteilung ist eine Handlung vor Ablauf (vgl. Art 5 EuFrÜb, `Grundlagen/Fristende.lean`). | Bis zum nächsten Werktag `.offen` (über `fristgerecht`), Grenzbeispiel 1. 1./2. 1. |
| 3 | `Ueberpruefungen.lean`: `achtWochenRechtzeitig` | 1 | Ohne Anlage und Mangel: ab 100 kW gibt es keine acht Wochen (§ 29 Abs 4a), unter 100 kW kann die Frist bis ein oder drei Jahre reichen. Eine Sanierung am 57. Tag gibt trotzdem `.nein`, im Widerspruch zu `sanierungsfrist`. | `Mangel` als Eingabe (nur bei `.achtWochen` rechnen, sonst `.offen`) oder in `grundfristEingehalten` umbenennen und im Docstring sagen, dass `.nein` nicht „verspätet“ heißt. |
| 4 | `Ueberpruefungen.lean`: Kopf „Geltungsbeginn“; `Errichtung.lean`: Kopf | 2 | „Jede Funktion nimmt den `stichtag` und antwortet vor dem Beginn mit `offen`“ ist falsch: `einfachIntervall`, `umfassendIntervall`, `wiederkehrend`, `imZeitraum`, `verlegungSteht`, `altanlageFaellig`, `stilllegungAufzutragen`, `kostenersatzMoeglich` u. a. haben kein Datum. Ebenso ohne Datum `zusatzmeldung`, `aufbewahrungJahre`, `behoerdeZuInformieren` (§§ 12, 23 erst seit 1. 4. 2022). | Satz auf die Funktionen mit Datum einschränken und die übrigen als „nur heutige Fassung“ nennen. |
| 5 | `Ueberpruefungen.lean`: `erstmalig`, `erstmaligRechtzeitig`, Kopf | 2 | Die Voraussetzung „nicht nach § 24 Abs 1 ausgenommen“ steht nur für die drei Intervallfunktionen. Ein ortsfest gesetzter Kachelofen (kein Ökodesign) ergibt in `erstmalig` `.umfassend`, obwohl § 24 Abs 1 Z 3 ihn ausnimmt. | Beide Funktionen in den Vorbehalt aufnehmen (Kopf und Docstring). |
| 6 | `Ueberpruefungen.lean`: `stilllegungAufzutragen`, `stilllegung_nur_unbehoben` | 2/3 | § 30 Abs 3 Satz 2 hat einen zweiten Fall (Kleinfeuerungen, Grenzwerte des 2. Abschnitts). `false` und „Nur der unbehobene Mangel … führt zur Stilllegung“ sagen mehr; `@key …/satz2` beansprucht den ganzen Satz. | Docstrings auf „erster Fall“ einschränken (`false` = nicht aus diesem Fall); zweiten Fall als `@nicht-modelliert` oder Eingabe. |
| 7 | `Errichtung.lean`: Befund „Pelletkessel und Brennstoffschwefel“; Befund „Alte Blockheizkraftwerke“ | 2 | Der erste Titel passt nicht zum Inhalt (Heizöl, keine Pellets, kein Schwefel). Im zweiten ist „dann kann auch die Sanierungspflicht des § 29 Abs 3 an diesen Werten nicht anknüpfen“ durch keinen Satz gedeckt (Abs 3 nennt ohnehin nur die Feuerungsanlage). | Titel „Heizöl erst ab großen Leistungen“; Nachsatz streichen. |
| 8 | `Ueberpruefungen.lean`: `sanierungsfrist` | 3 | § 29 Abs 4a spricht vom Wiedereinhalten der „Emissionsgrenzwerte“. Ob bei reiner Überschreitung des Abgasverlusts ab 100 kW auch „so rasch“ statt der acht Wochen gilt, ist eine Wortlautfrage; das Modell entscheidet sie still. | Unter „Wortlautfragen“ nennen oder dort `.offen` (Eingabe „nur Abgasverlust“). |
| 9 | `Ueberpruefungen.lean`: `pruefer`, `kostenersatzMoeglich` | 3 | § 24 Abs 5 Satz 1: prüft ohne Mitteilung eine andere Person, entfällt die Pflicht der Überwachungsstelle. `pruefer none …` bleibt `.ueberwachungsstelle`; der Wegfall ist nur im Docstring, `@key …/abs5` deckt ihn. | Eingabe „andere Person hat geprüft“ mit Ausgang „Pflicht entfallen“. |
| 10 | `Ueberpruefungen.lean`: `altanlageFaellig` | 3 | § 38 Abs 3 Z 1 Satz 2 (bisher nicht prüfpflichtige Anlagen: bis 1. 1. 2011) fehlt, `@key …/abs3/z1` deckt ihn. | `@key …/z1/satz1`, Satz 2 modellieren oder begründen. |
| 11 | `Errichtung.lean` / `Ueberpruefungen.lean`: Köpfe | 3 | § 1 Abs 2 (nur Anlagen zur Raumheizung oder Warmwasserbereitung) ist weder Eingabe noch Annahme. § 12 Abs 4 Satz 2 (Datenblatt für die Dauer des Bestandes aufbewahren) fehlt trotz `@key …/abs4`. § 21: „Zulässig nur in Feuerungsanlagen“ wirkt bei `zulaessig` nicht für BHKW; die Holzanforderung an Pellets und Hackgut fehlt und steht nicht klar unter „Nicht modelliert“. `messoeffnungEinfachPasst` (`false`) sagt nichts über die zulässige Abweichung nach § 15 Abs 5 und prüft Zugänglichkeit und Verschluss nicht. | Annahmen und Lücken im Kopf bzw. Docstring nennen. |
| 12 | `Fragen`: `frage_gaskessel_20kw`, `frage_sanierung_40kw` | 4 | Beginnen nicht mit Ja/Nein/„Das ist offen“ („Das ist alle drei Jahre nötig“, „Das ist höchstens drei Jahre“). Die zweite stellt den günstigsten Fall als Antwort voran und verschweigt BHKW und die offene Lesart der 20 %. | Als Ja/Nein-Frage stellen oder „Das ist offen“ mit den Stufen (acht Wochen, ein Jahr, drei Jahre). |
| 13 | `Fragen`: `frage_heizoel_leicht`; Docstring `aufbewahrungJahre`; Kopf „Fristen“ | 4 | „über 400 kW“ ohne „Nennwärmeleistung“. Die Klammer bei `aufbewahrungJahre` liest sich, als gälten die Genehmigungsbescheide auch unter 1 MW. Der Kopf nennt Art 5 EuFrÜb nicht, den `Grundlagen/Fristende.lean` für Fristen des Verwaltungsrechts führt (`offen` bleibt vertretbar, Begründung ergänzen). | Ergänzen. |

## Prüfblatt und Rechtsprechung

* Neu gelesen: § 22 (Lagerung) und §§ 31, 33 („no effect“ trägt; die Fristen des § 33 treffen Prüfer, nicht die modellierten Ergebnisse); § 1 („no effect: Geltungsbereich“ trägt nicht ganz, siehe Nr. 11).
* Wiederholt: `ris.py judikatur "Heizungsanlagen-Verordnung" --gericht Lvwg` und `--suchworte "Heizungsanlagen-Verordnung 2010 Salzburg" --gericht Vwgh` (über `ris_gate.py`): je 0 Treffer, wie angegeben. Die Suche ging nur in Rechtssätze.
* Kein Lean-Build ausgeführt; die Funde sind aus dem Code gelesen. Ältere Fassungen nicht geprüft.

## Erledigung

| Fund | Behoben |
| --- | --- |
| 1 | `zusammengerechnet` nimmt beide Inbetriebnahmetage; beide alt nein, gemischt offen |
| 2 | `pruefer`: Mitteilung bis zum nächsten Werktag nach einem freien Beginn offen |
| 3 | `achtWochenRechtzeitig` durch `sanierungRechtzeitig` mit dem Mangel ersetzt |
| 4 | Abschnitte „Geltungsbeginn“ beider Module eingeschränkt |
| 5 | Vorbehalt § 24 Abs 1 bei `erstmalig`, `erstmaligRechtzeitig` |
| 6 | `stilllegungAufzutragen` auf den ersten Fall benannt, Satz `stilllegung_erster_fall` |
| 7 | Befundtitel geändert, unbelegten Nachsatz gestrichen |
| 8 | Reiner Abgasverlust ab 100 kW: offen; Wortlautfrage genannt |
| 9 | Ausgang `pflichtEntfallen` (§ 24 Abs 5) |
| 10 | `@key` nur Satz 1; Satz 2 als nicht modelliert begründet |
| 11 | § 1 Abs 2, § 12 Abs 4 Satz 2, § 21 Holz und Blockheizkraftwerke, § 15 Abs 5 genannt |
| 12 | Beide Antworten beginnen mit „Das ist offen“ und nennen die Grundregel |
| 13 | Nennwärmeleistung ergänzt, Docstring `aufbewahrungJahre` und Abschnitt „Fristen“ geändert |
