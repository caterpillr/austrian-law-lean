# Review PR #1593: StKBFG (Sozialstaffel, Kürzung, Überbrückung), Wettengesetze Kärnten und Burgenland

**K1: 0 · K2: 2 · K3: 10 · K4: 3** — Vor dem Merge: K2-1, K2-2, K3-1, K3-2. Inoffiziell, keine Rechtsauskunft.

## K2

**K2-1 `site/beitraege/befunde/APneu.md` (Steiermark-Punkt): Voraussetzung ‚Sozialstaffel wird angeboten‘ fehlt.**
„wer keine Nachweise vorlegt, zahlt höchstens den Beitrag der höchsten Stufe“. § 9 Abs 1 Z 2: „Die Erhalter entscheiden sich zu Beginn des Betriebsjahres, ob die Sozialstaffel für das jeweilige Betriebsjahr angeboten wird“. Ohne Angebot gibt es aus § 9 keine Grenze (das Modell selbst: `hoechstbeitragMonat` = `none`); Eltern lesen eine Deckelung, die nicht gilt. Es fehlen auch Einrichtung und Alter (bis Schuleintritt).
Vorschlag: „Bietet Ihre Krippe oder Ihr Kindergarten in der Steiermark die Sozialstaffel an, zählt je weiteres Kind mit Familienbeihilfe eine Einkommensstufe weniger; ohne Nachweise ist höchstens der Beitrag der höchsten Stufe zu verlangen.“ Danach wie bisher der Hinweis auf die Beträge von 2023.

**K2-2 `BgldWettGebG/Voraussetzungen.lean:122` `arrestZulaessig`: `ja` ohne Altersvoraussetzung.**
§ 58 Abs 2 VStG: „Über Jugendliche, die zur Tatzeit das 16. Lebensjahr noch nicht vollendet haben, darf eine Freiheitsstrafe nicht verhängt werden. Über andere Jugendliche darf eine Freiheitsstrafe bis zu zwei Wochen verhängt werden, wenn dies aus besonderen Gründen geboten ist“. Die Funktion gibt z. B. für 42 Tage (notwendig, erschwert) `ja`, gleich wie alt die Person ist.
Vorschlag: Eingabe Alter (unter 16 / 16 oder 17 / erwachsen) mit Beispielen beidseitig, mindestens aber ausdrückliche Annahme ‚erwachsen‘ im Kopf und Docstring samt § 58 unter „Nicht modelliert“.

## K3

**K3-1 Übersichtsseiten nicht mitgezogen** (PAKET: „im selben Paket“). Siehe Abschnitt „Übersichtsseiten“.

**K3-2 „Nicht modelliert“ älterer Module widerspricht jetzt dem Repo.** `KrntTBWG/Bewilligung.lean:59–68` (§ 1 Abs 4 Satz 2, §§ 4 und 6, § 5 Abs 2 „nicht modelliert“), `KrntTBWG/Strafen.lean` (§ 12g), `KrntTBWG/Wettschutz.lean` (§ 9a Genehmigungsfiktion, § 12g), `BgldWettGebG/Strafen.lean:49` („§ 2 Abs 1 bis 6 … nicht modelliert“), `BgldWettGebG/Sorgfalt.lean` (§ 2h). Vorschlag: auf die neuen Module verweisen.

**K3-3 `StKBFG/Sozialstaffel.lean:108`: Grund trägt nicht.** `p9/abs6/satz1: Pflicht, Nachweise zu verlangen und aufzubewahren`. Norm: „alle … maßgeblichen Unterlagen mindestens drei Jahre aufzubewahren“. Zahl und Pflicht sind modellierbar (und gehören auf die Aufbewahrungsseite; über § 10 Abs 3 sinngemäß auch für Tageseltern-Träger). Der Beginn der drei Jahre steht nicht im Satz: offen lassen.

**K3-4 `BgldWettGebG/Voraussetzungen.lean:142` `fortsetzen`: `nein` aus schweigendem Text.** Vor Ablauf des folgenden Arbeitstags gibt die Funktion auch bei `begruendeterVerdacht = .nein` `nein`. § 2h Abs 1 Satz 4 und 5: „ist berechtigt, … die Äußerung zu verlangen“; „Äußert sich … nicht, so darf die Transaktion fortgesetzt werden.“ Ein Verbot für die Zeit davor steht dort nicht. Vorschlag: `offen`.

**K3-5 `fortsetzen` und `frage_bgld_meldestelle`: Verdacht und Zweifel nach § 2h nicht berücksichtigt.** § 2h Abs 1 Satz 1 verlangt das Unterlassen schon bei „Verdacht oder berechtigten Grund zur Annahme“, Satz 3: „Im Zweifel … sind Geldausgänge zu unterlassen.“ Die Frage fragt gerade nach einer Auszahlung und setzt nur ‚keinen begründeten Verdacht‘ voraus; Antwort „Ja“. Vorschlag: Eingabe weiter fassen (Verdacht, berechtigter Grund oder Zweifel), Antwort: „Ja, wenn Sie weder Verdacht noch Zweifel haben und …“. Der Grund zu `p2h/abs1/satz1-3` trägt für die Zweifelsregel nicht.

**K3-6 `KrntTBWG/Voraussetzungen.lean:80` `getilgt` doppelt.** `VStG.TilgungAnsprueche55.getilgt` rechnet § 55 Abs 1 schon. Vorschlag: importieren oder Äquivalenzsatz.

**K3-7 `StKBFG/Kuerzung.lean:127–155`: Regeln ohne Datum.** `ferienBetriebswochen`, `zaehltAlsBetriebszeit`, `septemberVoll` gelten laut Kopf erst ab 14. 9. 2026, antworten aber für jeden Zeitraum (PAKET: Datumsweiche). `frage_stmk_ferien` nennt den Zeitraum nicht. Vorschlag: Stichtag als Parameter, davor `none`.

**K3-8 `StKBFG/Sozialstaffel.lean:273` `gruppeErfuellt`: Anlassfall genügt allein.** `anlassfallAbsVier && nurWochenweise` gibt `some true`, auch wenn die Gruppe aus einem anderen Grund nicht gefördert wird. § 9 Abs 1 Z 1 Satz 2 betrifft nur die „in § 4 Abs. 4 beschriebenen Anlassfälle“. Vorschlag: Eingabe so benennen und beschreiben, dass die Förderung *nur* deswegen fehlt.

**K3-9 `StKBFG/Sozialstaffel.lean:196` `monatsbeitrag` gegen `hoechstbeitragMonat`:** beide heißen ‚Höchstbeitrag‘; ohne Unterlagen oder ohne Angebot antworten sie verschieden (`monatsbeitrag` kennt beides nicht). Vorschlag: Docstring ‚Tabellenwert, Unterlagen und Angebot vorausgesetzt‘ plus Satz, dass beide dann übereinstimmen.

**K3-10 `BgldWettGebG/Voraussetzungen.lean:158` `belohnung` (§ 13a):** § 13a ändert nur den Satz in § 11 des Gesetzes RGBl. Nr. 53/1890. Wer Anspruch hat und unter welchen Voraussetzungen, und ob jenes Gesetz noch gilt, ist nicht gelesen und im Kopf nicht gesagt. § 13a steht konsolidiert ohne Außerkrafttreten im RIS (geprüft); das allein belegt keinen heute erfüllbaren Anspruch. Vorschlag: unter Annahmen/„Nicht modelliert“ benennen, Docstring ‚Höhe, falls nach § 11 eine Belohnung zusteht‘.
Kleiner, gleiche Klasse nicht gezählt: `foerderungBetrag` gibt einen Betrag ohne die Wahl nach § 3 Abs 5 Z 6, die eine Voraussetzung ist (im Docstring offengelegt).

## K4

* **K4-1** `frage_stmk_geschwister`: ‚und Sie legen die Einkommensnachweise vor‘ ergänzen (§ 9 Abs 6); „2 500 Euro netto“ → Familiennettoeinkommen.
* **K4-2** `frage_kaernten_terminal`: Personenkreis fehlt; Wettterminals nur für Bewilligungsinhaber am bewilligten Standort (§ 9a Abs 2): „Sie haben als Wettunternehmen mit Bewilligung …“.
* **K4-3** § 13a lautet im RIS „eingeschlossenen Beträge“ (vermutlich ‚eingeflossenen‘); vor einer Meldung am PDF prüfen.

## Sozialstaffel: sind die Beträge als 2023 kenntlich?

Ja: Modulkopf, `gesetzstaffel` (nur 11. 9. 2023 bis 31. 8. 2024, § 10 bis 31. 12. 2023, sonst `none`), `frage_stmk_geschwister` („Beträgen im Gesetzestext von 2023, die jährlich angepasst werden“) und der Befund. `frage_stmk_ohne_nachweis` nennt keinen Betrag. RIS-Suche (Landesgesetzblatt Steiermark, ‚Sozialstaffel‘: 6 Treffer; Titel ‚Kinderbetreuungsförderungsgesetz‘ seit 2024: 3 Novellen) ergab keine Kundmachung oder Verordnung mit aufgewerteten Werten. Werte außerhalb des RIS wurden nicht gesucht.
Alle 40 Tabellenwerte und neun Grenzen (am Normtext verglichen), Halb-/Ganztag (je zwei Stunden; 5 und 7 Stunden `none`), Geschwister und Krippe/Kindergarten: keine Abweichung im Ergebnis.

## Übersichtsseiten (höchstens fünf)

1. Fristen: Bankbestätigung für die Wettbewilligung vor Ablauf um mindestens ein Jahr erneuern **und vorlegen**, sonst erlischt sie (§ 5 Abs 2 K-TBWG).
2. Fristen oder Meldepflichten: vorübergehende Wettunternehmertätigkeit in Kärnten eine Woche vor Beginn anzeigen (§ 1 Abs 4 K-TBWG).
3. Aufbewahren: Wettunternehmen Burgenland, Belege fünf Jahre (§ 2h Abs 6 Wettgesetz 1919); die Seite führt Niederösterreich schon.
4. Aufbewahren: steirische Einrichtungen mit Sozialstaffel, Unterlagen mindestens drei Jahre (§ 9 Abs 6 StKBFG).
5. Beträge (nach Ermessen): Höchstbeitrag der Sozialstaffel nur mit ‚Grundbetrag 2023, heutiger Wert höher möglich und hier nicht erfasst‘; sonst weglassen.
Die bestehenden Zeilen zu Kärnten (Wettterminal anzeigen, Alter beim Wetten) passen weiterhin.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| Staffeln, `stufe`, `tarif` | § 9 Abs 2, 3; § 10 Abs 2 | stimmt |
| `beitragsStunden`, `rechenbar`, `monatsbeitrag` | § 9 Abs 1, 2; § 8 | stimmt (Lesarten genannt); K3-9 |
| `tabelle` | § 9 Abs 2 Überschriften | Lesart ab 2 im Kindergarten benannt |
| `voraussetzungen`, `gruppeErfuellt` | § 9 Abs 1 | K3-8 |
| `ersatzMonat`, `ersatzWoche`, `wochenBetrag` | § 9 Abs 2, 5, 6 | stimmt |
| `hoechstbeitragMonat` | § 9 Abs 1 Z 2, Abs 6 | stimmt |
| `tagesmutterErsatz`, `anteile`, `…Voraussetzungen` | § 10 | stimmt |
| `kuerzungSpaet`, `gesamtkuerzung`, `hoechstkuerzungPersonal`, `ausgeschlossenNachAbsZwei` | § 4 Abs 2, 4, 5 | stimmt |
| `ferienBetriebswochen`, `zaehltAlsBetriebszeit`, `septemberVoll`, `sommerMonate` | § 1 Abs 4 | Wortlaut stimmt; K3-7 |
| `foerderStunden`, `foerderungBetrag`, `wahlRechtzeitig`, `auszahlungRechtzeitig` | § 3 Abs 5, 6 | stimmt (Wahl nicht im Betrag) |
| `mehrAlsZweimal`, `nichtZuverlaessig` | § 4 K-TBWG | stimmt; K3-6 |
| `befaehigt` | § 6 K-TBWG | stimmt |
| `erloschen`, `anzeigeRechtzeitig` | § 5 Abs 2, § 1 Abs 4 K-TBWG | stimmt |
| `genehmigt` | § 9a Abs 5 K-TBWG | stimmt |
| Verjährung | § 12g K-TBWG | stimmt |
| `bewilligungMoeglich`, `arrestDroht`, `geldstrafeHoechstbetrag` | §§ 1, 2 Bgld | stimmt (Geldstrafe allein über § 12 Abs 2 VStG richtig) |
| `arrestZulaessig` | §§ 11, 12, 20 VStG | Tagesgrenzen stimmen; K2-2 |
| `verfall`, `aufzubewahren` | § 2 Abs 4, § 2h Abs 6 Bgld | stimmt |
| `fortsetzen` | § 2h Abs 1 Bgld | K3-4, K3-5 |
| `belohnung` | § 13a Bgld | K3-10 |

## Sonstiges

* Arrest als primäre Strafe: richtig beschrieben (3 Tage bis 6 Monate, durch § 12 Abs 1 VStG auf 6 Wochen begrenzt, Geldstrafe nur daneben oder nach § 12 Abs 2 statt dessen).
* Fassungen ab 1. 1. 2027: LrKons zum 2. 1. 2027 abgefragt (Steiermark, Kärnten; Burgenland alle Paragraphen): keine neuen Fassungen und keine Außerkrafttreten gesehen.
* VwGH 81/04/0044, 90/04/0053, 2012/04/0151: ECLI, Datum und Inhalt passen (Rechtssätze gelesen). VGW-002/069/7083/2016: berichtigte Wiedergabe passt.
* Stichprobe behobener Funde (Anlassfall, `ersatzWoche`, VGW, `begruendeterVerdacht`, Frage ‚Anspruch‘, `erloschen` vor 2018): alle im Code.
* stand/: nur ergänzt. `stellen.py --streng` (6 Module) 0 Fehler; `stellen.py` 0 Fehler; `zitate.py --offline` OK (8 Dokumente ohne Zwischenspeicher); `kernlogik.py` 0 harte Verstöße; `hinweise.py` 0; doppelte Sätze: keine Treffer in den neuen Modulen. `vorpruefung.py`: 6 Hinweise (fünf Übersicht, siehe K3-1; Satzname `rueckzahlung_grenze` besteht schon in `Betreuung`).

## Nicht geprüft

Build, Mutation, Gate. StKBFG-Durchführungsverordnung 2023. § 8 StKBFG und StKBBG nur über vorhandene Module. FM-GwG-Verweise. Gesetz RGBl. Nr. 53/1890. Rechtsprechungssuche nicht wiederholt. §§ 12e, 12f K-TBWG.
