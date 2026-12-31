# Nacharbeit MarkSchG Paket 4 (§§ 62 bis 83)

Zum Review `2026-12-31-mschg-marken-4-review.md`. Inoffiziell, keine Rechtsauskunft.

## Punkte

| Punkt | Stand | Was |
|---|---|---|
| K1-1 | behoben | Heilung in `satzungsLoeschungNach33` (§§ 66, 66a Abs 2 Satz 2); bei Abs 1 Z 1 nie, Z 2 und 3 höchstens offen (RL Art 35, 36 gelesen); Beispiele je Grund |
| K1-2 | behoben | `loeschungsFassung` (Antragstag, Registrierungstag, Stütze) ersetzt `loeschungsFassung1999/2019`; §§ 75, 77e Abs 2 und 3, 77f Abs 1 und 2; § 66 gegen vor 2019 registrierte Marken nach dem 14. 1. 2019 offen; Grenztage geprüft; `marke_uebergang_paragraf66_offen` verbindet mit `kollektivLoeschung` |
| K1-3 | behoben | alle Funktionen zu § 68f verlangen eine Handlung nach Abs 1 (`handlungNachAbs1`: geschäftlicher Verkehr und Verstoß); Satz `marke_herkunft_nur_im_geschaeftlichen_verkehr` |
| K1-4 | behoben | Ausnahme nur bei `vertretenImInland`; sonst offen |
| K2-1 | behoben | Erzeugnisart auch im Zivilrecht, Wein und Spirituosen offen |
| K2-2 | behoben | verlängertes Ende am freien Tag verschiebt (Art 5 EuFrÜb; Art 1 Abs 1 lit a erfasst von Behörden gesetzte Fristen); Fristbeginn: Zustellung (Lesart) |
| K2-3 | behoben | `rekurs` über `Verfahren.rechtsmittelRechtzeitig` (Einbringen); vor der Veröffentlichung offen; Abweisung ohne Veröffentlichung im Docstring |
| K2-4 | behoben | Eingabe `paragraf23aErfuellt` |
| K2-5 | behoben | Fristenzeile: nur gegen Anträge aus anderen Mitgliedstaaten |
| K2-6 | behoben | Frage nennt die Vertretung und den Kreis der Berechtigten |
| K2-7, K3-2 | behoben | Funktionen zu § 26 PAG (605, 208, 156, Rückerstattung), Zeile auf „Beträge“; 219 und 355 an vorhandene Funktionen gebunden; Folge der Nichtzahlung: § 26 sagt nichts; § 2 Z 11 unter Spannungen |
| K2-8 | behoben | Art 90 Abs 1 und 2, Art 91 lit c, Art 97 im Kopf |
| K2-9 | behoben | die zwölf Schlüssel am Datumshelfer sind `@nicht-modelliert` mit Grund |
| K2-10 | behoben | Eingaben Frist (§ 32 Abs 2 oder § 58), Grundlage und bereits eingetretene Verjährung |
| K3-1 | behoben | Fristenzeile für den Rekurs |
| K3-3 | behoben | PAV §§ 34a, 34b und Kundmachung §§ 8a, 8b gelesen; in Kopf, Zeilen, Antwort. Die Promulgationsklausel der PAV nennt § 68 Abs 2 MSchG nicht |
| K3-4 | behoben | Art 24 Abs 1 „nur diese“: nein; bei früheren Anträgen offen (Eingang bei der Kommission unbekannt) |
| K3-5 | behoben | Klagebeitritt unter Spannungen (RL Art 34 Abs 1 mit Art 25 Abs 4), nicht gerechnet |
| K4-1 | behoben | OGH: die Individualmarke lässt sich nicht in eine Verbandsmarke umschreiben |
| K4-2 | behoben | Antwort nennt berechtigtes Interesse, Niederlassung und Gebühr |
| K4-3 | behoben | Befund auf das Markenschutzgesetz beschränkt |
| K4-4 | behoben | Antwort nennt Verlangen der Verfolgung und die Spezifikation |
| K4-5 | behoben | § 64 seit 14. 1. 2019 |
| K4-6 | behoben | Docstring: Satzung gemäß § 63 bzw. § 63a |
| K4-7 | behoben | die Aussage „keine Abweichung“ betraf nur Daten; K1-2 siehe oben. `CORRECTIONS.md` braucht keinen Eintrag: kein Ergebnis auf `main` hat sich geändert |
| E1 | behoben | `satzungsLoeschungNach33` rechnet jetzt |
| E2, E3 | behoben | beide Fragen neu; „gewerbsmäßig“ nach VwGH 2010/06/0207 (zur Winkelschreiberei nach dem EGVG, § 1 Abs 2 GewO) |
| E4 | behoben | siehe Gelesenes |
| E5 | behoben | Leerzeichen, „§ 53“ |
| E6 | nicht behoben | die drei `Gericht`-Typen bleiben; Zusammenlegen verlangt Umbau der Pakete 3 und 4 (Ergebnisse gleich) |
| E7 | behoben | drei Fragen ergänzt (Rekurs, Gütezeichen, Gebühr in der Einspruchsantwort) |
| E8 | behoben | VO (EU) 2017/1001 Art 39, 40, 139 bis 141, RL Art 25 bis 36 gelesen; Kundmachungstage 30. 12. 2004, 1. 8. 2017, 21. 12. 2018, 19. 5. 2023 stimmen mit den Grenzen überein |
| E9 | behoben | Tabelle unten |

## Verneinende und entwarnende Antworten

| Frage | Antwort | Merkmale am Normtext |
|---|---|---|
| Satzung | Nein | § 63 Abs 1 Z 1 bis 5: Vertretung, Bedingungen, Rechte und Pflichten; Abs 2 offener Beitritt |
| Gütezeichen selbst liefern | Nein | § 63a Abs 2: gewerbliche Tätigkeit mit Lieferung gewährleisteter Waren |
| Klage des Mitglieds | Nein | § 67 Abs 1: ohne Zustimmung und ohne Satzungsregel |
| „nach Art von“ | Nein | § 68f Abs 1 (Handlung im geschäftlichen Verkehr, Verstoß), § 68h Abs 1 Z 2 (Anspielung, ohne Ausnahme), Vorsatz; Wein offen |
| Einspruch nach zwei Monaten | Ja | Art 10 Abs 4 (Interesse, Sitz), § 68a Abs 1 Sätze 2 bis 4, § 26 Abs 4 PAG, § 34a PAV |
| Rekurs | Ja | § 68a Abs 7: Interesse, Sitz, zwei Monate; Abs 1 Satz 4 |
| Marken für andere | Nein | § 71 Abs 1: ohne Befugnis, gewerbsmäßig, Tätigkeit Z 1 bis 4; Abs 2 nur Vertretung |

Funktionen mit `besteht`, `ja` oder `ausgeschlossen`: alle gerechneten Voraussetzungen sind Eingaben; die übrigen (Berechtigung zum Einspruch, Höhe nach § 53, Ausschlussgründe der §§ 4 und 7, allgemeine Voraussetzungen der §§ 11 und 28) stehen im Docstring als nicht gerechnet.

## Gelesen

OGH 4 Ob 181/17x und 4 Ob 42/06i (Volltext), 4 Ob 168/20i (Teile der Begründung), 17 Ob 22/07w (Zuständigkeitsteil): keine neue Aussage zu §§ 62 bis 67. RS0066534 wurde gestrichen (nicht angewendet).

## Zweifel

* § 66 Abs 2 Satz 2 bei Z 2 und 3: offen statt nein.
* Satzungsgrund nach § 33 gegen vor 2019 registrierte Marken: offen (§ 77f Abs 2).
* § 1 gegen vor 1999 registrierte Marken nach dem 14. 1. 2019: offen.
* Start der Frist nach § 69b mit der Zustellung: Lesart.

## Prüfungen

Mutation der geänderten Definitionen (`-j 1`): ein gleichwertiger Überlebender (vertauschte Argumente eines „und“ in `herkunftInhaberBeseitigung`); der zweite Überlebende (`aenderungsantragMoeglich`) wird seither von zwei neuen Beispielen getötet. Vorprüfung: zwei Hinweise `uebersicht`, bewusst ohne Eintrag (`fuenfjahresfristBeginnAlt` ist Übergangsrecht für Marken vor 1999, `schonfristBeginn` bestand schon).

Nach der letzten Änderung: Module und Importeure mit `--wfail` gebaut; alle 69 Prüfungen ohne Lean gelaufen. Rot ist nur `zitate` mit einem Zitat in `TirGVBG/Wartefrist.lean` (Zwischenspeicher dieses Checkouts, Modul nicht angefasst). `stellen.py --streng` für `MarkSchG`: 429/429 Absätze, 782/782 Sätze, keine Fehler; `hinweise.py` ohne Befund.

## Ungeprüftes und nicht gelaufen

* Madrider Protokoll; eine Verordnung nach § 68 Abs 2 außer der PAV.
* Kein Gate, kein Vollbau, kein npm-Bau.

## Kontrolle danach

Änderungen am Normtext, an der PAV und an der Verordnung (EU) 2024/1143 gegengelesen. Kein Ergebnis der Funktionen geändert, vier Aussagen berichtigt:

* Zusammenfassung von höchstens fünf Seiten und Beilagenverzeichnis (§ 34a Abs 2 PAV) gehören zum Einspruch gegen ausländische Namen, also zu § 68b, nicht zu § 68a.
* Papier und elektronische Form verlangt § 34a Abs 1 PAV nur für Anträge; für Einsprüche ist beides jetzt ein Rat, keine Pflicht.
* Rekurs nach § 68a Abs 7 in der Fristenübersicht: Beginn ist nur die Veröffentlichung der Entscheidung, nicht die des Antrags.
* Abweisung: § 68a sieht keine elektronische Veröffentlichung vor; vorher stand, dass es sie nicht gibt.
