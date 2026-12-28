# Zweites Review: Vbg. StraßenG, Maut, Genossenschaften, öffentliche Privatstraßen, Planung, Notstand (28. 12. 2026)

Gegenprüfung gegen den zwischengespeicherten Gesetzestext (Nr. 20000752), ohne RIS-Zugriff und ohne Build. Zuerst eigene Antworten
und Grenztage aus Wortlaut, Fragetexten und Signaturen, dann Vergleich mit dem Modell. Klassen: 1 = falsches Rechtsergebnis,
2 = ungenau oder überzogen, 3 = klein. Dateien unter `AustrianLawLean/VbgStrG/`.

## Klasse 1

1. `Planung.lean`, `erklaerungNichtAufgeschoben` (Gemeinde): § 67 Abs 2 lässt vor dem 1. 7. 2022 begonnene Veröffentlichungen nach
   § 20 Abs 6 nach der alten Fassung enden. Die Funktion nimmt nur den Stichtag und zählt nur Tage auf dem Veröffentlichungsportal.
   Beispiel: Rechtserwerb 2015 nach damaligem Recht kundgemacht, Abfrage heute:
   `erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .gemeinde false true false 0 = some false` („noch aufgeschoben“). Der Modulkopf nennt
   § 67 Abs 2, umgesetzt ist er nur in `langGenug`.
   Behebung: Beginn der Veröffentlichung als Eingabe; liegt er vor `ab2022` (und bestand das Verfügungsrecht nicht schon), bei der
   Gemeinde `none`; Beispiel dazu.

## Klasse 2

2. `Genossenschaft.lean`, `rueckersatz`: Am Ende der sechs Jahre hängt eine Handlung (Antrag), trotzdem wird ein Ende am freien Tag
   fest nicht verschoben. `rueckersatz ⟨2020, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ = some .ausgeschlossen`, der 1. 3. 2026 ist ein
   Sonntag. Nach der Fristenregel des Projekts ist eine solche Höchstfrist `offen`.
   Behebung: zwischen rechnerischem und verschobenem Ende `.offen`; Beispiele 2. 3. 2026 offen, 3. 3. 2026 ausgeschlossen.
3. `Planung.lean`, Kopf „Nicht modelliert“: führt „§ 12 Abs 1 bis 3, 6 bis 10 und § 20 Abs 1 bis 3, 8 bis 10“ und „§ 16 Abs 3, 5
   und 6“. Modelliert sind aber § 12 Abs 2, 6, 9 und § 20 Abs 2, 10 (`erklaerungPflicht`, `erklaerungNichtAufgeschoben`, `erhalter`)
   sowie § 16 Abs 5 (`aenderungsvorschlagBerechtigt`).
   Behebung: „§ 12 Abs 1, 3, 7, 8, 10; § 20 Abs 1, 3, 8, 9; § 16 Abs 3 und 6“.
4. `Genossenschaft.lean`, Kopf „Nicht modelliert“: „§ 26 Abs 3 lit a (Verpflichtungen beim Ausscheiden)“. Lit a ist das Ausscheiden
   durch anerkannten Vertrag und steckt in `ausscheidenMoeglich`; von Verpflichtungen steht dort nichts. Der erste Review (Fund 7)
   ist hier nicht vollständig erledigt. Behebung: Halbsatz zu lit a streichen.

## Klasse 3

5. `Genossenschaft.lean`, Kopf: § 27 in der Fassung 2013 „unterscheidet sich in den hier gerechneten Absätzen nicht“. Abs 4 wird
   gerechnet und hatte 2013 kein „mit Bescheid“ (`behoerdeEntscheidetStreit`). Behebung: den Unterschied nennen.
6. `Gebuehren.lean`, Kopf „Geltungsbeginn“: „Die Funktionen nehmen den Tag“. `klasse`, `angebotVollstaendig`,
   `gewerbeTarifZulaessig`, `doppelteErhebungZulaessig`, `altgenehmigungGiltAls58e` und `schritteAusgeschlossen` nehmen keinen.
   Ebenso `Genossenschaft.haftungsanteil`. Behebung: „Die Funktionen mit einem Tag …“.
7. `Gebuehren.lean`, „Nicht modelliert“: Die Strafbarkeit nach § 62 Abs 1 lit n und o „steht in `VbgStrG.Pflichten`“. Dort gibt es
   nur `hoechststrafeCent` mit einer Eingabe `uebertretung`, lit n und o sind nicht modelliert. Behebung: so sagen.
8. `Gebuehren.lean`, `zuWiderrufen`: `voraussetzungenFehlen` ist `Bool`, obwohl die Voraussetzungen des § 58e Abs 2 eine `Wertung`
   sind (`genehmigungZuErteilen`); eine offene Voraussetzung lässt sich nicht eingeben. Behebung: `Wertung`.
9. `Fragen/StrassenMautVbg.lean`, `frage_vbg_maut_ausweis`: „Die Befreiung nennt in Vorarlberg nur Personenkraftwagen“. § 58b Abs 7
   nennt auch Feuerwehr, Rettung und andere. Behebung: „Für Ausweisinhaber nennt die Befreiung nur Personenkraftwagen“.
10. Sätze, die nur eine Definition entfalten, stehen als Schlüsselsatz in der Modultabelle: `gehsteig_zahlt_die_gemeinde`,
    `baustoff_nicht_fuer_genossenschaftsstrassen` (beide ausgewiesen), `tagestarif_deckel_schwer` und
    `ausweis_befreit_nur_im_pkw` (nicht ausgewiesen). Behebung: in den Docstrings ausweisen und in den Zeilen
    `-- Modultabelle:` durch einen anderen Satz ersetzen, wo es einen gibt.
11. `Planung.lean`, „Rechtsprechung“: „die übrigen Paragraphen nicht eigens abgefragt“. Nach Prüfblatt und Abfrageprotokoll wurden
    §§ 8, 12, 14, 16 und 56 abgefragt (VwGH, LVwG, je 0 Treffer). Behebung: Text angleichen.
12. Übersichtsseiten: Die in der Übergabe vorbereiteten Zeilen (§ 60 Frist, §§ 23 und 27 Meldepflichten, § 58g Betrag) stehen nicht
    in `site/`. Beim Nachtragen die Betragszeile berichtigen: § 58g Abs 3 gilt nicht nur für „Gemeinde- oder Privatstraßen“, sondern
    für alle Gebühren des 12. Abschnitts (auch Landes- und Genossenschaftsstraßen).

## Nicht prüfbar

* Das Zitat »…« zu Ro 2014/06/0083 `.J06` im Kopf von `Widmung.lean`: Der Wortlaut dieses Rechtssatzes liegt nirgends gespeichert
  (in der Liste zu § 30 wurden 10 von 11 gezeigt, zu § 31 nur die ECLI). Das gespeicherte Erkenntnis LVwG-343-1/2020-R16 gibt den
  Satz inhaltsgleich wieder. Vor dem Push im RIS wortgetreu nachlesen.

## Prüfblatt: drei Abschnitte „no effect“ nachgelesen

* § 65: hält (betrifft am 31. 12. 2013 anhängige Gerichtsverfahren).
* § 55: „nicht modelliert“, nicht „ohne Wirkung“: Abs 1 und 6 setzen Fristen für Aktionspläne (auch Überprüfung alle fünf Jahre).
* § 57: ebenso; Abs 1 knüpft die Umweltprüfung an Voraussetzungen.

## Funde des ersten Reviews

Nachgeprüft: 1 bis 6 und 8 bis 13 sind im Code behoben; 7 siehe oben Fund 3 und 4. Sonst keine Abweichung bei Grenzwerten und
Grenztagen (Tarifdeckel, 3 500 kg, acht Fahrgäste, zwei Drittel, 19/20 Mitglieder, 20 Jahre, zwei und ein Jahr nach § 60, 200/50 m,
100/50 m, 28 und 14 Tage). Die vier Antworten der Fragen stimmen mit der eigenen Lösung überein.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: Eingabe `beginn` in `erklaerungNichtAufgeschoben`; begann die Veröffentlichung der Gemeinde vor dem 1. 7. 2022, `none`. |
| 2 | Behoben: zwischen rechnerischem und verschobenem Ende `offen`, mit Beispielen 2. und 3. März 2026. |
| 3 | Behoben. |
| 4 | Behoben. |
| 5 | Behoben. |
| 6 | Behoben. |
| 7 | Behoben. |
| 8 | Behoben: `voraussetzungenFehlen` ist eine `Wertung`. |
| 9 | Behoben. |
| 10 | Entfaltungssätze ausgewiesen und in `Gebuehren` und `Planung` aus der Modultabelle genommen. In `Notstand` bleibt `baustoff_nicht_fuer_genossenschaftsstrassen` (ausgewiesen), es gibt dort keinen anderen Satz. |
| 11 | Behoben. |
| 12 | Die Übersichtszeilen sind eine Auswahl für den ganzen Beitrag; aus diesem Paket kommt keine dazu. |
| Zitat J06 | Am 28. Dezember 2026 im RIS nachgelesen (Rechtssatz `.J06`): wortgleich. |
