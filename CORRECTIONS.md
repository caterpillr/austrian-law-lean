# Korrekturen und Abgrenzungen (`CORRECTIONS.md`)

Diese Liste stellt ausgewählte inhaltliche Korrekturen an veröffentlichten Modellen, Befunden und Zitaten öffentlich
nebeneinander — alt gegen neu, mit Quelle und Commit — und grenzt sie gegen Hinweise ab, die sich bei der Prüfung am
Gesetzestext oder am Übergangsrecht als kein Modellfehler herausgestellt haben. Das vollständige Protokoll jedes
Reviews liegt in [`reviews/`](reviews/); die vollständige Änderungsgeschichte in `git log`.

Vorbild sind die öffentlichen Korrekturlisten von `lean-canadian-law` und `lean-hungarian-law` (siehe
[`site/verwandte.md`](site/verwandte.md)).

*Inoffiziell, keine Rechtsauskunft. Siehe [README.md](README.md).*

## Korrigierte Modellfehler und geschärfte Lesarten

| Datum | Modul / Norm | Vorher | Nachher | Quelle / Commit |
| --- | --- | --- | --- | --- |
| 11. 12. 2026 | Kernlogik-Altlasten (AP 209c, Gruppen 1 bis 3): `Pruefungen/Arbeitsvertragscheck`, `AVRAG/Konkurrenzklausel` (§ 36 AngG), `StGB/FahrlaessigeToetung` (§ 81), `ArbVG/Kuendigungsanfechtung` (§ 105), `KSchG/Heimvertrag`, `VGG/Behelfe`, `WEG/Aenderung` (§ 16), `ABGB/Fund`, `ABGB/VerjaehrungHemmung` (§ 1497), `PRG/Begriff`, `PRG/Gewaehrleistung`, `PatVG/Patientenverfuegung`, `BAO/Saeumnis` (§ 217 Abs 7), `StudFG/Studienwechsel`, `UGB/Maengelruege` (§ 377), `UWG/Geschaeftspraktik` | Unbestimmte Rechtsbegriffe (grobe Fahrlässigkeit, Unzumutbarkeit, wichtiges Interesse, grobes Verschulden u. a.) standen als `Bool := false`; eine offene Wertung wirkte still wie „nein“. | 21 Felder als `Wertung` mit Voreinstellung `offen`, ehrliche Offen-Ausgänge der Ergebnistypen, Monotonie und `_wie_bisher`-Sätze; bei bisher entschiedenen Eingaben identisches Verhalten (über 1,6 Mio. verglichene Kombinationen, 0 Abweichungen); Bestand an `Bool`-Voreinstellungen 1529 → 1508. | Issue #793, AP 209c (`ba5d8a8`, `2a9a13f`, `b8122f9`) |
| 11. 12. 2026 | `DSG/Beschraenkung.lean` (§ 1 Abs 2 DSG) | `Lage.istBeschraenkung : Bool` behandelte offene Zustimmung wie fehlende Zustimmung; bei Verfeinerung auf `ja` kippte `verletzt` auf `keinEingriff` (Monotonie-Bruch). | Dreiwertige `Lage.istBeschraenkung : Wertung` und eigener Ausgang `Ergebnis.offenBeschraenkung`; Monotonie bewiesen, Exaktheit für `istBeschraenkung` und den Ausgang `offenBeschraenkung`. | Issue #752, AP 208 (`840ae7b`), AP 209b (`5b0f26b`) |
| 11. 12. 2026 | `KMG/Prospektpflicht.lean` (§ 12 Abs 3 KMG, Art 1 Abs 4 Prospekt-VO) | Ausgewiesene Lücke (pauschal `prospektAnlageD` ohne Ausnahme nach Art 1 Abs 4 VO); danach vermischte `befreitNachVO` Tat- und Rechtsfrage (`offen` verdrängte feststehenden Ausschluss). | Eigene Wertung für die VO-Befreiung, Tat- und Rechtsfrage getrennt: feststehender Tatbestandsausschluss schlägt `offen`. | Issues #144, #780, AP 206 (`2272329`), AP 208 (`840ae7b`) |
| 11. 12. 2026 | `IFG/Geheimhaltung.lean` (§ 6 Abs 1 IFG) | Abwägung und Verhältnismäßigkeit (`Z7.ueberwiegt`, `erforderlichUndVerhaeltnismaessig`) als `Bool := false`. | Umstellung auf `Wertung := .offen` mit `Monoton` und `Exakt` über `Grundlagen.WertungSchnittstelle`. | Issue #750, AP 208 (`840ae7b`), AP 209b (`5b0f26b`) |
| 11. 12. 2026 | `EMRK/Diskriminierung.lean` (Art 14 EMRK) | Sexuelle Orientierung und ethnische Herkunft im Maßstab zu vorsichtig eingestuft. | Strenger Maßstab ergänzt: für sexuelle Orientierung nach VfGH G230/2021 (EGMR-Originale dazu nicht gelesen), für ethnische Herkunft am HUDOC-Original verifiziert (EGMR Große Kammer 22. 12. 2009, Nr. 27996/06 und 34836/06, Rn 43/44; EGMR 13. 12. 2005, Nr. 55762/00, Rn 55/56). | Issues #606, #607, #781, AP 206 (`2272329`), AP 208 (`840ae7b`) |
| 11. 12. 2026 | `SchOG/Uebertritt.lean` (§ 40 Abs 2, 3 SchOG) | Das Modell rechnete allein mit der Note, ohne das Leistungsniveau („Standard AHS“ vs. „Standard“) als eigene Wertung abzubilden; die abweichende Verwaltungspraxis fehlte. | Leistungsniveau als Wertung (`offen` bei abweichender Lesart zwischen Wortlaut/Materialien und BMBWF-Informationsblatt). | Issue #189, AP 206 (`2272329`), `reviews/2026-12-11-korrekturen-pruefung.md` |
| 11. 12. 2026 | `site/build.py` / Modulköpfe (`## Spannungen`) | Acht Einträge verwendeten nicht normierte Art-Schlüssel; fünf Einträge ohne Rechtsprechung standen unter „Spannungen“. | Art-Schlüssel bereinigt, Warnung in `site/build.py` ergänzt, Einträge ohne Rechtsprechung nach „Annahmen“ verschoben. | Issues #655, #783, AP 206 (`2272329`), `e016840` |
| 11. 12. 2026 | `TNG/Ruecktritt.lean`, `Fragen/Teilzeitnutzung.lean` (Fristende an einem freien Tag) | Kopf, Docstrings von `TNG.Ruecktritt.moeglichFrei` und `TNG.Ruecktritt.spaetestesEndeNach` und eine Antwort begründeten Samstag und Karfreitag mit dem Fristenablauf-Hemmungsgesetz (BGBl. Nr. 37/1961), als gälte es noch. | Das Gesetz ist nach BGBl. I Nr. 100/2011 Art 8 mit Ablauf des 31. 12. 2011 aufgehoben; die Tage stehen jetzt über Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen (mit dem notifizierten Karfreitag). Das Modell rechnet unverändert (dieselben Tage, Ergebnis weiterhin offen). | Nachtrag zu PR #739, `reviews/2026-12-11-tng-mutanten-fristlage-pr.md` |
| 10. 12. 2026 | `LMSVG/Strafrahmen.lean` (§ 1 Abs 2 VStG) | Maßgeblicher Stichtag war nur die verwaltungsbehördliche Entscheidung in 1. Instanz (Rechtslage vor BGBl. I Nr. 33/2013). | Bei Beschwerde zählt der Tag der Entscheidung des Verwaltungsgerichts (VwGH Ra 2019/11/0017; verstärkter Senat Ra 2021/03/0328); Gegenlinie als Spannung dokumentiert. | Issue #247, PR #301 von `mnoebauer` (`188d52d`) |
| 10. 12. 2026 | `KSchG/Ruecktritt.lean` (§ 3 Abs 1 KSchG) | „Zwölf Monate und 14 Tage“ rechnete still zuerst die Monate, dann die Tage, ohne die Reihenfolge als Lesart auszuweisen. | Beide Lesarten im Modell; bewiesen, dass je nach Schaltjahr keine immer die längere ist (`keine_lesart_immer_laenger`). | Eigene Prüfung; parallel von Offenes Recht unabhängig gemeldet (Befund 1) (`d7ffd46`, `3ffb248`) |
| 09. 12. 2026 | `EheG/Aufteilung.lean`, `EheG/Scheidung.lean` (§§ 95, 57 EheG); `EPG/Unterhalt.lean` (Docstring) | Monatsfristen mit `≤` (fast einen Monat zu lang); Prosa „senken nie“ zu einem Satz, der „erhöhen nie“ beweist (`betrag_monoton_in_einkuenften`). | `<` mit Zählung ohne Tag gleicher Benennung; Docstring in `EPG/Unterhalt.lean` korrigiert. | Review AP 162 (`544f978`), Issues #165 bis #167 |

## Geprüfte Hinweise, die kein Modellfehler waren (Abgrenzung)

Nicht jeder gemeldete „Fehler“ ist ein Defekt im Modell — oft zeigt die Nachprüfung am Gesetzestext, am
Übergangsrecht oder an den Beweis-Invarianten, dass der Befund eine bewusste Abgrenzung ist:

* **`EPG/Nichtigkeit.lean` (§ 19 Abs 2 Z 4 EPG, Issue #166):** Der Verweis auf „§ 5 Abs. 1 Z 3“ geht seit dem
  EPaRÄG 2025 (1. 8. 2025) im geltenden Wortlaut ins Leere, weil § 5 Abs 1 nur noch Z 1 und Z 2 hat. Nach der
  Übergangsbestimmung § 45 Abs 5 Z 2 EPG gilt für vor dem 1. 8. 2025 begründete Partnerschaften jedoch die alte Fassung
  mit Z 3 weiter. Im Modell ist dies als Spannung (Art: Novelle) samt Materialien (RV 97 BlgNR XXVIII. GP) dokumentiert;
  die Teilfrage Adoption bleibt als offene Auslegungsfrage markiert (`reviews/2026-12-11-korrekturen-pruefung.md`).
* **`StGB/FahrlaessigeToetung.lean` (§ 81 Abs 1 vs. Abs 2 StGB, Issue #803):** Bei feststehendem Rausch-Fall (§ 81 Abs 2)
  und offener grober Fahrlässigkeit (§ 81 Abs 1) haben beide Tatbestände denselben Strafrahmen (bis zu drei Jahre), das
  Modell belässt aber `strafdrohung = none`. Bewusst so belassen: `Ergebnis` trägt die Norm (nach Definition von
  `Ergebnis.strafdrohung` gibt es genau bei `.norm _` eine Strafdrohung), und für die Diversion (§ 198 Abs 2 Z 2 StPO,
  „keine schwere Schuld“) sowie den Schuldspruch macht die Unterscheidung zwischen Abs 1 und Abs 2 einen Unterschied.
