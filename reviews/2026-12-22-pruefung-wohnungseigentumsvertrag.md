# Prüfung 13: Wohnungseigentumsvertrag (22. 12. 2026)

## Umfang

* `AustrianLawLean/Pruefungen/Wohnungseigentumsvertrag.lean`: Entwurf (`Entwurf`), Prüfer (`pruefe`), Bericht,
  Muster ohne Mangel, Entwurf mit Mängeln, Gegenbeispiel je Mangelart.
* `AustrianLawLean/WrBO/KurzfristigeVermietung.lean`: §§ 7a Abs 3, 119 Abs 2a, 129 Abs 1a BO für Wien.
* `AustrianLawLean/WEG/Verwaltervertrag.lean`: RS0013769 im Kopf ergänzt (keine Codeänderung).
* `AustrianLawLean/Fragen/Wohnungseigentum.lean`: Frage `airbnb_eigentumswohnung`.
* Webseite: `site/pruefungen/wohnungseigentumsvertrag.md`, Eintrag in `site/pruefungen.json` (Nummer 13), Link von der
  Wohnungskauf-Seite, Schnappschuss.

## Quellen

RIS, geltende Fassung am 22. 12. 2026. BO für Wien §§ 7a (LWI40018419), 119 (LWI40018420), 129 (LWI40017756), neu in
`stand/`. WEG 2002 §§ 2, 3, 5, 16, 17, 19, 21, 28, 32, 38, 52; ABGB § 364; LGBl. für Wien Nr. 40/2026 (RIS LgblAuth).

Gelesene Entscheidungen: OGH 5 Ob 2/25t, 5 Ob 43/19p, 5 Ob 59/14h, 5 Ob 66/23a (Kurzzeitvermietung als
Widmungsänderung); 5 Ob 15/24b, 5 Ob 45/21k, 5 Ob 25/24y (Zustimmung vorweg, Rechtsnachfolger); 5 Ob 24/08b
(Klimagerät); 3 Ob 201/15b (§ 364 ABGB im Haus); RS0013769, RS0123757 (Verwalterbestellung); RS0082907, RS0108157
(Gewährleistung). VwGH Ra 2025/05/0007 (Zustimmung nach § 129 Abs 1a), Ro 2020/05/0029 (Wohnzone, alte Fassung),
Ro 2024/05/0009 (Wohnbaufördermittel: Sanierungsförderung zählt nicht).

## Lesarten

* Eine ortstaxepflichtige Vermietung, die lit b nicht erfüllt, gilt als über die Grenzen von lit a und b
  hinausgehend; ob eine nicht gewerbliche Vermietung übliche Wohnnutzung (lit a) ist, prüft das Modul nicht. Der
  Vorbehalt steht im Bericht, ebenso der zu § 7a Abs 5.
* § 21: Die Fallunterscheidung kommt aus `Verwaltervertrag.ordentlicheKuendigung`. Bis 36 Monate
  (`nichtGeregelt`) endet der Vertrag durch Zeitablauf ohne ordentliche Kündigung; darüber nennt der Bericht nur
  Termine vor dem Vertragsende, für beide Lesarten (Wirkung oder Erklärung nach drei Jahren). Ein Termin zum
  Vertragsende zählt nicht. Die Erklärung gilt am spätesten sicheren Tag vor dem freien Tag als zugegangen.
  Muster (36 Monate ab 1. 1. 2027): Ende 31. 12. 2029.
* § 5 Abs 2 Satz 2: Die zusätzlichen Plätze aller nicht Hauptverantwortlichen zählen zusammen gegen den Überhang.
  Passt jede Person für sich, aber nicht alle zusammen, ist der Vertrag der Mangel, keine Person.
* § 16 Abs 2 verlangt keine Schriftform: Trägt der Vertrag die Zustimmung nicht, ist sie ‚offen‘, nicht ‚nein‘.
* Ein Kündigungsverzicht bei unbefristeter Bestellung weicht nach dem Wortlaut von § 21 Abs 1 ab (Abs 5);
  Rechtsprechung nicht gefunden, eine Umdeutung in eine dreijährige Befristung nicht belegt.
* Anzeigen an die Verwaltung ersetzen die Zustimmung der Eigentümer nicht.
* Die Vertragsklauseln (`klauselText`) sind eine erfundene Formulierung. Vertragliche Zusätze ohne Gesetzesbasis
  (Umsatzsteuer, keine Wertanpassung, Abrechnungsperiode Kalenderjahr) sind frei gewählt.

## Offen gelassen

* Ob § 119 Abs 2a lit b in einer Wohnzone gilt (§ 7a Abs 3 schließt nur die gewerbliche Nutzung aus): kein Beleg.
* Ob eine Verwalterbestellung nur durch den Bauträger oder vor dem ersten Verkauf gegen die Käufer wirkt: Rechtssätze
  und Entscheidungstexte ohne Treffer; der Prüfer meldet einen Hinweis.
* Ob die Bindung an die Verwaltung unter § 38 Abs 1 WEG fällt: ebenso.
* Ob die Vorweg-Zustimmungen an § 38 Abs 1 WEG standhalten: Einzelfall (5 Ob 15/24b); nicht geprüft.
* Ob Rechtsnachfolger ohne Überbindung an die Zustimmung gebunden sind (5 Ob 25/24y lässt es offen).
* Ob eine formlose Zustimmung vorliegt, wenn der Vertrag nicht schriftlich oder nicht von allen unterschrieben ist.
* KSchG für die Käufer: nicht geprüft.

## Nicht modelliert

Grundbuch und Nutzwertgutachten, Ortstaxe, Gewerberecht, Wiener Kurzzeitvermietungsregistergesetz (ab 1. 1. 2027:
Registrierung, bestehende Angebote bis 1. 4. 2027), Übergangsfassungen der BO vor dem 10. 11. 2026, §§ 45 ff WEG,
Aufgaben nach § 20, Netzanschluss des Balkonkraftwerks.

## Mutation

`tools/mutiere.py`, `-j 1`, Muster-, Beispiel- und Textfunktionen nicht mutiert.

* `WrBO/KurzfristigeVermietung`: 58 gültige Mutanten, 55 getötet, 3 überlebt. Alle drei ändern nur die Testdaten
  `mitEinheiten` (120 Tage auf 119 oder 121, 6 auf 7 Nutzungseinheiten) ohne anderes Ergebnis.
* `Pruefungen/Wohnungseigentumsvertrag`, erster Lauf: 88 gültig, 70 getötet, 18 überlebt. Dagegen ergänzt:
  `stellplatz_ueberzaehlig_grenze`, `schluessel_braucht_schriftform`, `verzicht_grenze`, `fruehestes_ende_grenze`,
  `antenne_ohne_klausel`. Nachlauf über die betroffenen Definitionen: 43 gültig, 35 getötet, 8 überlebt, alle
  gleichwertig:
  * `vorhaben`, `klauselMaengel` (Benützungsregelung): `zustimmungAller` statt `alleUnterzeichnet`; die Schriftform
    wird an beiden Stellen ohnehin geprüft.
  * `fruehestesEnde`: Suchbereich 5 oder 7 statt 6 Jahre (Treffer im ersten bis fünften), Tag 30 oder 32 statt 31
    und Monat 13 oder Tag 32 am Periodenende ändern für wirkliche Kalendertage nichts.
  * Im ersten Lauf außerdem `jn` (nur Formulartext, vom Schnappschuss geprüft).

Nach dem Review, über die geänderten Definitionen (`--def`, `-j 1`): 129 Mutanten, 103 gültig, 89 getötet,
14 überlebt, alle gleichwertig: drei am Filter von `mehrplaetze` (wer ohne Bedarfsobjekt Plätze hat, fällt schon bei
der Einzelprüfung auf), vier an den Suchbereichen von `sichererZugang` und `fruehestesEnde`, sieben am Probedatum in
`verwaltungsEnde` (`nichtGeregelt` hängt nur an der Dauer). Filter und Probedatum wurden entfernt; Nachlauf über
`mehrplaetze`, `stellplatzMaengel`, `verwaltungsEnde`: 17 gültig, 17 getötet (`verwaltungsEnde` ohne gültigen
Mutanten, durch `verwaltung_ende_beispiele` gebunden). Berichts- und Klauseltexte nicht mutiert; sie hält der
Schnappschuss.

## Prüfläufe

Nach dem Review: geänderte Module und direkte Aufrufer mit `--wfail`; `check_sources.sh --ohne-tests` OK;
`zitate_gate.py` ohne neue Fehlzitate (1579, Bestand 1581); `hinweise.py` 0 Fehler; `stellen.py` 0 Fehler;
`kernlogik.py` 0 harte Verstöße; `module_erzeugen.py --pruefen` OK; `test_ris.py`, `test_gesetze.py`,
`test_rechtsprechung.py`, `test_pruefungen_formular.py`, `hash_gate.py` OK. Kein Gate, kein Vollbau; die Webseite
wurde nicht gebaut (Seitenzusammenbau nur mit Attrappe für das fehlende Markdown-Paket geprüft, kein Link-Check).

## Entscheidungsbaum (Nachtrag)

`WrBO/DiagrammKurzzeitvermietung.lean`, Seite `diagramme/kurzzeitvermietung.html`. Der Teil zur Bauordnung ist ein
Lean-Wert; `baum_wie_erlaubnis` zeigt allgemein, dass seine Auswertung gleich `erlaubnis` ist, auch bei unbekannten
Angaben. Gegenüber dem Auftrag:

* Die drei Bedingungen der lit b stehen in einem Kasten, ebenso die fünf Voraussetzungen der Ausnahme (Kleene-‚und‘:
  ein feststehendes Nein entscheidet trotz Unbekanntem; nacheinander gestellte Fragen gäben dort ‚offen‘).
* Zusätzliche Frage nach dem Stichtag 10. November 2026, weil `erlaubnis` davor nicht entscheidet.
* Die Fragen ‚Wien?‘ und ‚Zustimmung im Haus?‘ sind von Hand gesetzt und nicht bewiesen.
* Die Norm steht in der letzten Zeile des Kastens, nicht kleiner: Der Diagramm-Export kennt nur eine Schriftgröße.

Mutation (`-j 1`): 46 Mutanten, 18 gültig, 18 getötet, nach Ergänzen von `kurzzeit_pfeile` und `kasten_litB`;
die 28 ungültigen brechen schon eine Definition. Fragetexte sind nur beim Kasten zu lit b durch einen Satz gehalten.

## Befunde und Erledigung

Review: [2026-12-22-pruefung-wohnungseigentumsvertrag-review.md](2026-12-22-pruefung-wohnungseigentumsvertrag-review.md).
Jeder Vorschlag wurde vorher am Gesetzestext geprüft (WEG §§ 5, 16, 28, 52; BO § 7a; LGBl. 40/2026; 5 Ob 15/24b Rz 17
und 26/27; 5 Ob 24/08b im Volltext).

| Nr. | Befund | Erledigung |
|---|---|---|
| 1 | § 21: Kündigungsdatum beim dreijährigen Muster | Behoben: `verwaltungsEnde` aus `ordentlicheKuendigung`; Zeitablauf bis 36 Monate, darüber nur Termine vor dem Ende; Sätze für 36, 37, 48, 60, 120 |
| 2 | § 5 Abs 2: Überhang je Person | Behoben: Summe aller nicht Hauptverantwortlichen, Mangel am Vertrag (`stellplatz_zusammen`); Text nennt die Beschränkung auf Eigentümer von Bedarfsobjekten |
| 3 | § 16 Abs 2 Schriftform | Behoben: Zustimmung `offen`, nicht `nein`; Schriftform nur bei §§ 3, 17, 32 |
| 4 | Verwalterbestellung nicht von allen als Mangel | Behoben: Hinweis mit § 28 Abs 1 Z 5 |
| 5 | Überbindung | Behoben: Feld am Entwurf, Text Pflicht statt ‚gebunden: ja‘ |
| 6 | § 16 Abs 7 Erhaltung | Behoben: Hinweis mit Abs 6 und 7, Zuordnung bei allgemeinen Teilen offen |
| 7 | Mängel ohne Rechtsmangel | Behoben: Typ `Hinweis`, eigene Überschrift und Zählung; fehlende Form ein Mangel mit Folgen darunter (`folgenDerForm`) |
| 8 | Gerichtliche Ersetzung | Behoben in Bericht, Seite und Frage; ‚grundsätzlich‘ bei der Widmungsänderung |
| 9 | Ausnahmebewilligung in der Frage | Behoben: Z 1 bis 4, fünf Jahre, Registrierung 2027 |
| 10 | Schweigen zu lit a und § 7a Abs 5 | Behoben: Vorbehalt in Rechtsfolge, Bericht und Seite |
| 11 | Registrierung fehlt | Behoben: in Bericht, Seite und Frage |
| 12 | Überbindung und § 38 für alle Vorweg-Zustimmungen | Behoben: gemeinsamer Berichtsabschnitt und Klauseltext; § 38 im Einzelfall nicht geprüft |
| 13 | Satz mit eigener Eingabe | Behoben: erstes Konjunkt gestrichen, Ausnahme in der Wohnzone ergänzt |
| 14 | Toter Zweig Klima | Behoben: fester Text ‚offen, Einzelfall‘ |
| 15 | Fester Text zu § 129 | Behoben: `antragText` je Ergebnis, mit `genuegtDemAntrag` |
| 16 | Annahme Beeinträchtigung; § 62a Z 24 | Behoben: Annahme genannt, Schutzzonen, Bausperre und Grünland-Schutzgebiet |
| 17 | Verständlichkeit | Behoben: Alltagswörter in Bericht, Seite und Frage |

Zusätzlich: `klauselText` gibt den Wortlaut der fünf Vertragspunkte samt ‚gemeinsam‘ und Überbindung aus dem
Lean-Wert aus (neue Felder: Tage, Gäste, Durchmesser, Maße); auf der Seite als eigener Abschnitt
‚So könnten die Klauseln lauten‘ (`site/build.py`: optionaler Abschnitt `klauseln`). Die Seite zeigt die zwei Ebenen
der Kurzzeitvermietung als Tabelle.

## Gate

Volles Gate am 22. 12. 2026 auf 2d075973 (main bis ddee7386, zusammen mit PR #1252 und PR #1253): alle 18 Prüfungen grün, samt Negativkontrollen.
