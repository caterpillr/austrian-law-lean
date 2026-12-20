Review EO Paket 9 (Kopf c9ee4363): 0 Befunde Klasse 1, 0 Klasse 2, 3 Klasse 3, 2 Klasse 4. Der Nachzug in Paket 7/8 und die stand/-Änderungen sind in Ordnung. Das frühe Gate läuft noch.

Bitte die Befunde 1–3 beheben. Zu Befund 5 eine Begründung im Kopf oder eine Lesart-Eingabe. Bei der Lücke in stand/ (§ 207, Dokumentnummer des geltenden § 208) bitte nachsehen. Den Fehler in `ris.html_url` (Umlaute in Dokumentnummern) behebe ich selbst als Review-Commit.

<details><summary>Review-Bericht</summary>

# Review EO Paket 9 (PR #1219, Kopf c9ee4363)

## Befunde
1. **Klasse 3 (Satz/Kopf stimmt nicht mit Code)**, § 133 Abs 1 (`@key p133/abs1`), `AustrianLawLean/EO/Versteigerung133.lean:315` (`bewilligung133`): Der Docstring sagt „der Anteil nach § 238“, die Definition hat aber keinen Parameter für den Gegenstand und gibt für den Anteil wie für die Liegenschaft `besteht`; alle anderen Definitionen des Moduls rechnen den Anteil über `liegenschaft238`. Richtig wäre entweder `g` aufnehmen und `liegenschaft238 g …` rechnen oder den Kopf ändern („Anteil: über die Wertung `objektDesVerpflichteten`, § 133 Abs 1 nennt ihn nicht, ohne Anwendung von § 238“). Wirkung klein, weil der Anteil über § 97 Abs 1 genauso modelliert ist.
2. **Klasse 3**, § 153 (`@key p153/t1/satz1`), `AustrianLawLean/EO/Aufschiebung153.lean:202` (`aufschiebung153`): `forderung = 0` liefert `none` auch im Fall `.objekt`, wo der Betrag gar nicht gelesen wird (nur beim Fall wiederkehrende Geldforderungen wird er gebraucht). Richtig: die Prüfung nur im Zweig `.wiederkehrend` (oder dort über `aufschiebung99b`) vornehmen.
3. **Klasse 4 (Hinweis, kein Fehler)**, `Versteigerung133.lean:282` (`liegenschaft238`): Die Wertung „anderes bestimmt“ ist hier fest `offen`, die Hausregel will Wertungen als Eingabe. Die Begründung im Kopf (über 20 Stellen, keine Textgrundlage je Stelle, Gleichheit mit `liegenschaft131 .offen` bewiesen in `liegenschaft238_gegen_zwangsverwaltung`) ist vertretbar und ehrlich (`offen` statt `besteht`/`nein`). Folge: Für Anteil und Baurecht ist die Versteigerung nie beantwortbar, obwohl § 238 die Anwendung ausdrücklich anordnet. Eine spätere Eingabe ließe sich ohne Umbau der Sätze nachrüsten, wenn `liegenschaft238` einen Wertungsparameter bekäme; jetzt nicht nötig.
4. **Klasse 3 (schwach, ohne Rechtsfehler)**, § 136 Abs 2 Satz 1, `Versteigerung133.lean:427` (`vorschussfrist136`): `besteht` bei ≥ 28 Tagen vermischt „Auftrag ist zu erteilen“ mit „Länge zulässig“; der Auftrag selbst ist Pflicht unabhängig von der Länge. Der Docstring sagt das, der Ergebnisname trägt es nicht. Besser: ≥ 28 `nichtGeregelt` (Länge zulässig, kein Befund des Gesetzes) oder zwei Definitionen. Nur Hinweis.
5. **Hinweis zur Rechtsprechung (kein Befund)**, § 155, `Aufschiebung153.lean:237` (`deckung155`): Die Sicht „Rechtsprechung“ stützt sich auf RS0002913 (1937, zum früheren § 201). Der Paketbericht weist die frühere Gliederung aus; ob die Linie nach BGBl. I Nr. 86/2021 noch gilt, ist im Kopf nicht eigens begründet, nur als zwei Sichten ausgewiesen. Kein Beleg für Überholung gefunden.

Keine Befunde der Klassen 1 und 2.

## Werkzeuge
* `stellen.py --streng` (vier Module): 62/62 Absätze, 99/99 Sätze, 0 Fehler, 0 Warnungen. `@nicht-modelliert`-Begründungen (§ 139 Satz 1 Überschrift, § 150 Satz 2 Aufhebungsvermerk, § 140 Abs 3 Satz 2 Verweise auf nicht abgebildete §§ 253, 254, 257, § 141 Abs 1 Satz 1 LBG nicht abgebildet, § 141 Abs 3a Satz 2 offener Verweis): tragen, keine Rechenregel nur zitiert.
* `hinweise.py`: 0 Fehler, 0 Hinweise; 241 Rechtssatz-Zitate in den vier Modulen geprüft, 1 nicht prüfbar (RKR0000210, ECLI weicht im RIS ab, im Kopf von `Einstellung148` begründet): in Ordnung.
* `mutiere.py`: nicht selbst gelaufen (MUTBERICHT keiner; Berichte des Agenten in den Modulköpfen und `reviews/2026-12-20-eo-paket-9.md` gelesen). Kennzahlen: Versteigerung133 125/92 gültig/83 getötet/9 überlebt; Schaetzung140 114/96/91/5; Einstellung148 148/108/93/15 (+ Nachlauf `fortsetzung150` 14/10/7/3); Aufschiebung153 119/90/85/5; Nachläufe der Nachzugs-Definitionen 0 Überlebende. Alle Überlebenden im Kopf je als gleichwertig begründet (symmetrische Argumente `gleicherRang`, `beide5b`, `Wertung.und/oder`, nur von einer Sicht gelesene Eingaben), echte Lücken (`urkunde135`, `zweiJahre142`, `ausschluss136`) behoben. Von mir stichprobenartig gelesen, nicht erneut ausgeführt. Unbehandelte Zeilen: keine gefunden. Für `kosten158`, `vernehmung158`, `rekurs152` Handmutanten genannt.

## Satz für Satz
Gelesen (Text mit `saetze.py --offline`, Code der Definitionen):
* § 133: in Ordnung bis auf Befund 1 (Abs 1); Abs 2 in Ordnung.
* § 134, § 135, § 135a: in Ordnung (Verweise über `Wirkung102`, `Zwangsverwaltung97.urkunde97`/`eigentum98`; die offenen Fälle RS0002750, RS0120626 sind `offen`, nicht `nein`).
* § 136: Abs 1 in Ordnung, Abs 2 Satz 1 Befund 4, Satz 2 (Monatsfrist, „bei sonstigem Ausschluss“ als notwendige Bedingung) in Ordnung.
* § 137: in Ordnung (Abs 3 über § 101).
* § 138: in Ordnung (Abs 1 Satz 1 bis 4, Abs 2; Richtung `geht_vor` strikt, gleicher Rang `offen`).
* § 139: in Ordnung (Abs 1 bis 3 je Sicht, Abs 4).
* § 140: in Ordnung (drei Wochen als `+ 21` ab Bewilligung ohne Verschiebung, Sollvorschrift, richtig ohne Rechtsfolge).
* § 141: in Ordnung (Abs 1 Satz 1 und Abs 3a Satz 2 nicht modelliert, begründet; Abs 2, 3a Satz 1, 4, 5).
* § 142: in Ordnung (zwei Jahre, Grenzen bei Stichtag geprüft, Satz 2 „unter der gleichen Voraussetzung“).
* § 143: in Ordnung (Abs 2 „nur“ als notwendige Bedingung: `ausgeschlossen`).
* § 144, § 145: in Ordnung (14 Tage ab Zustellung, `offen` am offenen Fristende).
* § 146: in Ordnung (Z 4 und Z 5 Zustimmung als notwendige Bedingung, Abs 2 Fristen je Ziffer richtig zugeordnet, Taxativität als Sicht).
* § 147: in Ordnung.
* § 148: in Ordnung (Z 1 bis Z 3, Halbjahressperre, Wortlaut/Rechtsprechung Tag des Antrags/Beschlusses, kein Umkehrschluss).
* § 149: in Ordnung; der Verweisfehler „§ 208“ als Lesart eingabe, ehrlich als Kandidat gemeldet.
* § 150: in Ordnung (Lesarten der Klammer als Eingabe, `offen` bei Divergenz).
* § 151, § 152: in Ordnung (14 Tage; Abs 2 „nur“ = notwendig; Abs 3 `ausgeschlossen`; Postaufgabe nur beim Wortlaut `offen`).
* § 153: Befund 2; sonst in Ordnung (Satz 2 „nur auf Antrag“ als `ausgeschlossen`).
* § 154: in Ordnung.
* § 155: in Ordnung (Befugnis vs. Pflicht je Sicht; Befund 5 nur Hinweis).
* § 156: in Ordnung (14 Tage „bei sonstigem Ausschluss“ als notwendige Bedingung).
* § 157: in Ordnung („bis zum Beginn“ beide Lesarten).
* § 158: in Ordnung (Abs 1 Voraussetzungen, Gefahr als Kleene-`oder`, Abs 2 Jahr plus Alternative, Abs 3).

**Nachzug Paket 7/8** (`Zwangsverwaltung97.liegenschaft131`, `anmerkung98`, `wirkung98`, `unwirksam98a`, `Wirkung102.vorrang104`/`gegenErwerber102`, `Bestellung99.folge130`/`folge99c`, `Einstellung128.einstellungsfolge130`/`folgeAm130`, Nutzer `Pfandrecht88`, `Weiterer94`, `Verteilung122`): in Ordnung.
* Der Wortlaut des § 131 („auch auf einzelne Liegenschaftsanteile, Superädifikate und Baurechte“ anzuwenden, soweit das Gesetz nichts anderes bestimmt) trägt die Unterscheidung nach dem Gegenstand: Liegenschaft selbst, sonst Wertung als Eingabe (`nein` = Ausgang der Liegenschaft, `ja` = nicht geregelt, `offen` = `offen`, außer ohnehin „nicht geregelt“). Das Superädifikat bleibt dort bei § 102/§ 104 Abs 2, wo diese es eigens regeln (`anmerkung98`, `wirkung98`), und rechnet bei § 98a über § 131, weil § 102 die Unwirksamkeit nicht regelt: stimmig begründet.
* `liegenschaft131` hat bei der Liegenschaft den Ausgang `fuerLiegenschaft`, `verweis131` dagegen `nichtGeregelt`; die Gleichheit `liegenschaft131_wie_verweis131` gilt nach Prüfung des Satzes nur für Nicht-Liegenschaften (für die Liegenschaft ist die Aussage im Satz bei `Versteigerung133.liegenschaft238_gegen_zwangsverwaltung` mit `if g = .liegenschaft` korrekt gefasst). Kein Fehler, aber zwei Funktionen mit fast gleicher Rechnung bleiben zu pflegen.
* `wirkung89_gegen_98` ist als Abgleich neu gefasst (kein Widerspruch mehr zwischen § 89 Abs 3 Satz 2 und § 98 Abs 2); der dritte Teil (Anteil gegen `.nein`) und der vierte (Baurecht `nichtGeregelt`) sind echte Aussagen.
* Fester Wert `.offen` in Versteigerung: siehe Befund 3, vertretbar.

**Stand**: `stand/EO-10001700.json`: § 200a (`NOR40041569`) mit `ausser_kraft` 2021-06-30 und Notiz „heute § 157“, historische Einträge §§ 200, 201, 202, 205, 206, 208 mit `historisch`-NORs, Verweisziele §§ 238, 335 EO und § 58 GBG (`stand/GBG-1955-10001941.json`, Hash mit Datum). Zuordnung der alten zu den heutigen Paragraphen in den Modulköpfen konsistent (§ 200 → 148, 205 → 149, 206 → 150, 207 → 151, 208 → 152, 201 → 155, 202 → 156, 200a → 157). Plausibel. § 207 steht nicht im Stand (im Kopf als „nicht gelesen“ ausgewiesen); der Rechtssatz RS0002987 und RS0003007 zitieren „früher § 207“ nur über die Rechtssatz-Texte. Am ehesten noch zu prüfen: der Eintrag für den geltenden § 208 (Rückerstattung der Früchte) hat laut Kopf keine Dokumentnummer.

## Eigene Mutanten
nicht gemacht (der Agent hat alle Definitionen ohne gültigen Werkzeug-Mutanten selbst mit Handmutanten behandelt).

## Gegenprobe Offenes Recht
nicht gemacht.

## Nicht geprüft
* Vollständigkeit der Rechtssätze je § (nur Stichproben der im Kopf aufgeführten); Wortlaut der Rechtssätze (Automatik).
* `Bestellung99.folge130`-Einzelergebnisse und Beweise der Sätze (nur Signaturen, Gleichheitssätze und Docstrings gelesen, kein Lean-Lauf).
* Ob RS0002784 (Beitritt beim Anteil) tatsächlich die im Modell angenommene eigene Sicht trägt (Zitat von der Automatik, Inhalt nicht inhaltlich geprüft).
* Schlusssatz „Keine Rechtsauskunft. Siehe README.“: in allen vier Modulen vorhanden. Parameternamen in Code-Schrift in Docstrings: Skriptlauf über die acht berührten Module ohne Treffer. Doppelte Module oder Namenskollisionen mit main: nicht gefunden (Dateien neu, Importe von `Versteigerung133` nur in Paket 9).

</details>

🤖 Generated with [Claude Code](https://claude.com/claude-code)

