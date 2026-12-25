# Semantisches Review vom 25. Dezember 2026: Ortsbildschutz Kärnten, Salzburg, Tirol (zweite Durchsicht vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/KtnOBG/Verfahren.lean`, `SbgOBG/Verfahren.lean`, `SbgOBG/Ensembleschutz.lean`, `TirOBG/Verfahren.lean`,
`Ortsbild/Fristablauf.lean`, `Fragen/OrtsbildVerfahren.lean` und die geänderten Köpfe der drei `Bewilligung`-Module.

## Prüfumfang

* Zuerst Gesetzestext, Fragentexte und Signaturen gelesen, dann mit dem Modell verglichen; das erste Review erst danach.
* Geltungsbeginn: die Daten in den Köpfen mit dem Inkrafttretensdatum der RIS-Dokumente verglichen (K-OBG 1. 4. 2014, Salzburg
  1. 8. 2025, SOG 2021 7. 7. 2026; die übrigen Fassungen sind älter). Keine Abweichung. Die Kundmachungstage wurden nicht nachgeprüft.
* Die Gegenbeispiele unter 2.1 bis 2.3, 3.2 bis 3.4 und 4.3 mit `#eval` nachgerechnet.
* Erneut gelesen: K-OBG §§ 1, 11, 13; Salzburg §§ 13, 14, 19; dazu die Anlage zum K-OBG (siehe 3.3).
* Rechtsprechung: Abfrage `OrtsbildschutzG Slbg 1999 §8` (Vwgh) wiederholt, 3 Treffer wie im Modul.

**Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 4, Klasse 4: 4.**

## Klasse 2: Sachliche Widersprüche

**2.1 Fristbeginn vor 2000 wird still falsch gerechnet**
`Ortsbild/Fristablauf.lean`, `versaeumt`; `SbgOBG.Verfahren.rechteErloschen`; `TirOBG.Verfahren.auftragBeiAusfuehrung` und
`auftragNachAusfuehrung`.
`versaeumt` prüft nur `heute` und `gehandeltAm` auf Jahre vor 2000, nicht das Fristende, das der Aufrufer aus einem früheren Datum
gerechnet hat. Die drei Funktionen prüfen als Stichtag nur `heute`. Gegenbeispiele:
`rechteErloschen (some ⟨1999,6,1⟩) (some ⟨2000,3,1⟩) ⟨2027,1,1⟩ = some .nein`, obwohl die Frist im Juli 1999 ablief;
`auftragBeiAusfuehrung ⟨2027,1,1⟩ true (some ⟨1999,6,1⟩) (some ⟨2000,3,1⟩) false = some .abwarten` statt `beseitigen`.
Praktisch selten, aber der Docstring von `versaeumt` verspricht für Daten vor 2000 `offen`.
Vorschlag: in den drei Aufrufern bei Jahr vor 2000 von `zugestellt`, `untersagtAm` bzw. `fristBis` `offen` zurückgeben (oder
`versaeumt` den Fristbeginn mitgeben); je ein Beispiel.

**2.2 § 19 SOG 2021: andere Maßnahmen an charakteristischen Gebäuden in der Zone ohne § 7**
`TirOBG/Verfahren.lean`, `erteilenZone`, `Zonenvorhaben.sonstiges`.
Nach § 17 Abs 2 gelten für charakteristische Gebäude in Schutz- und Ensembleschutzzonen auch die §§ 4 bis 9. Ein Fenstertausch
(§ 17 Abs 1 lit d) fällt unter `sonstiges`; dort wird `gebaeude` nicht gelesen:
`erteilenZone ⟨2027,1,4⟩ .sonstiges false .nein .nein .nein .nein = some .ja`, auch wenn die prägende Wirkung des Gebäudes nicht
erhalten bleibt (§ 7 Abs 1 lit c).
Vorschlag: eigener Konstruktor für die andere Maßnahme an einem charakteristischen Gebäude, der `gebaeude` (lit c) verlangt; Beispiel.

**2.3 § 10 Abs 2 Salzburg: fehlende Beilagen sind als Abweisung geführt**
`SbgOBG/Verfahren.lean`, `einzelbewilligungErteilbar`.
Fehlt Lageplan, Ansicht oder Zustimmungserklärung, lautet die Antwort `nein`. Der Text sagt nur, dass diese Unterlagen dem Ansuchen
„anzuschließen“ sind, ohne Rechtsfolge. Nach der Regel in `AGENTS.md` ist eine solche Ordnungsvorschrift kein Ausschlussgrund (zunächst
Verbesserung).
Vorschlag: `nein` nur bei festgestellter Störung; fehlende Unterlagen ergeben `offen`; Docstring und Beispiele anpassen.

## Klasse 3: Unvollständig oder überzogen

**3.1 § 23 Abs 3 SOG 2021 fehlt**
`TirOBG/Verfahren.lean`, `auftragBeiAusfuehrung`, `auftragNachAusfuehrung`, `beseitigungsauftragNachErloeschen`.
Ist eine Baubewilligung oder Straßenbaubewilligung erforderlich, gelten an Stelle des § 21 Abs 2 und 3 und des § 24 die baurechtlichen
bzw. straßenrechtlichen Vorschriften. Keine der drei Funktionen hat diese Voraussetzung, und der Kopf nennt sie nicht.
Vorschlag: Eingabe `imBauverfahren` mit Ergebnis `nichtGeregelt` bzw. `none`, oder die Annahme in den drei Docstrings und im Kopf.

**3.2 § 20 SOG 2021 beim Abbruch nicht berücksichtigt**
`TirOBG/Verfahren.lean`, `abbruchZone`.
§ 19 gilt in Ensembleschutzzonen mit der zusätzlichen Voraussetzung der Sichtbeziehungen und Raumwirkungen (§ 20), auch für den Abbruch
nach Abs 2. Die Funktion hat dafür keine Eingabe; der Kopf nennt die Lücke nicht.
Vorschlag: wie in `erteilenZone` die Eingaben `ensembleschutzzone` und `sichtbeziehungenGewahrt`.

**3.3 Anlage zum K-OBG: nicht alle Übergangsbestimmungen sind abgelaufene Fiktionen**
`KtnOBG/Verfahren.lean`, `heckenhoeheFestzulegen`; Kopf von `KtnOBG/Bewilligung.lean`, „Nicht modelliert“.
Art II LGBl. Nr. 15/1990 (Anlage Abs 2) verpflichtet den Bürgermeister ohne Befristung, auch für **lebende** Einfriedungen, die vor dem
Inkrafttreten angezeigt und nicht untersagt wurden und eine störende Höhe erreicht haben, eine Höhe festzulegen, und wendet § 9 Abs 7 auf
früher angelegte Hecken an. `heckenhoeheFestzulegen ⟨2027,1,4⟩ false true .ja = some .nein` übergeht den ersten Fall.
Vorschlag: im Docstring „nach § 9 Abs 7“ und die Altfälle ausdrücklich ausnehmen; im Kopf die Bestimmung als fortgeltend und nicht
modelliert führen.

**3.4 `baubewilligungNoetig`: `false` sagt mehr als § 31 Abs 1**
`SbgOBG/Ensembleschutz.lean`.
`baubewilligungNoetig ⟨2027,1,4⟩ true false false = some false` liest sich als „keine Baubewilligung nötig“. § 31 Abs 1 verlangt für die
genannten Fälle „jedenfalls“ eine Bewilligung und sagt über andere nichts; das Baupolizeigesetz kann sie verlangen.
Vorschlag: `none` statt `some false`, oder Name und Docstring auf „jedenfalls nach § 31 Abs 1“ beschränken.

## Klasse 4: Kleinere Unschärfen

* **4.1** Veraltete Angaben: Der Docstring von `SbgOBG.Bewilligung.zuUntersagen` nennt § 34 Abs 2 noch „nicht modelliert“
  (jetzt `ankuendigungZuUntersagen`); der Kopf von `KtnOBG/Bewilligung.lean`, „Rechtsprechung“, nennt § 10 „nicht modelliert“.
* **4.2** `TirOBG.Verfahren.Art`: Der Docstring nennt `anlageAlternativlos`; die Eingabe heißt `keineAlternative`.
* **4.3** `SbgOBG.Verfahren.entfernenDarf`: § 9 Abs 3 nennt nur „Ankündigungen“. `ausgenommenZ2356 := true` sperrt auch bei
  `anlageOhneBewilligung` (`some .nein`). Vorschlag: dort `offen` oder das Feld auf Ankündigungen beschränken.
* **4.4** `KtnOBG.Verfahren.Massnahme.verkaufsstand`: § 5 Abs 1 lit i nimmt auch „marktähnliche Veranstaltungen“ aus; im Docstring nennen.

## Hinweis zum ersten Review

Dessen Erledigung 4.8 ist nicht vollständig (siehe 4.1).

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 2.1 | `rechteErloschen`, `auftragBeiAusfuehrung` und `auftragNachAusfuehrung` antworten bei einem Fristbeginn oder Fristende vor 2000 mit `offen`; Beispiel zu `rechteErloschen`. |
| 2.2 | Neuer Konstruktor `Zonenvorhaben.andereMassnahmeCharakteristisch`, der `gebaeude` verlangt; Beispiel. |
| 2.3 | `einzelbewilligungErteilbar` hängt nur noch an der Störung (`nein` oder `offen`); die Beilagen sind kein Ausschlussgrund. |
| 3.1 | Annahme (kein Bau- oder Straßenbauverfahren, § 23 Abs 3) in den Docstrings der drei Funktionen. |
| 3.2 | `abbruchZone` prüft in der Ensembleschutzzone die Sichtbeziehungen (§ 20). |
| 3.3 | Köpfe und Docstring nennen die unbefristet geltende Fiktion für alte lebende Einfriedungen. |
| 3.4 | `baubewilligungNoetig` gibt `none` statt `some false`. |
| 4.1 | Veraltete Verweise in den beiden Köpfen berichtigt. |
| 4.2 | Docstring von `Art` nennt die richtige Eingabe. |
| 4.3 | `entfernenDarf` für eine Anlage ohne Bewilligung mit Ausnahme: `offen`. |
| 4.4 | „marktähnliche Veranstaltungen“ ergänzt. |

## Nachtrag: Endkontrolle

Die Korrekturen aus diesem Review und die Definitionen zu Salzburg und Tirol mit den Gesetzestexten verglichen: kein Fund der
Klasse 1 oder 2. Fragen in die Form ‚Frage/Antwort‘ gebracht; die Frage zu 12 kW rechnet jetzt mit einer Anlage und einem
Anschluss von 12 kW; ‚Nicht modelliert‘ in `TirOBG/Verfahren.lean` um § 21 Abs 1 und § 24 Abs 2 Satz 3 ergänzt.
