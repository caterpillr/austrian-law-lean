# Review PR #1618 (Oö. BauTG, Salzburger LTWO, Katastrophenhilfe Kärnten, Salzburg, Steiermark)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Zahl je Klasse:** K1: 0, K2: 2, K3: 6, K4: 5.
**Vor dem Merge beheben:** K2-1, K2-2, K3-1, K3-2.

## K1 (falsches Rechtsergebnis)

Keine gefunden.

## K2

### K2-1 Loser Stimmzettel: „Nein“ liest sich als „Stimme zählt“
`AustrianLawLean/Fragen/LandtagswahlSalzburg.lean`, `frage_sbg_briefwahl_loser_stimmzettel`; `site/beitraege/befunde/APneu.md`, Zeile „Salzburger Landtagswahl ab 2027“.

Normtext: § 54a Abs 2: „… den von ihm ausgefüllten amtlichen Stimmzettel in das Wahlkuvert zu legen“; § 77 Abs 6 (ab 2027): „Die Wahlbehörde legt die Wahlkuverts der miteinzubeziehenden Wahlkarten in die Wahlurne.“; § 74 Abs 2: „Leere oder … beschriftete Wahlkuverts zählen als ungültige Stimmzettel.“

Ausgefolgt wird ein Stimmzettel (§ 35 Abs 4). Liegt er lose, ist das Kuvert leer. Die Antwort beginnt trotzdem mit „Nein“ und setzt das leere Kuvert als bloße Möglichkeit ans Ende. Die Befunde-Zeile sagt nur „macht die Briefwahlstimme nicht mehr nichtig“.

Vorschlag: „Nichtig nicht, gezählt wird sie trotzdem nicht: Die Wahlkarte ist seit 2027 deswegen nicht mehr nichtig (§ 54a Abs 4), aber in die Urne kommt nur das Kuvert, und ein leeres Kuvert ist eine ungültige Stimme (§§ 74 Abs 2, 77 Abs 6). Legen Sie den Stimmzettel ins Kuvert.“ Befunde-Zeile ebenso.

### K2-2 `verleihbar` gibt `ja` aus einer nur notwendigen Bedingung
`AustrianLawLean/StmkKatMedaille/Verleihung.lean`, `verleihbar`.

§ 1 Abs 1: „… kann ein Ehrenzeichen … verliehen werden“; Abs 3: „… kann an eine Person nur einmal verliehen werden.“

`verleihbar .gold [] = .ja`, ohne Einsatz, ohne Stufenmerkmal des Abs 2, ohne Ausschluss des Abs 4; Ermessen. Aus Abs 3 folgt nur das `nein`.
Vorschlag: `if stufe ∈ bisher then .nein else .offen` (oder `stufeSchonVerliehen : Bool`), Beispiele und `verleihbar_ja_nicht_bisher` anpassen.

## K3

### K3-1 Stellen-Tags fehlen oder sind lückenhaft
* `SbgLTWO/{Waehlerverzeichnis,Wahlkarte,Wahlvorschlag,Stimmzettel}.lean`, `KtnKHG/*.lean`, `SbgKatBeirat/Sitzung.lean`, `StmkKatMedaille/Verleihung.lean`: **kein einziges** `@key` oder `@nicht-modelliert`. `stellen.py` meldet 0 Fehler, weil es diese Module gar nicht prüft. PAKET.md § 2: „jede Stelle (jeder Satz) bekommt“ eines von beiden.
* `tools/stellen.py --streng` über `OoeBauTG/*`: 12 Fehler, alle § 47 Abs 4 und 5 (`Hochwasser.lean`): Abs 4 Satz 1 und Z 1 bis 3, Abs 5 Sätze 1, 2 und Z 2, Anmerkungszeilen.

### K3-2 Verweisfehler § 98 Abs 2 LTWO ohne Fehlerseite (Schwerpunkt 5)
Es ist ein echter Fehler. § 98 Abs 2 Satz 2: „… bei Ersatzgewählten auf Bezirkswahlvorschlägen nach § 88 Abs. 5 …“. LGBl. Nr. 142/2026 Z 53.1 ändert in § 98 Abs 2 nur Bezeichnungen; Z 44 ersetzt § 88 durch einen Paragraphen ohne Absätze; die Regel steht in § 91b Abs 4. Ab 1. 1. 2027 ein Verweis ins Leere.
Vorschlag: `site/fehler/sbg-ltwo-98-abs-2-verweis-88-abs-5.md` mit `titel`, `bestimmung: § 98 Abs 2 Satz 2 LTWO 1998`, `art: Verweisfehler (nicht angepasster Verweis nach einer Novelle)`, `issue: keines`, `modul: AustrianLawLean/SbgLTWO/Stimmzettel.lean`, `kurz`.

### K3-3 Oö. Bautechnikverordnung 2013 §§ 15 bis 17 nicht gelesen
`OoeBauTG/Stellplaetze.lean` (`@nicht-modelliert …/p43/abs1`: „die Zahlen stehen in Verordnungen, die nicht gelesen sind“ ist kein tragender Grund).
* § 15 Abs 2 (`LOO40021336`): Wohnungen je ein Stellplatz je Wohneinheit, „soweit der Bebauungsplan … nichts anderes vorsieht“, dazu Tabelle für 15 Gebäudearten.
* § 16 (`LOO40026411`): Fahrräder, bei Wohnungen je angefangene 60 m² Nutzfläche, mindestens fünf.
* § 17 (`LOO40026412`) Abs 1: Von der Stellplatzpflicht „ist im Einzelfall ganz oder teilweise abzusehen“ bei Unmöglichkeit oder unverhältnismäßigem Aufwand; Abs 2: teilweise bei öffentlichem Verkehr oder besonderem Verwendungszweck (mit Mobilitätskonzept).

Zum Schwerpunkt: Kein `ja`/`nein` im PR wird dadurch falsch (keine Frage rechnet Stellplatzzahlen; `ersatzstellplatzKfz = nein` sagt nur, dass der Ersatz nicht genügt). Es fehlt aber die für Bauende wichtigste Zahl. Mindestens in „Nicht modelliert“ § 17 und die Zahlen nennen, besser modellieren.

### K3-4 Übersichtsseiten (Fundstellen, höchstens fünf)
1. Fristen: Beschwerde gegen die Entscheidung über das Wählerverzeichnis, **2 Tage** ab Zustellung, freie Tage rücken nicht (§§ 31 Abs 1, 110 Abs 1 LTWO; `beschwerdeBis` ist schon da).
2. Fristen: Auslandssalzburger nach Streichung oder Nichteintragung, **2 Wochen** ab Verständigung (§ 22a Abs 6).
3. Altersgrenzen: Eintragung in die Salzburger Auslands-Wählerevidenz bei Vollendung des **14.** Jahres vor dem 1. Jänner des Eintragungsjahres (§ 22a Abs 3 Z 3). Wahlalter 16 steht schon allgemein dort.
4. Beträge oder Bauen: Oö. **ein Stellplatz je Wohnung** (§ 15 Abs 2 Z 1 Oö. BauTV).
5. Beträge: Salzburg, offensichtlich mutwillige Berichtigungsanträge bis **500 Euro** (§ 28 Abs 4 LTWO).

Meldepflichten: nichts Dringendes. Die vier Wahlzeilen und die K-KHG-Zeile stimmen nach Beginn, Dauer und Folge.

### K3-5 Unmögliche Eingaben nicht abgefangen
`einspruch` und `beschwerdeRechtzeitig`: Eingang vor Verlautbarung bzw. Zustellung gilt als rechtzeitig. `verzichtAllerWirkt … 0 0 = some true`. `beschlussfaehigRegulaer` und `…NachWartezeit`: mehr Anwesende als Sitze, mehr Befürwortende als Anwesende.

### K3-6 Wahlkartenfrist doppelt
`Wahlen/Wahlkarte.lean` führt `salzburg = .tagVorAmtsstunden 3` schon. `SbgLTWO.Wahlkarte.antragBis` rechnet daneben ohne Import oder Äquivalenzsatz. Kein Widerspruch im Ergebnis.

## K4

1. `SbgKatBeirat/Sitzung.lean`, „Nicht modelliert“, § 3 Abs 9: „Entscheidung des Vorsitzes über die Form“. Ab 2027 entscheidet die **Geschäftsführung**, und virtuell darf nur teilnehmen, wenn Mitglied **und** Ersatzmitglied in Präsenz verhindert sind (LGBl. Nr. 149/2026). § 2, Quorum, Stimmengleichheit, Ladungsfrist und die 14 Sitze bleiben unberührt.
2. `Waehlerverzeichnis.einzutragen`: `some true` setzt den schriftlichen Antrag voraus; das steht nur unter „Nicht modelliert“, nicht unter „Annahmen“. `frage_sbg_ausland_zehn_jahre`, „am 1. März 2027 ging es noch“: „wenn die übrigen Voraussetzungen vorlagen“ ergänzen.
3. `frage_sbg_unterstuetzer_pongau`: „insgesamt 100“ (Lungauer zählen mit). Befunde-Zeile „braucht ein Wahlvorschlag 120 Unterstützer“: „oder drei Unterschriften von Landtagsmitgliedern“.
4. LTWO ab 2027: § 54a Abs 2 verlangt unverändert, das Wahlkuvert „zu verschließen“; § 58 Abs 1 druckt darauf „Bitte dieses Kuvert nicht zukleben!“; die Wahlkarte muss zugeklebt sein (§ 54a Abs 4 Z 2). Nirgends vermerkt; für Wählende nützlich (Frage oder Befund).
5. Fristenzeile K-KHG: auch verletzte aufgebotene Helfer nennen (§ 8 Abs 4 und 5). `frage_ooe_spielplatz_drei_wohnungen`, letzter Satz „… sind davon nicht erfasst“ ist unverständlich: „Bebauungsplan oder andere Vorschriften können mehr verlangen“ nur, wenn belegt, sonst streichen.

## Fragen: Auswahl

Nützlich: Wahlkarte (Telefon, verloren), Briefwahl (Erklärung, loser Zettel), Stimmzettel (zwei Parteien, nur Person, Vorzugsstimme, Kuvert), Berichtigungsantrag, Ausland; Oö. Zaun, Nebengebäude, Hochwasser, Spielplatz; Kärnten Entschädigungsfrist.
Streichen: `frage_ooe_ce_kennzeichen` (nur Produkthandel), `frage_kh_stmk_zweimal_bronze`, `frage_kh_sbg_ladung` (Gremienverwaltung), `frage_sbg_mandat_erst_vfgh`.
Neu: Stellplätze je Wohnung; 2-Tage-Beschwerde; Kuvert offen, Wahlkarte zu.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `einzutragen`, `zuStreichen`, `berichtigungAuslandBis` | § 22a Abs 3, 4, 6 | stimmt (K4-2) |
| `eintragungsort` | § 24 Abs 1, 3 | stimmt |
| `auflageBeginn/Ende`, `antragsfolge`, `mutwillig` | §§ 25 Abs 1, 28 | stimmt |
| `abschriften*`, `einwendungenBis`, `entscheidungBis`, `beschwerdeBis`, `lvwgBis`, `bevollmaechtigt`, `auslandNachtrag` | §§ 27 bis 31, ab 2027 | stimmt |
| `anspruch`, `besuchUnmoeglich`, `ausserhalbGemeinde` | § 34, ab 2027 | stimmt |
| `antragZulaessig`, `duplikatMoeglich`, `portoErsatz`, `portoAnzupassen`, `rueckportoLand`, `auskunftBis` | §§ 35, 36, 54a Abs 2 | stimmt |
| `briefwahl` | § 54a Abs 4 alt und ab 2027 | stimmt |
| `stimmeImLokal`, `begleitpersonZulaessig`, `wahlzeugenBis` | §§ 55, 60, 64 | stimmt |
| `mindestUnterstuetzer*`, `genuegendUnterschriften` | § 38 Abs 2, LGBl. 142/2026 Z 18.1 | stimmt |
| `bezeichnung*`, `hoechstzahlBewerber`, `rechtzeitig`, `maengel` | §§ 38, 41 Abs 3 | stimmt |
| `vertreter`, `ergaenzen`, `erklaerungBis`, `bleibtAuf`, `zurueckziehen`, `landesvorschlag` | §§ 40 bis 45a | stimmt |
| `bewertung`, `vorzug`, `mehrere`, `kuvert` | §§ 71 bis 74 | stimmt |
| `zuweisung`, `ersatz` | § 88 Abs 3 bis 5, § 91b | stimmt |
| `doppelwahl`, `einspruch`, `mandatVerloren`, `mandatKehrtZurueck` | §§ 95, 96, 98, 100 | stimmt (K3-5) |
| Oö. Begriffe | § 2 Z 8, 14, 15, 18, 22 | stimmt |
| Oö. Barrierefreiheit | § 31 Abs 1 bis 4, auch Fassung ab 1. 3. 2027 | stimmt |
| Oö. Stellplätze | §§ 42 bis 44, 46 | stimmt (K3-3) |
| Oö. Hochwasser | § 47 Abs 1, 2, 4, 5, 6 | stimmt |
| Oö. Einfriedung | § 49 | stimmt |
| Oö. Strafen | § 85 geltende Fassung | stimmt; ältere Fassungen nicht geprüft |
| K-KHG | §§ 2a, 8 Abs 5, 9 Abs 2 | stimmt |
| Beirat | § 3 Abs 1, 2, 4, 6 | stimmt |
| Medaille | § 1 Abs 3, 4 | Abs 3: K2-2; Abs 4 stimmt |

## Stichprobe behobener Punkte

Im Code vorhanden: 14 statt 15 Sitze; rechtzeitige frühe Ladung `ja`; Tilgung als Eingabe; Weg „angemessen“ bei §§ 43, 44; `zustandHaeltAn` beim Dauerdelikt; fremdes Wahlkuvert ab 2027 `none`. Der frühere Fund zum losen Stimmzettel ist nur halb behoben (K2-1).

## Werkzeuge

`stellen.py`: 0 Fehler. `stellen.py --streng`: siehe K3-1. `hinweise.py`: 0 Fehler, 1 Namenshinweis (`evidenz_nach_zehn_jahren_nie` endet auf `some true`). `kernlogik.py`: keine harten Verstöße. `zitate.py --offline`: OK, 9 Dokumente ohne Text nicht geprüft. `vorpruefung.py`: 2 Hinweise (`planFristEnde`, `ladungRechtzeitig` ohne Übersichtsseite; behörden- bzw. gremienintern, vertretbar).

`stand/`: geltende Dokumentnummern; § 31 Oö. BauTG mit künftiger Fassung unter „bekannt“. Die künftige LTWO-Fassung hat das RIS noch nicht eingearbeitet. Die neuen Gesetzesnummern kommen in `stand/` je nur einmal vor.

## Nicht geprüft

Vorfassungen (Oö. § 47 vor 2015, § 49 vor 2021, § 85 vor August 2026), Übergangsrecht der Oö. Novellen, EABG und E-Ladestellen, Oö. BauO im Zusammenspiel, Anlage des K-KHG, Vergleich mit NRWO und anderen Landtagswahlordnungen über die Wahlkartenfristen hinaus, eigene Rechtsprechungssuche (nur die Existenz und das Thema der zwei zitierten VwGH-Beschlüsse geprüft).
