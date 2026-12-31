# Thema Q: Nacharbeit nach dem Review

Stand 30. Dezember 2026. Grundlage: [Review](2026-12-30-baum-q-review.md) (42 Punkte) und zwölf Ergänzungen (E1 bis E12).
Alle 42 Punkte und E1 bis E12 sind bearbeitet. Bei K4-12 ist der Vorschlag nicht übernommen, weil die Fundstelle besteht.

## Bilder

| Baum | vorher | jetzt |
|---|---|---|
| Veranstaltung | 8 | 8; jedes Länderbild beginnt mit der Frage „öffentlich?“ |
| Mängelrüge | 3 | 5 (Rügepflicht, Frist, Tiermangel, Vertrag und Verkäufer, Aufbewahren) |
| Bücher | 4 | 5 (Rechtsform, Umsatz 2027, frühere Jahre, Größe, Verein) |

Alle Bilder sind höchstens 800 pt breit. Jede Frage der Veranstaltungsbilder hat eine gezeichnete Antwort „unklar“.

## Punkte

### K1
* K1-1 behoben: Frage „Beginnt es im Jahr 2027?“, eigener Kasten für spätere Jahre, eigener Kasten „für 2027 nein, ab 2028 ja“ (`umsatz_ab_2028`).
* K1-2 behoben: öffentliches Interesse „unklar“ endet bei „Offen“.
* K1-3 behoben: Frage nach derselben Klasse an beiden Stichtagen, sonst Kasten nach § 221 Abs 4 Satz 1 (`klassen_zwei_stichtage`). Die Vorgabe „sonst bleibt die bisherige Klasse“ stimmt nicht, wenn beide Stichtage darüber oder beide darunter liegen; der Kasten nennt das.
* K1-4 behoben: erste Frage „Niederlassung im Ausland?“, Ergebnis „Offen“ mit Rat; im zweiten und vierten Bild nicht wiederholt, weil sie nur über das erste bzw. dritte erreicht werden.
* K1-5 behoben: Kasten nach § 379 Abs 2 mit § 373 Abs 3 und 5 (`verkaufen_benachrichtigung`).
* K1-6 behoben: je Land eine Frage mit dem Begriff des Landes (`nicht_oeffentlich_genau`).
* K1-7 behoben: „im Freien ohne gefährliche oder laute Anlagen“ (§ 13 Abs 2 lit c mit § 17 Abs 2 lit d S.VAG).
* K1-8 behoben: Oberösterreich Z 2 mit Gegenausnahme.
* K1-9 behoben: §§ 86, 64, 82 StVO.
* K1-10 behoben.

### K2
* K2-1 behoben: beide Antworten enden bei „Offen“.
* K2-2 behoben: „nur freier Beruf … für diesen Betrieb“.
* K2-3 behoben: verbotene Tage je Land auf der Seite, Hinweis in den „frei“-Kästen. Gelesen sind nur die Veranstaltungsgesetze.
* K2-4, K2-5, K2-6, K2-7, K2-9 behoben.
* K2-8 behoben: Kante „unklar“ an jeder Frage, bei Ausnahmen zum Weg „keine Ausnahme“.
* K2-10 behoben: RS0122080 so weit wiedergegeben, wie er reicht.
* K2-11, K2-12 behoben.
* K2-13 behoben: neue Funktion `StmkVAG.Anzeige.verfahrenMitDeckung`; mobil bewilligt oder im Gasthaus über 20.000 ist „offen“ (`deckung_und_verfahren`). `verfahrenMitStaette` stand nur auf diesem Zweig, daher kein Eintrag in `CORRECTIONS.md`.
* K2-14 behoben (mit E9).

### K3
* K3-1 behoben: § 221 Abs 4a unter „Nicht im Baum“.
* K3-2, K3-3, K3-4, K3-5, K3-6 behoben.

### K4
* K4-1 bis K4-7 behoben.
* K4-8 behoben auf der Seite: allgemeiner Rat oben, Folge der Verspätung bei NÖ, Steiermark, Kärnten, Salzburg, Tirol, Burgenland, Oberösterreich. Für Wien und Vorarlberg wird keine Folge behauptet (Wien nicht gelesen, Vorarlberg ohne Antragsfrist). In die Kästen kam nichts, sie wären zu lang.
* K4-9, K4-10, K4-11 behoben (Kästen „privat“ und „weiter“ verweisen auf Art 15 B-VG).
* K4-12 nicht übernommen: § 10 Abs 10 Bgld. Veranstaltungsgesetz sagt: „Der Veranstalter darf mit der Veranstaltung beginnen, wenn diese rechtzeitig angemeldet (Abs. 1) und nicht untersagt (§ 11) wurde.“ Die Fundstelle steht jetzt auf der Seite.

## Ergänzungen

* E1: Frage nach dem Kauf zur Gründung (§ 343 Abs 3 UGB) in Rüge und Aufbewahren (`ruege_gruendung`, Modell `UGB.GeschaefteAufbewahrung`).
* E2: Gasthaus-Betriebszeiten in Frage und Modell (`kleinTatsachenMitGasthaus`). „Erwartet oder gleichzeitig“ rechnet das Bild weiter streng mit beiden Zahlen (strittig, auf der Seite).
* E3, E4, E5 behoben. Die Genehmigungsfiktion des § 15 Abs 7 K-VAG gilt für alle lit des § 6 Abs 1; der Kasten rät zur Bestätigung.
* E6: Der Satz „Dies gilt jedoch nicht für …“ steht im RIS als Schlussteil nach der Aufzählung des § 13 Abs 2 S.VAG, nicht innerhalb von lit c. Er gilt daher für alle lit, wie im Modell. Frage mit Stätten nach § 17 Abs 2 lit b und genehmigten Besucherplätzen.
* E7: Es bleibt „Offen“. Nach § 906 Abs 58 UGB zählen die neuen Werte auch für frühere Beobachtungsjahre. War die Pflicht nach den alten Grenzen eingetreten, nach den neuen aber nie, und liegen 2025 und 2026 nicht beide darunter, ist offen, ob sie weiterläuft. Der Kasten sagt das.
* E8, E9, E10, E11 behoben.
* E12: Tabelle unten.

## Pflichttabelle: entwarnende, erlaubende und verneinende Kästen

| Kasten | Stelle | gefragt oder genannt | Rest |
|---|---|---|---|
| Rüge „gilt nicht“ (b-verbraucher) | § 343 Abs 1, § 377 Abs 1 UGB | Ausland, beiderseits unternehmensbezogen | Gründung eigener Kasten |
| Rüge b-gruendung | § 343 Abs 3 | Mensch, vor Aufnahme, zur Einrichtung | Rat: trotzdem melden |
| „keine Rüge nötig“ | § 378 | Ausland, Unternehmer, Gründung, Art der Sache, krasse Abweichung | Wertung |
| „nicht verloren“ | § 377 Abs 1, 4 | abgeschickt, rechtzeitig | Fristen der Gewährleistung genannt |
| Tiermangel | § 377 Abs 5, § 926 ABGB | Vermutungsfrist; Schritte im Kasten | |
| „kann sich nicht berufen“ | § 377 Abs 5 | Vorsatz oder grobe Fahrlässigkeit, beweisbar | |
| „keine Aufbewahrungspflicht“ | § 379 Abs 1 | Ausland, Unternehmer, Gründung, anderer Ort, Beanstandung | |
| Notverkauf | §§ 379 Abs 2, 373 | Verderb, Weg, befugter Unternehmer; Nachrichten im Kasten | |
| Bücher „ausgenommen“ | § 189 Abs 4 | nach Kapital- und GmbH-&-Co-Frage, „nur“ diese Tätigkeit | |
| „für 2027 nein“ (zwei Kästen) | § 189 Abs 1 Z 3, Abs 2, § 906 Abs 58 | Jahr, Übernahme, 1,5 Mio, zweimal 1 Mio, zweimal darunter, bisherige Pflicht | Teilbetriebsaufgabe nicht im Baum |
| Größe „Kleinst“, „Klein“ | § 221 Abs 1, 1a, 3, 4 | öffentliches Interesse, zwei Stichtage, Merkmale, Beteiligung | Abs 4a nicht im Baum |
| Verein „Einnahmen-Ausgaben“ | §§ 21, 22 Abs 1, 2 VerG | 3 Mio/Spenden, früher, 1 Mio, früher | § 22 Abs 3 auf der Seite |
| Veranstaltung „privat“ | Öffentlichkeitsbegriffe der neun Länder | private Räume, Geladene, kein Eintritt, Gewinn, Werbung, kein Teil eines Fests | enger als jedes Land |
| Gottesdienst, Versammlung | Ausnahmen der Länder | gesetzlich anerkannt, Kundgebung ohne Fest | |
| „nicht öffentlich“ (7 Länder) | je § 1 oder § 2 | Begriff des Landes in der Frage | nur Wien mit Modell verglichen |
| „Gesetz gilt nicht“ | Ausnahmekataloge | Liste auf der Seite | Zuordnung von Hand |
| Wien „keine Anmeldung, keine Anzeige“ | §§ 1, 2, 4, 5 | öffentlich, Ausnahme, Größe, feste Fälle, Anzeigefälle | `wien_wie_modell` |
| Steiermark „melden“ | §§ 2 Z 9, 7 | Stätte, mobil/Gasthaus, Größe, klein | `stmk_wie_modell` |
| Kärnten „frei“ | §§ 6, 7, 8 K-VAG | lit a bis g, i, j; verbotene Tage im Kasten | Zuordnung nicht modelliert |
| Salzburg „keine Anmeldung“ | § 13 Abs 2 | Gefahr, Ort, Personen, Zeiten, Ausschlüsse; Tage im Kasten | Verordnung der Gemeinde auf der Seite |
| Tirol „keine Anmeldung“ | § 4 Abs 2 | 1.000, Störung, Fall der Liste | |
| Vorarlberg „keine Anmeldung und keine Bewilligung“ | § 5 | Umherziehen, Art, Gefahr; Untersagung im Kasten | |

## Aufzählungen Punkt für Punkt (E12)

| Stelle | gefragt | nur genannt | fehlt, unter „Nicht im Baum“ |
|---|---|---|---|
| § 377 Abs 1 bis 5 | Unternehmer, Anzeige, Zeit, Absendung, Vorsatz, Vieh | jeder Mangel für sich (Abs 3) | |
| § 378 | krasse Abweichung | | |
| § 379 | Unternehmer, Ort, Beanstandung, Verderb | | |
| § 381 | Sachen, Wertpapiere, Herstellung, Tausch | | |
| § 373 | Art des Verkaufs, befugter Unternehmer | Abs 3, 5 | Abs 4 (Mitbieten) |
| § 189 UGB | Abs 1 Z 1 bis 3, Abs 2, Abs 4 | Abs 3 | Aufgabe eines Teilbetriebs |
| § 221 UGB | Abs 1 bis 4 | Abs 5 (Verweis im Kasten) | Abs 4a, Abs 6 |
| §§ 21, 22 VerG | § 22 Abs 1, 2 | § 21 Abs 1 (5 Monate), § 22 Abs 3 | §§ 21 Abs 2 ff, 22 Abs 4 ff |
| Länder: Geltung und Öffentlichkeit | Öffentlichkeit, Ausnahme ja oder nein | Kataloge auf der Seite | |
| Länder: Pflichten und Fristen | Tatbestände der Bilder, Burgenland und OÖ nur auf der Seite | Behörde, Verspätung | Durchführung, Strafen (außer NÖ, Vorarlberg), Stättenrecht |

## Fünf Personen je Bild

Mit Lean ausgewertet (Veranstaltung und Größe mit je vier Fällen für die Länder).

| Fall | Ergebnis |
|---|---|
| Hochzeit im Gasthaus, nur Geladene | Zuerst: weiter zum Land; in allen sieben Länderbildern „nicht öffentlich“ bei Antwort „nein“ |
| Vereinsfest, offen, Zelt, 500, bis 1 Uhr | Wien anmelden, NÖ Gemeinde, Steiermark anzeigen, Kärnten Gemeinde (Nacht), Salzburg Bürgermeister, Tirol 4 Wochen, Vorarlberg frei |
| Kleines Straßenfest, offen, 100 Personen | Wien frei, NÖ Gemeinde, Steiermark melden, Kärnten frei, Salzburg frei, Tirol frei, Vorarlberg frei (StVO auf der Seite) |
| Überall „unklar“ (Länder) | Wien anmelden, NÖ Land, Steiermark Bewilligung, Kärnten Land, Salzburg Bewilligung, Tirol 6 Wochen, Vorarlberg Bewilligung |
| Rüge: Privatperson; Gründerin; Import aus Deutschland; Händlerin ohne Anzeige; unklar | gilt nicht; keine Rügepflicht; offen (UN-Kaufrecht); jetzt abschicken; offen |
| Aufbewahren: Privatperson; Gründerin; Import; verderbliche Ware; unklar | keine Pflicht; keine Pflicht; offen; verkaufen; offen |
| Rechtsform: Verein; Einzelunternehmerin; GmbH; Freiberuflerin; unklar | Bild Verein; Umsatz; ja; ausgenommen; offen |
| Umsatz: zweimal darunter; 2025 und 2026 über 1 Mio; 2026 über 1,5 Mio; Übernahme; unklar | nein; ab 2028; ja; offen; alte Werte |
| Größe: klein in allem; Klassen verschieden; mittel; börsennotiert; unklar | Kleinst; bisherige Klasse; mittel; groß; offen |
| Verein: klein; über 3 Mio; über 1 Mio; früher groß; unklar | Einnahmen-Ausgaben; erweitert; Jahresabschluss; erweitert; offen |

## Prüfungen

* `lake build --wfail` der vier geänderten Module (`UGB.DiagrammBuecher`, `UGB.DiagrammRuege`, `StmkVAG.Anzeige`, `Veranstaltung.Diagramm`): erfolgreich. Die Importeure des geänderten Modells (`StmkVAG.Geltung`, `StmkVAG.Verfahren`, `Fragen.LandesVeranstaltungen`) bauen ohne Fehler und ohne Warnung.
* Mutation von `verfahrenMitDeckung` und `kleinTatsachenMitGasthaus`: 31 Mutanten, 28 gültig, 28 getötet, 0 überlebt, 3 ungültig.
* Gesamtlauf ohne Lean-Bau, 69 Prüfungen (Seiten-Check, Quellen, Zitate, Hash, Module, Karte, Hinweise, Tests, `stellen`): alle erfolgreich. `stellen`: 0 Fehler, 217 Warnungen.
* Der erste Lauf war bei den Quellen rot: Art 1, 39 und 86 UN-Kaufrecht fehlten in `stand/`. Nachgetragen in `stand/UN-K-10002854.json` mit Hash, danach der ganze Lauf erneut.
* Schnappschüsse: keine der 11 Prüfungsseiten importiert ein geändertes Modul, daher nicht gelaufen.
* `vorpruefung.py --gegen origin/main`: 5 Hinweise, nichts geändert. `frist` in `StmkVAG/Anzeige.lean` und `UGB/DiagrammRuege.lean` sowie `erstellungsfristMonate` in `VerG/Rechnungslegung.lean` sind auf keiner Übersichtsseite (offen für die Entscheidung, ob sie dorthin sollen). Die Satznamen `feststehend_schlaegt_offen` und `wien_oeffentlich` gibt es auch in anderen Modulen, jeweils in eigenem Namensraum.
* `origin/main` ist 8 Commits voraus; nicht eingemergt.

## Zweifel

* Umsatz „unklar“ bei der Frage nach dem Beginn des Geschäftsjahrs führt zum Kasten für Jahre vor 2027 (niedrigere Grenzen, also strenger).
* Steiermark: „erwartet oder gleichzeitig“ und Großveranstaltung im Gasthaus bleiben strittig.
* Die Frage „dieselbe Klasse an beiden Stichtagen?“ verlangt, die Grenzen vorher selbst anzuwenden.
* „Gesetzlich anerkannt“ im ersten Bild ist der engste gemeinsame Nenner; Wien und Burgenland nehmen mehr aus.

## Ungeprüft, nicht gelaufen

* Gate, voller Lean-Bau und npm-Bau nicht gelaufen (Vorgabe).
* § 933b ABGB, Verbotstage außerhalb der Veranstaltungsgesetze, Folgen der Verspätung in Wien nicht gelesen.
* Burgenland und Oberösterreich sind nur Seitentext ohne Modell.
* Die Ausnahmekataloge sind nicht gerechnet; die Texte der Kästen sind nicht bewiesen.

## Nachtrag: Kontrolle des Koordinators

* Alle 18 Bilder als Kästen und Pfeile und die drei Seiten gelesen, verglichen mit §§ 189, 221, 343, 373, 377 bis 379, 381 UGB, § 22 GenG, § 22 VerG, Art 1, 6, 38 bis 40, 44
  und 86 UN-Kaufrecht, §§ 64 und 82 StVO und den tragenden Bestimmungen der neun Landesgesetze.
* Behoben, falsche Aussagen: Das Burgenland hat Verbotstage (§ 16 Bgld. Veranstaltungsgesetz: Karfreitag, 24. Dezember), die Seite verneinte das; Verbote bei Staats- und
  Landestrauer gibt es auch in Niederösterreich (§ 2 Abs 2) und im Burgenland (§ 16 Abs 2). Kärnten: „Wettkampf“ hieß jeden Wettkampf, § 6 Abs 1 lit f meint nur den mit Tieren.
  Rüge: Der Kasten „verloren“ galt auch für den, der nicht weiß, ob er zu spät war; er sagt jetzt „Kam die Anzeige zu spät“.
* Behoben, ungenau: Wien (die Eignungsfeststellung muss rechtskräftig sein, § 16 Abs 1), Kärnten (gleichwertige Berechtigung eines anderen Landes ist vorzulegen, § 6 Abs 2),
  Oberösterreich (Meldung und Anzeige gehen immer an die Gemeinde, §§ 6, 7), Steiermark (Räume der Religionsausübung, § 1 Abs 2 Z 5), Größenklasse (gilt ab dem folgenden Geschäftsjahr),
  Frage zur Ausnahme in Niederösterreich, Einleitung der Rügeseite.
* `main` danach ohne Konflikt eingemischt (ASVG-Restpaket). Auf dem gemischten Stand: `lake build --wfail` für alle Module des Bildexports, die geänderten Module und ihre Importeure fehlerfrei.
* `dot_export.sh --pruefen` stimmt; alle 69 Prüfungen ohne Lean fehlerfrei, `stellen` 0 Fehler und 217 Warnungen, keine in den geänderten Modulen.
