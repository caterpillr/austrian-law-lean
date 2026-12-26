# Review WRG 1959 Paket 1 (§§ 1 bis 29a), Branch wrg-1, Commit 4a83e00c3

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Nur gelesen, nichts gebaut oder geändert. Zahl der Befunde: **K1 2, K2 15, K3 4, K4 8**.

## K1: falsches Rechtsergebnis

### K1-1 § 21a: erfundener Ausschlussgrund aus § 52 Abs 2
`WRG/Abaenderung21a.lean:124-127` (Test :266, Header :79, Aufruf `Fragen/GewaesserUndWasserrecht.lean:57-59`)
Norm § 21a Abs 1 Satz 1: „… hat die Behörde vorbehaltlich § 52 Abs. 2 zweiter Satz die … erforderlichen anderen oder zusätzliche Auflagen vorzuschreiben“.
Norm § 52 Abs 2 Satz 2: „Die Behörde hat vor Einleitung eines Verfahrens gemäß § 21a den zur Wasserbenutzung Berechtigten auf die Möglichkeit eines Antrages gemäß Abs. 1 hinzuweisen.“
Der vorbehaltene Satz ist nur eine Hinweispflicht. Das Modell macht daraus einen Grund, aus dem die Auflagenpflicht entfällt: `nachtraeglicheMassnahme .ja .ja .nein .nein .nein = .keinAnlassNachAbs1`, so auch im Test. § 52 wurde offenbar nicht gelesen („nur als Eingabe“).
Vorschlag: Parameter `vorbehalt52` streichen (oder die Hinweispflicht als eigene Folge führen), Test, Docstring („oder der Vorbehalt … greift“), Header und Frage anpassen.

### K1-2 Entscheidungsbaum: „Versumpfung“ fehlt
`WRG/DiagrammBewilligung.lean:95-98` (samt `site/dot/wasserbewilligung.dot` und SVG)
Norm § 9 Abs 2: „… oder eine Gefährdung der Ufer, eine Überschwemmung oder Versumpfung fremder Grundstücke herbeigeführt werden kann.“
Die Frage nennt nur „Einfluss auf fremde Rechte oder andere Gewässer, eine Ufergefährdung oder Überschwemmung“. Wer nur eine Versumpfung des Nachbargrunds erwartet, landet bei „KEINE BEWILLIGUNG NACH § 9“.
Vorschlag: „… eine Überschwemmung oder Versumpfung fremder Grundstücke“ ergänzen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

1. `WRG/Abaenderung21a.lean:215-217` `verantwortlicherZulaessig`: Im Zweig für externe Personen fehlt `erreichbar`. § 23a Abs 1 Satz 2: „… und in angemessener Frist leicht erreichbar sein.“ Abs 2 befreit ausdrücklich nur von der Zugehörigkeit zum Unternehmen. Das Modell sagt „zulässig“, auch wenn die Person nicht erreichbar ist. Vorschlag: `erreichbar` verlangen oder `.offen`.
2. `WRG/Erloeschen28.lean:127/149` `.unterbrechung`: Lit g verlangt „durch den Wegfall oder die Zerstörung der zur Wasserbenutzung nötigen Vorrichtungen“. Der Konstruktor hat dafür keine Eingabe und heißt „Unterbrechung über die Frist“. Nur der Docstring der gerufenen Funktion sagt, dass `beginn` der Tag des Wegfalls ist. Bloße Nichtbenutzung liegt nahe als Fehleingabe. Vorschlag: Eingabe oder Name/Doc an der Stelle.
3. `WRG/Benutzung.lean` `beurteile .privat` und Baum (`site/wasserbewilligung-diagramm.md:5` nennt „Teich oder Brunnen“): § 8 Abs 2 gilt nur für „private Flüsse, Bäche und Seen“. Für Teich oder Brunnen sagt der Baum beim Schöpfen „Gemeingebrauch, unentgeltlich“. Vorschlag: Art des Gewässers abfragen oder die Seite auf Flüsse, Bäche, Seen beschränken.
4. Baum, Ende „OHNE BEWILLIGUNG … Gemeingebrauch“ (`WRG/DiagrammBewilligung.lean:158`): kein Hinweis auf Verbote nach § 15 Abs 4 (Schonstätte) und Anordnungen nach § 8 Abs 4.
5. Baum und `beurteile`: Der selbständige Auslöser „Errichtung oder Änderung der … Anlagen“ (§ 9 Abs 1 und 2, § 10 Abs 2) fehlt; die Seite (`:17`) nennt nur Werkskanäle und Anzeigepflichten als ausgelassen. Ebenso fehlt jeder Hinweis auf § 31c Abs 1 (Sand und Kies mit besonderen Vorrichtungen), § 31c Abs 5 (Erdwärme, Wärmenutzung) und Schutzgebiete (§ 34). Vorschlag: im Seitentext nennen.
6. `WRG/Wassergut4.lean:200` `ersitzung`: `.vorherErworben` allein aus dem Ablaufdatum. Das ist nur eine notwendige Bedingung (Besitz usw. fehlen); der Grenztag 1.11.1934 ist bei RS0049646 („am 01.11.1934 bereits erworbene“ / „Seit 01.11.1934 … nicht mehr“) nicht eindeutig. Vorschlag: Name/Ergebnis „nach § 4 Abs 6 nicht ausgeschlossen“.
7. `WRG/Wassergut4.lean:260` `insel`: Bei öffentlichem Wassergut wird die Entstehung nicht beachtet. `.teilungInArme`/`.ueberschwemmung` ergeben Bundesvorbehalt. § 4 Abs 5 erfasst nur „Inseln, die in einem Gewässerbett entstehen“; § 408 ABGB belässt dem Eigentümer sein Grundstück.
8. `WRG/Wassergut4.lean:164` `stellung`: Der Zweig „Bundesforste“ prüft das Grundbuch nicht („Flächen gemäß Abs. 1“); ein privates Bett in Verwaltung wird gleichgestellt und Rechtsakte darüber nichtig. Zudem ergibt ein Erwerb des Bundes mit offener Dienlichkeit samt Gegenbeweis „keines“ statt offen.
9. `WRG/Haftung26.lean:132` `schadenshaftung`: `abs2 = .offen` und `keineEinwendungMoeglich = .ja` ergeben `.nachAbs3`, obwohl Abs 3 nur „außer dem Falle des Abs. 2“ gilt. Abs 3 wird zudem bei `rechtmaessig = .nein` angewandt (als Lesart erklärt, nicht offen). `verursachungVermutet` (:147) und `anteilsSchuld` haben keine Eingabe „Gewässerverunreinigung“ (§ 26 Abs 5).
10. `WRG/Erloeschen28.lean:194-196` `abaenderung`: `zumutbar : Bool` ist eine Wertung („billigerweise zumutbaren“).
11. `WRG/Erloeschen28.lean:252` `bekanntgabeStattUeberpruefung`: § 29 Abs 6 sagt „das sind ua. solche, die weder … noch …“. Die Beispiele sind hinreichend, das Modell macht sie notwendig (`false` sonst); beides als Bool.
12. `WRG/Erloeschen28.lean:242` `erhaltungspflicht`: § 29 Abs 6 Satz 2 lässt bei kleinen Anlagen die Überprüfung entfallen; ohne Überprüfungsbescheid bleibt das Modell für immer beim bisher Berechtigten. Die @nicht-modelliert-Begründung zu p29/abs6/satz2 („in `bekanntgabeStattUeberpruefung` enthalten“) deckt das nicht.
13. `WRG/Erloeschen28.lean:229` `hatVorzug`: `vertrag && !andereHaben` antwortet „nein“, wo § 29 Abs 3 Satz 2 schweigt (mehrere mit Vertrag).
14. `WRG/Gewaesser1.lean:176/197`: Ein Sondergesetz-Gewässer mit besonderem Titel wird privat, ein unbeurteilter Titel offen, obwohl § 3 Abs 2 die besonderen Gesetze gelten lässt. `gehoert` hat keine Eingabe zur Art und antwortet auch für Gewässer des § 2 Abs 2 „Grundeigentümer“.
15. `ABGB/ZuwachsNatuerlich.lean:71,75,278` sagen noch, § 4 WRG sei nicht modelliert; das widerspricht jetzt `WRG.Wassergut4`.

## K3: fehlende Prüfung / fehlende Modellierung
1. `WRG/Erloeschen28.lean` @key p29/abs3/satz3: nur die Erhaltung, nicht die „künftig fällig werdenden Entschädigungen“.
2. `WRG/Abaenderung21a.lean:201` `staumass` trägt @key p23/abs1/satz2, ohne alles darin Verlangte (neue oder bestehende Anlage) zu rechnen.
3. p29a/abs1 ist @nicht-modelliert („Verweis auf Anhang I …“), enthält aber eine Pflicht mit prüfbaren Voraussetzungen (IPPC-Anlage, Stilllegung).
4. Fehlende Grenz- und Gegenproben zu den K-Punkten: keine Probe für externe, nicht erreichbare Person (§ 23a); keine für Insel durch Teilung in Arme im Wassergut; keine für Stichtag 1.11.1934 beiderseits mit Begründung.

## K4: Text
1. Satznamen nicht projektweit eindeutig (AGENTS.md, „Satznamen sind im ganzen Projekt eindeutig“): anteil_beispiele, einwilligung_beispiele, entziehung_beispiele, gehoert_beispiele, partei_beispiele, stilllegung_beispiele, titel_beispiele, verlaengerung_beispiele, vermutung_beispiele, verteilung_beispiele, vorkehrungen_beispiele, weg_beispiele, wiederaufnahme_beispiele (Kollisionen mit anderen Modulen).
2. `WRG/Haftung26.lean:37`: „Rechtsweg … richtet sich nach der Klagebehauptung (`anspruchsweg`)“ stimmt nicht; `anspruchsweg` (:183) rechnet nur den Vorbehalt des Abs 6 Satz 2.
3. `WRG/Gewaesser1.lean:54,213` `fliessgewaesser_oeffentlich`: beweist nur den Fall `.sonstiges`; Abflüsse privater Gewässer (§ 3 Abs 1 lit e) fließen auch und sind nicht öffentlich. Name enger fassen (Befundtext selbst nennt § 3, passt).
4. `Fragen/GewaesserUndWasserrecht.lean:27`: „Nein“ ohne die Verteilung „nach der Länge ihres Uferbesitzes“; die Bedingung „kein anderes Rechtsverhältnis“ muss vorne stehen.
5. `…:32` (Ersitzung): Antwort als Bedingung („Nein, wenn …“); besser Ja/Nein mit festem Sachverhalt.
6. `falLitG` (`Erloeschen28.lean:211`): Schreibweise.
7. `site/suche.json` enthält weder „Wasser“ noch „Teich“ oder „Brunnen“; für die neue Diagrammseite prüfen, ob ein Eintrag nötig ist.
8. `WRG/Bewilligung.lean` `gerichtDarfFristFestsetzen`: antwortet „nein“, wenn der Bescheid eine Frist hat; im Beschwerdeverfahren gegen die Dauer kann das Verwaltungsgericht sie ändern. Name auf „ergänzen“ stellen. Ebenso `.zurueckgewiesen`: Doc sollte „rechtskräftig“ sagen (sonst gilt die Hemmung weiter).

## Wortvergleich (eigener)
Verglichen mit dem Normtext aus `tools/saetze.py` (geltende Fassung). „stimmt“ heißt: Bedingungen und Folge passen, abgesehen von den erklärten Eingaben.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| titelTraegt, nachLitAOderB, statusOhneTitel, anteilNachUferlaenge | §§ 2, 3 | stimmt |
| status, gehoert | §§ 2, 3 | Abweichung K2-14 |
| einwilligung, rechtsakt, istPartei, ueberfuhr | §§ 4–6 | stimmt |
| stellung, ersitzung, insel | § 4 | Abweichung K2-6 bis 8 |
| istGemeingebrauchOeffentlich, werkskanalLaesstZu, uferHaelfte, regelungNachBilligkeit, bescheidBindet, bestimmtOrtMassArt, sicherstellung, beurteileGrundwasser | §§ 8–11 | stimmt (uferHaelfte: Länge des Uferbesitzes als erklärte Vereinfachung) |
| istGestattetPrivat, beurteile | §§ 8, 9 | Abweichung K2-3, K2-5 |
| fragEinfluss | § 9 Abs 2 | Abweichung K1-2 |
| wahrtInteressenUndRechte, istBestehendesRecht, grundwasseraenderung | § 12 | stimmt |
| alle Funktionen in TechnikVorhaben12a | §§ 12a–12c | stimmt |
| zweifelMass, entziehtErforderliches, restwasserAusnahme, verkehrsverbindungAufzuerlegen, Fischerei-Funktionen, bestehendesGehtVor, vorzug, Mitbenutzungs-Funktionen, § 20 | §§ 13–20 | stimmt |
| hoechstdauerJahre(Am), befristungZulaessig, geltendeDauerJahre(Am), ergaenzungRechtzeitig, antragszeitpunkt, wiederverleihung, ablaufStand, giltAlsBestehendImWiderstreit, zweckaenderung, fristNeuZuBestimmen | § 21 | stimmt (historische Höchstdauern an NOR12130557, NOR12141160, NOR40127540, NOR40151468 gelesen) |
| gerichtDarfFristFestsetzen | § 21 Abs 2 | Abweichung K4-8 |
| nachtraeglicheMassnahme | § 21a | Abweichung K1-1 |
| verlaengerungsantrag, abs1Bis4Anwendbar, auflage, wasserberechtigt, uebertragungAnzuzeigen, talsperrenverantwortlicherNoetig, pflichten, stauhandlung, saeumnisZustaendig, verteilungNoetig | §§ 21a–25 | stimmt (`auflage` mit Antrag=nein → „bleibt“ ist Umkehrschluss, gering; `verlaengerungsantrag` wählt bei verspätetem Antrag eine Lesart) |
| verantwortlicherZulaessig, staumass | §§ 23, 23a | Abweichung K2-1, K3-2 |
| erfasst, nichtGerechnet, anspruchsweg | § 26 | stimmt |
| schadenshaftung, verursachungVermutet, anteilsSchuld | § 26 | Abweichung K2-9 |
| erlischt (übrige Gründe), verlaengerteFrist, § 27 Abs 3–5, anzeigeHemmt, neueBewilligungNoetig, § 29 Abs 1/5, dienstbarkeit…, anzeigeVollstaendig, anzeigeNoetig | §§ 27–29a | stimmt |
| erlischt `.unterbrechung`, abaenderung, hatVorzug, erhaltungspflicht, bekanntgabeStattUeberpruefung | §§ 27–29 | Abweichung K2-2, 10–13 |
| stilllegungsMassnahmen | § 29a | Z 3: der verlangte Grund für den fehlenden Bericht ist keine Eingabe; kein Datum (§ 29a gilt erst seit 2013). Gering. |

## Die Fragen des Auftrags
0. Stand: alle 41 zitierten Dokumentnummern stehen in `stand/WRG-10010290.json`; entfernte Zeilen sind nur Umsortierungen. @key ohne volle Rechnung: K3-1, K3-2.
1. Fristen und Zahlen (90/25, 3/5 Jahre, 15 m, 500 000 m³, 1.7.1990, 7.1.2013) stimmen; Ausnahmen wie oben.
2.–3. K2-6 bis 8, K2-14. Insel: Hauptregel stimmt; Spannung § 4 Abs 5 WRG gegen § 407 ABGB vom Autor genannt.
4. Baum: falsches „keine Bewilligung“ K1-2; weitere Lücken K2-3 bis 5.
5.–6. Keine Befunde in §§ 11–20 außer den genannten.
7. K1-1, K2-1, K4-8. Wiederverleihung: Randtage nachgerechnet (31.12.2035 / 30.6.2040 rechtzeitig). § 33 AVG ist nicht modelliert (erklärt, alt).
8. K2-9, K4-2. § 26 Abs 2/4/5 sonst wie Text.
9. K2-2, K2-10 bis 13, K3-1.
10. K2-15. Sonst kein Widerspruch in den gelesenen Verweisen gesehen.
11. `stellen.py --bericht` WRG 1–29: 223 Stellen, keine ohne Erwähnung (Heuristik); `--streng` gesamt 0 Fehler. @nicht-modelliert-Liste gelesen; beanstandet: p29a/abs1, p29/abs6/satz2.
12. Sieben Fragen und drei Befunde: K4-4, K4-5; Frage zu § 21a hängt an K1-1 (Antwort selbst stimmt, Satz braucht Anpassung). Befunde 2 und 3 decken sich mit dem Text. Frage § 27 lit g stimmt für den geschilderten Fall.
13. `zitate.py` (online) für die geänderten WRG-Dateien: OK. „Keine neue Spannung“: kein gegenteiliger Rechtssatz gefunden; Haftung26 überzeichnet RS0045985 (K4-2).
14. § 21a Abs 1 Satz 2 im RIS ist ein Satzbruchstück („Art und Ausmaß … zu untersagen.“), § 29a Abs 2 enthält Schreibfehler. Ohne Prüfung im BGBl keine Fehlerseite; „keines“ ist damit noch nicht belegt.
15. Eigene Suche (OGH, VwGH): nichts, was ein Ergebnis oben umstößt. OGH 1 Ob 110/24v bestätigt, dass § 8 Abs 2 nur Tränken und Schöpfen erfasst. VwGH Ro 2016/07/0002 (zerstörte Anlagenteile, ohne Rücksicht auf die Ursache) passt zu lit g. 13 Suchen und 3 Dokumentabrufe, also einer mehr als die 15.

Prüfläufe: `hinweise.py` 0 Fehler; `check_sources.sh --ohne-tests` OK; `kernlogik.py` 0 harte Verstöße; `zitate_gate.py` ohne Fehlermeldung in der gelesenen Ausgabe. CORRECTIONS.md: kein veröffentlichtes Ergebnis geändert gesehen.

## Nicht geprüft
- Kein Lean-Bau, keine Mutation, kein Gate (Auftrag); Aussagen über Sätze nur aus dem Lesen.
- Authentisches BGBl zu möglichen Redaktionsversehen.
- Gericht und Geschäftszahl jeder einzelnen zitierten Entscheidung und die Einordnung jedes Rechtssatzes (tragend/obiter/Beisatz) nicht vollständig im Entscheidungstext; nur Wortlaut der Zitate maschinell und Stichproben.
- Die „nichts gefunden“-Vermerke (Gewaesser1 zu lit d, Haftung26 zu „schon bestanden“) nicht belastbar nachgeprüft: eine Suche ohne Treffer, lit d nicht gesucht. VfGH nicht abgefragt.
- Eigene Stichtagsfälle nicht für jedes Modul gerechnet; Übergangsrecht (§ 145) nicht selbst gelesen.
- Verordnungen, Anhang A, § 117.

## Erledigung

Alle Befunde wurden am Normtext geprüft. Keiner wurde verworfen.

| Befund | Erledigung |
|---|---|
| K1-1 | `vorbehalt52` gestrichen; § 52 Abs 2 Satz 2 ist nur eine Hinweispflicht und steht so im Kopf. |
| K1-2 | Versumpfung in Frage und Diagramm ergänzt. |
| K2-1 | Auch externe Verantwortliche müssen erreichbar sein. |
| K2-2 | `.unterbrechung` verlangt Wegfall oder Zerstörung der Vorrichtungen. |
| K2-3 | `beurteile` und der Baum unterscheiden private Flüsse, Bäche und Seen von sonstigen Privatgewässern. |
| K2-4 | Endknoten nennen Gemeingebrauch nach §§ 9, 10 und den Hinweis auf § 5 Abs 2; § 8 Abs 4 und § 15 Abs 4 stehen als nicht geprüft auf der Seite. |
| K2-5 | Errichtung oder Änderung von Anlagen ist eine eigene Eingabe; §§ 31c, 34 stehen als nicht geprüft auf der Seite. |
| K2-6 | Ergebnis heißt `.nichtAusgeschlossen`; der 1.11.1934 selbst ist offen. |
| K2-7 | Nur die Neubildung im Gewässerbett ist dem Bund vorbehalten. |
| K2-8 | Auch Flächen der Bundesforste werden nach Abs 1 geprüft; offene Dienlichkeit bleibt offen. |
| K2-9 | Abs 3 nur, wenn Abs 2 sicher nicht gilt; Rechtmäßigkeit geht in Abs 3 ein (nein: offen); § 26 Abs 5 hat die Eingabe Gewässerverunreinigung. Bei rechtswidrigem Betrieb gelten Abs 1 (ABGB) und nicht Abs 2; Abs 3 bleibt offen. |
| K2-10 | Zumutbarkeit ist eine Wertung. |
| K2-11 | Die beiden Beispiele sind hinreichend, nicht notwendig: sonst offen. |
| K2-12 | Die Anzeige bei kleinen Anlagen (Abs 6 Satz 2) ist gerechnet. |
| K2-13 | Mehrere mit Vertrag: offen. |
| K2-14 | Sondergesetz geht vor; `gehoert` fragt die Art des Gewässers ab. |
| K2-15 | Verweise in `ABGB.ZuwachsNatuerlich` auf `WRG.Wassergut4`. |
| K3-1 | `kuenftigeEntschaedigungen` ergänzt. |
| K3-2 | `bezeichnungZeitpunkt` rechnet neue und bestehende Anlagen. |
| K3-3 | `letzteBewertungNoetig` ergänzt. |
| K3-4 | Proben für externe nicht erreichbare Person, Insel durch Teilung in Arme und beide Seiten des 1.11.1934. |
| K4-1 | 13 Satznamen umbenannt. |
| K4-2 | Satz zum Rechtsweg berichtigt. |
| K4-3 | Satz heißt `sonstiges_gewaesser_ohne_titel_oeffentlich`. |
| K4-4, K4-5 | Fragen neu gefasst (Antwort zuerst, fester Sachverhalt). |
| K4-6 | `fallLitG`. |
| K4-7 | Eintrag in `site/suche.json`. |
| K4-8 | `gerichtDarfFristErgaenzen`; Doc sagt rechtskräftig. |

Frage 14: Beide Fehler stehen schon im BGBl (I 82/2003; I 98/2013). Zwei Fehlerseiten in `site/fehler/`
(`wrg-21a-abs-1.md`, `wrg-29a-abs-2.md`).

Geändertes veröffentlichtes Ergebnis: `Benutzung.beurteile` samt Diagramm (Zeile in CORRECTIONS.md).

### Offenes
- Abs 3 des § 26 bei nicht rechtmäßigem Betrieb ist nicht entschieden (offen).
- Nicht gelaufen: Gate, Vollbau, Linkprüfung, `DotExport --pruefen`.

### Mutation der geänderten und neuen Definitionen
| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| Abaenderung21a | 29 | 29 | 0 |
| Erloeschen28 | 36 | 36 | 0 |
| Gewaesser1 | 12 | 9 | 3 |
| Wassergut4 | 35 | 34 | 1 |
| Haftung26 | 43 | 43 | 0 |
| Benutzung | 17 | 17 | 0 |

Alle vier Überlebenden sind gleichwertig: In `Gewaesser1.status` und `gehoert` werden `imAnhangA` und `alsOeffentlichBehandelt` vertauscht,
die nur symmetrisch (mit ‚oder‘) verbunden sind. In `Wassergut4.insel` wird `schiffbar` in dem Zweig verneint, der nie eine Neubildung sieht.
