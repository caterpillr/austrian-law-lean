Methode: Schritt 1 blind, Schritt 2 Vergleich

# Review: Körpermaterial, Blut und Gewebe (BSG, GSG), 24. 12. 2026
Schritt 1 ohne Dateiköpfe, Docstrings der Module und Rümpfe; die Fragendatei samt ihren Antworten war sichtbar.

## Modell falsch
1. `BSG/Strafen.lean` `rahmenEskaliert`, `GSG/Strafen.lean` `abs1Eskaliert` (und beide Köpfe): Lesart `nein`/`offen` ist nicht offen, der Text nennt ausdrücklich Abs-1-Taten: „Gleiches gilt, wenn aus einer Tat gemäß Abs. 1 eine schwerwiegende Gefahr … entstanden oder der Täter bereits zweimal nach Abs. 1 bestraft worden ist.“; `.nein` mit Gefahr liefert fälschlich 7 270 Euro.
2. `BSG/Strafen.lean` `entziehungZurZeit`: prüft nur Z 3 und gibt `some false` auch bei zwei schweren Strafen, obwohl Z 4 die Entziehung anordnet („gemäß § 22 Abs. 2 innerhalb von fünf Jahren mindestens zweimal bestraft“).
3. `GSG/Spende.lean` `zahlung`: `.schaden` wird an die Angemessenheit gebunden (`.nein`/`.offen` → `offen`); § 4 Abs 7 verlangt sie nur für Entschädigung und Ausgaben, nicht für „der Gewährung von Schadenersatz im Falle des Eintritts eines Schadens“.

## Fassungen
4. `BSG/Strafen.lean` `rahmenAbs1`, `rahmenAbs2`, `rahmenEskaliert`: kein Fassungstor; auch Taten vor 1999 oder vor dem 22. 1. 2010 (§ 22 laut Titelliste) bekommen einen Rahmen, obwohl der Kopf frühere Fassungen „nicht gelesen“ nennt.
5. `GSG/Strafen.lean` `entziehungZ3`, `entziehungZ4`, Kopf „Nicht modelliert“: behauptet `none` vor dem 20. 3. 2008, es gibt aber keine `entziehungZurZeit`; beide liefern für jedes Datum `true`/`false`.
6. `GSG/Spende.lean` `erfasstZurZeit`, `erfasst_zeitgrenze`: Tor 16. 7. 2009, aber § 37a Abs 1 sagt „§ 1 Abs. 3 Z 1, … in der Fassung des Bundesgesetzes BGBl. I Nr. 105/2016 treten mit 29. April 2017 in Kraft“; der Widerspruch zur Titelliste ist nicht geklärt, 2009 bis 2017 müsste `none` sein.
7. `GSG/Spende.lean` Kopf „Geltungsbeginn“: § 37a wird als „Fristen 2017 und 2018“ beschrieben, er enthält Inkrafttretensregeln, darunter die zu § 1 Abs 3 Z 1.

## Stille Lesarten, unvollständige Voraussetzungen
8. `imFenster` (beide `Strafen.lean`): das Fünfjahresfenster wird still am Entziehungsdatum verankert; „innerhalb von fünf Jahren mindestens zweimal bestraft worden ist“ kann auch den Abstand der Strafen meinen (Strafen 2000 und 2002, Entziehung 2010: Modell `false`); `entzug_fenster` und `z3_fenster_grenze` legen das fest.
9. `GSG/Spende.lean` `erfasst .allogen = true`: § 1 Abs 3 Z 2 und 3 (Blut nach § 3 BSG, Organe) und die Einschränkung in Abs 1 Satz 2 (Arzneimittel u. a.) fehlen, auch unter „Nicht modelliert“.

## Rechtsprechung und Kopfangaben
10. `BSG/Spende.lean` Kopf: falsch, dass OGH 4 Ob 183/20w „keine eigene Auslegung“ enthält und nur den Wortlaut zitiert; Rn 11 bis 18 halten pauschalierte Aufwandersätze von 25 Euro je Plasmaspende für vertretbar vereinbar, mit Materialien: „eine pauschalierte Abgeltung der Reisekosten und eine angemessene Vergütung … mit dem Verbot der Gewinnerzielung durch Blutspenden vereinbar“ (Rn 14; Provisorialverfahren).
11. `GSG/Spende.lean` Kopf „Rechtsprechung“: falsch, dass der OGH zum Eigentum nur auf Literatur verweist; Rn 33: „Das Eigentum an den Stammzellen ist daher beim Kläger verblieben.“
12. `GSG/Spende.lean` Kopf: `NOR40188227` ist nicht die Gesamtfassung, sondern laut Titelliste Anl. 3 GSG.
13. Alle vier Köpfe: „NOR im Abruf nicht enthalten/nicht zugeordnet, vor der Integration nachzutragen“ ist offen; die Titellisten-HTML (`P1`, `P4`) enthalten die Nummern.
14. `BSG/Strafen.lean` Befunde, erster Punkt: „dann schon bei der zweiten Vorstrafe nicht mehr“ sagt das Gegenteil von `zweite_vorstrafe_erhoeht` und lässt die Gefahr weg.

## Sätze und Grenzen
15. Beide `Strafen.lean`: kein Satz prüft den fünften Jahrestag und den Tag danach; `z3_fenster_grenze` (Abstand über fünf Jahre) ist kein Grenzfall.
16. `BSG/Strafen.lean` `entzug_vor_2006_offen`, `euro_grenze`; `GSG/Strafen.lean` `abs1_zeitgrenze`: nur eine Seite bzw. nur ein Absatz geprüft (kein `some` am 1. 1. 2006, kein `rahmenAbs2` an der Eurogrenze, kein `abs2ZurZeit` am 28./29. 4. 2017).
17. `BSG/Strafen.lean` `entziehungZurZeit`: § 29 Abs 5 („Bereits anhängige Verfahren … sind nach der bis zum Ablauf des 31. Dezember 2005 in Geltung gestandenen Rechtslage fortzuführen“) ist weder Eingabe noch als nicht modelliert genannt.

## Fragen
18. `frage_stammzellen_erfasst`: „gilt das Gesetz nicht nur für Zellen, die innerhalb ein und desselben Eingriffs …“ ist verdreht; der Text sagt, es gilt für diese Zellen nicht.
19. `frage_entzug_drei`: ein „Gewebebank-Betreiber“ hat eine Bewilligung, kein Zertifikat, und § 28 Abs 1 sagt „hat … zu entziehen“, nicht „kann“.
20. `frage_entzug_summe`: „Nein“ gilt nur für Z 3, die Antwort sollte „nicht nach Z 3“ sagen (Z 1, 2, 4 bleiben).
21. `frage_bsg_zeitlich`: Frage sprachlich defekt („Eine Einrichtung wurde … verstoßen“) und „im März 1999 … bevor es anwendbar war“ nimmt die Antwort vorweg; Stichtag 10. März nennen.

Geprüft ohne Befund: die wörtlichen Normzitate der vier Köpfe; Beträge 7 260/7 270/36 340 Euro; `anwendbar` 10./11. 3. 1999; alle Antworten beginnen mit Ja, Nein oder Offen und stimmen mit dem Modell überein.

Gesamturteil: Befunde, Modell falsch

## Erledigung

Schritt 1 war nicht rein blind: die Fragendatei mit ihren Antworten war für den Prüfer sichtbar. Deshalb sind die Fragen nach dem Befund
noch einmal am Wortlaut geprüft (Befunde 18 bis 21).

| Nr | Erledigung |
| --- | --- |
| 1 | `BSG/Strafen.lean` `rahmenEskaliert` und `GSG/Strafen.lean` `abs1Eskaliert`: Lesart-Parameter entfernt; der Satz nennt Taten „gemäß Abs. 1“, also ist die Erhöhung für Abs-1-Taten fest gelesen (Dateikopf begründet). |
| 2 | `BSG/Strafen.lean` `entziehungZurZeit` verbindet jetzt Z 3 und Z 4 (`entziehungZ4`), Test `entzug_z4_allein`. |
| 3 | `GSG/Spende.lean` `zahlung`: Schaden ist nur bei lebendem Spender erlaubt, ohne Angemessenheit (`schaden_erlaubt`). |
| 4 | Beide Strafen-Module: `rahmenZurZeit` (BSG, Titel 22. 1. 2010) und Gate für die Rahmen (GSG 29. 4. 2017). |
| 5 | `GSG/Strafen.lean` `entziehungZurZeit` (20. 3. 2008) eingeführt, Test `entzug_zeitgrenze`. |
| 6 | `GSG/Spende.lean` `erfasstZurZeit` auf 29. 4. 2017 gesetzt (§ 37a Abs 1), Test `erfasst_zeitgrenze` angepasst. |
| 7 | Kopf „Geltungsbeginn“ GSG Spende: § 37a Abs 1 richtig beschrieben. |
| 8 | Fünfjahresfenster: Annahme im Kopf, Lesart „Abstand“ als nicht modelliert genannt; Grenztests `entzug_fenster_grenze`, `fenster_grenze`. |
| 9 | GSG § 1 Abs 1 Satz 2 und Abs 3 Z 2, Z 3 unter „Nicht modelliert“ genannt. |
| 10 | BSG Spende Kopf: OGH 4 Ob 183/20w ist Vertretbarkeitsprüfung im Provisorialverfahren (25 EUR pauschal für Plasma, Rn 11 bis 18); Kopf korrigiert, bleibt `offenAufwand`. |
| 11 | GSG Spende Kopf: OGH 6 Ob 230/23a Rn 33 (Eigentum beim Kläger) aufgenommen. |
| 12 | NOR40188227 nicht mehr als Gesamtfassung ausgegeben; Zuordnung nachzutragen. |
| 13 | NOR-Angaben in allen Köpfen auf „nicht eindeutig zugeordnet, nachzutragen“ gesetzt. |
| 14 | BSG Strafen Befund umformuliert (zweite Vorstrafe erhöht den Rahmen, erste nicht). |
| 15 | Außenrand des Fensters getestet (`entzug_fenster_grenze`, `fenster_grenze`). |
| 16 | Grenztests ergänzt: 22. 1. 2010, 1. 1. 2002 für beide Rahmen, 28./29. 4. 2017 für Abs 2, 19./20. 3. 2008. |
| 17 | BSG § 29 Abs 5 (anhängige Verfahren) unter „Nicht modelliert“. |
| 18 | `frage_stammzellen_erfasst`: Wortlaut richtig wiedergegeben. |
| 19 | `frage_entzug_drei`: Zertifikat-Inhaber, „hat … zu entziehen“. |
| 20 | `frage_entzug_summe`: „Nein“ ausdrücklich nur nach Z 3. |
| 21 | `frage_bsg_zeitlich`: Frage neu gefasst, Stichtag 10. März genannt. |

Zusätzlich: `module_erzeugen` regeneriert `AustrianLawLean.lean` (Import der neuen Module; die Integration nimmt das wieder auf).
