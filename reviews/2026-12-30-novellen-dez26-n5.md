# Novellen Dezember 2026, Paket N5 (UGB, BAO § 125, KStG § 7, UStG)

Stand 30. Dezember 2026. Grundlage: Hashvergleich der Gesamtfassungen, neuer Text im RIS, Kundmachungen BGBl. I Nr. 6/2026
(Nachhaltigkeitsberichtsgesetz), Nr. 129/2026 (Abgabenänderungsgesetz 2026) und Nr. 130/2026; Materialien 745 BlgNR XXVIII. GP.

## Änderungen

| Gesetz | Stelle | gilt ab | was sich ändert | was angepasst wurde |
|---|---|---|---|---|
| UGB | § 189 Abs 1 Z 3, Abs 2 Z 2, § 906 Abs 58 | Geschäftsjahre ab 1. 1. 2027 | Schwelle 1 000 000 statt 700 000 Euro, Überschreitung 500 000 statt 300 000 Euro; die Jahre davor zählen an den neuen Werten | `UGB.Rechnungslegung` (Beginn des Geschäftsjahres als Eingabe, Entfall, Gegenlesart; `pflicht` ist dreiwertig), `FirmenbuchFuehrung.gesbrEintragung`, `EStG.Gewinnermittlung`, Fall `Nebenberuflich`, Fragen `frage_bilanzieren` und `frage_bilanzieren_ab_2027`, Beträge-Seite, Befund, Änderungstest |
| BAO | § 125 Abs 1, § 323 Abs 93 | Anwendung ab Kalenderjahr 2027 | Grenze 1 000 000 Euro; für die Umsätze 2025 und 2026 schon die neue Grenze | `BAO.Pflichten120` (Anwendungsjahr und Umsatzjahr als Eingaben, Unklares `none`), Frage zum Hof, Änderungstest |
| UGB | § 198 Abs 7, § 211 Abs 1 Satz 2, § 908 Abs 11 | Geschäftsjahre nach dem 31. 12. 2026 | Disagio nicht mehr abgegrenzt; wesentlicher Finanzierungsaufwand im Erfüllungsbetrag | `BilanzAnsatzInhalt.disagio`, `PassivpostenWertansaetze.aufwandUeberLaufzeit`, Änderungstests |
| KStG | § 7 Abs 3, § 26c Z 104 | Veranlagung 2027 (Umsätze 2025 und 2026 zählen) | Umsatzschwelle für Betriebe gewerblicher Art 1 000 000 statt 700 000 Euro | nur Modulkopf; im Modell wird die Schwelle nicht gerechnet |
| UStG | § 7 Abs 1 Z 3 lit c | Lieferungen ab 1. 1. 2027 | Gepäckausfuhr erst über 100 statt 75 Euro | `UStG.Ausfuhr` (nach dem Tag der Lieferung), Änderungstest |
| UStG | § 3 Abs 3a Z 2 | Umsätze ab 1. 1. 2027 | „Abnehmer gemäß Art. 3 Abs. 4“ statt „Nichtunternehmer“ | `UStG.Lieferung.schnittstelleZ2Greift` (Tag und beide Eigenschaften als Eingaben), Änderungstest |
| UStG | § 25b Abs 1 Z 1 | ab 1. 1. 2027 | Kleinunternehmer mit Befreiung sind ausgenommen | Zitat im Modulkopf; der Personenkreis ist nicht modelliert |
| UStG | Art 3 Abs 6 | ab 1. 1. 2027 | Sonderregelung gilt als Verzicht | Modulkopf; nicht modelliert |
| UStG | § 21 Abs 11 | Fassung ab 1. 1. 2027 | Satz zur elektronischen Zustellung entfällt | Modulköpfe |
| UStG | § 28 Abs 71 und 72 | schon in der Fassung | Übergangsvorschriften | für die Daten oben verwendet |
| UStG | § 26 Abs 3 Z 2 | ab 1. 1. 2027 | Bescheid bei Verdacht eines Finanzvergehens | war schon eingearbeitet |

Die künftigen Fassungen stehen in `stand/` als „bekannt“; § 28 und Anlage 1 UStG sind seit der Nacharbeit die geltenden Fassungen.

Die Beträge-Seite hat einen neuen Abschnitt „Selbständige und kleine Betriebe“; in `verify/test_uebersicht_betraege.py`
sind dafür die leere Stammtabelle und die Prüfsumme des Fließtexts nachgezogen.

## Offenes

* **BAO in der RIS-Gesamtfassung:** § 125 und § 323 zeigten am 30. 12. 2026 die Änderung aus BGBl. I Nr. 129/2026 noch nicht.
  Modelliert ist die Kundmachung. Beim nächsten Standabgleich prüfen.
* **BAO, Umsatz 2024:** § 323 Abs 93 nennt nur 2025 und 2026. Hängt das Ergebnis davon ab, welche Grenze für 2024 gilt
  oder ob die Pflicht schon vor 2020 bestand, ist es `none`.
* **UGB, Übergang:** Wo die Neuberechnung (§ 906 Abs 58 Satz 2) und die Fortschreibung der alten Pflicht
  auseinandergehen (nur möglich, wenn kein Jahr ab 1 500 000 Euro und höchstens eines von 2025 und 2026 über einer Million
  liegt), ist `pflicht` `none`.
* **§ 211 neu:** Für den neuen Satz 2 fehlt ein Stellen-Tag, weil die Tags die geltende Fassung zählen; ab 2027
  verschiebt sich dort die Satznummer. Beim Stichtag nachziehen.
* **Nicht in diesem Paket:** UStG Art 1a Abs 1, Art 25a Abs 1a (neu), § 6 Abs 1 Z 19 (Verweis auf das MTD-Gesetz),
  die Meldung zu den Anlagen 2 und 3 im Hashvergleich; KStG § 6a (ab 2028) und § 9 Abs 3;
  die übrige BAO und das EStG.

## Prüfungen

* Stand nach der Nacharbeit: Vollbau mit `--wfail` erfolgreich; `verify/check_sources.sh` Exitcode 0; Übersichtstests
  (`verify/test_uebersicht*.py`, einzeln) bestanden; `verify/zitate_gate.py`, `verify/hash_gate.py` und `verify/kernlogik.py`
  ohne Fehler; `tools/hinweise.py --nur-fehler` 0 Fehler.
* `tools/stellen.py`: 0 Fehler. `--streng` für `UGB.Rechnungslegung` und `Fragen.Gewerbe`: nichts zu prüfen (keine Stellen-Tags).
* `tools/zitate.py`: die nicht gefundenen Zitate in `Aenderungen`, `EStG.Gewinnermittlung` und `UGB.Rechnungslegung`
  (§ 221) standen schon vorher dort.
* `tools/vorpruefung.py`: `Fragen.Gewerbe.frage_maengelruege` hat mehr als fünf Sätze (nicht Teil des Pakets).
* Mutationstests der geänderten Funktionen: Ergebnisse in den Modulköpfen.

## Nacharbeit

Funde aus `2026-12-30-novellen-dez26-n5-review.md`, am Normtext (RIS, Fassung 2. 1. 2027) nachgelesen; alle zutreffend.

* **K1-1, K2-3:** Beträge-Seite, Befund und `Art.ausgenommenNachAbs4` nennen jetzt die Rückausnahme des § 189 Abs 4 UGB
  für Personengesellschaften nach Abs 1 Z 2 und beschränken die Umsatzregel auf Abs 1 Z 3.
* **K2-1, K2-2:** `UGB.Rechnungslegung.pflicht` liefert `Option Bool`; `pflichtFortgeschrieben` rechnet beliebig viele neue
  Geschäftsjahre. 1,5 Millionen Euro im Jahr 2026 heißt pflichtig 2027 (Abs 2 Z 2). Allein im Jahr 2025 ebenfalls: die
  Pflicht entsteht dann schon nach altem Recht für 2026, die Neuberechnung ergibt dasselbe, und der Entfall braucht zwei
  Jahre ohne Überschreitung (`uebergang_2027_sicher`). Ob nur eines der beiden Jahre zwischen 1 und 1,5 Millionen offen
  bleibt, hängt von den Jahren davor ab; die Texte sagen „kann offen sein“.
* **K3-1:** § 5 Abs 2 EStG: Antrag eines Steuerpflichtigen mit Gewerbebetrieb für das Jahr, in dem das erste Wirtschaftsjahr
  ohne Pflicht endet; bindet bis zum Widerruf. Die Antwort nennt ihn samt Folge ohne Antrag (EStR 2000 Rz 430c, im
  Richtlinienregister). Keine Zeile auf der Fristen-Seite: Ein Antrag kann nach § 39 Abs 4 EStG nach Maßgabe der
  Verfahrensvorschriften auch nach erstmaliger Rechtskraft ausgeübt werden (so EStR Rz 430c); eine Ausschlussfrist steht
  nicht im Gesetz. Eine WKO-Broschüre (Mai 2025) sagt „nur bis zur Rechtskraft“; das Modell folgt ihr nicht.
* **K4:** Doppelzeile in `CORRECTIONS.md` zusammengezogen; Geschäftsjahre statt Kalenderjahre; Frage nennt die Rechtsform;
  Antwort zum Hof verständlicher und „höchstens eine Million“; Docstring zum Disagio eingeschränkt; `GewO.Feilbieten53`
  nennt die Fassung ab 2027; veraltete ZDG-Angabe ersetzt.

**Zusätzlich (heutige Gesamtfassung):** Die Gesamtfassung des UStG vom 30. 12. 2026 wurde geholt (UGB und KStG lagen
schon vor). Der Stichtag zu § 26 Abs 3 Z 2 steht jetzt wortgleich in § 28 Abs 71 (vorher zweiter Abs 70); `@key` und
Texte in `UStG.BinnenmarktUndEinfuhr` sind nachgezogen, die Funktion `konto` stimmt inhaltlich weiter. `stand/`: § 28 auf
`NOR40282579`. Dabei zeigte sich, dass auch Anlage 1 seit 29. 12. 2026 neu ist (`NOR40282580`, BGBl. I Nr. 129/2026: in
Z 13 lit e entfällt „und 1212 99 41“); `UStG.Anlagen`, `stand/` und `site/gesetze/UStG 1994.json` sind nachgezogen. Andere
Module nennen im Kopf noch die alte Nummer `NOR40279898` des § 28; die dort zitierten Absätze sind unverändert.
`tools/stellen.py` meldet aus anderen Gesetzen nichts Neues als Fehler.

## Nicht geprüft

* Keine neue Rechtsprechungs- oder Richtlinienabfrage zu den geänderten Stellen.
* Welches Gesetz den Satz in § 21 Abs 11 UStG streicht.
* Die Webseite wurde nicht gebaut, Links nicht im Bau geprüft.

## Gate

Volles Gate am 30. Dezember 2026 auf `c73b0b351` (gemeinsam mit PR #1572): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
