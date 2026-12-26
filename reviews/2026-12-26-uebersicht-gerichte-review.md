# Review: Übersicht „Welches Gericht ist zuständig?“ (Commit c1c9f9871, gelesen am 26. Dezember 2026)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nicht reif.** 6 × K1, 10 × K2, 2 × K3, 1 × K4.

Nichts gebaut, nichts mutiert, kein Gate, nichts im Worktree geändert.

## K1: falsche Aussage oder falsches Ergebnis

**K1-1 Gerichtsliste: die Quellen der Landes- und Oberlandesgerichte legen diese Gerichte nicht fest.**
- Stelle: `site/gerichte.md` „Alle Gerichte nach Ländern“, `site/gerichte.json`, `stand/Sprengel-VO-Strafvollzug-20008402.json`.
- Grund: `NOR40210992` ist Anlage 1 der **Sprengelverordnung für den Strafvollzug** (BGBl II 2013/124). Sie ordnet Verurteilte nach Wohnsitz und Strafzeit Gefängnissen zu. Fast alle OLG- und LG-Links zeigen dorthin.
- Weitere Fehllinks: LG für ZRS Graz führt zu § 118 JN (Bergbücher, Grundbuch). Handelsgericht Wien führt zu § 53 JN (gewerbliche Schutzrechte). LG für ZRS Wien führt zu § 2 ASGG (Arbeits- und Sozialgericht).
- Der Satz „Jeder Name führt zur Vorschrift, die das Gericht und seinen Bereich festlegt“ ist damit falsch.
- Vorschlag: die organisationsrechtlichen Vorschriften suchen (Sprengel der Gerichtshöfe, ASGG § 2, BGOrgG Wien u. a.). Wo keine belegt ist, ohne Link führen und den Satz auf die Bezirksgerichte beschränken.

**K1-2 Wien: Abgaben und Abgabenstrafen gehen an das Bundesfinanzgericht.**
- Stelle: Zeilen Steuerbescheid und Verkehrsstrafe, `Fragen/Gerichte.lean` `frage_straferkenntnis_verkehr`.
- Grund: § 5 WAOR (`LWI40015641`): „Über Beschwerden in Angelegenheiten der in den §§ 1 und 2 genannten Landes- und Gemeindeabgaben und der abgabenrechtlichen Verwaltungsübertretungen zu diesen Abgaben entscheidet das Bundesfinanzgericht.“
- Falsch ist also „(Gemeinde- und Landesabgaben: Landesverwaltungsgericht)“ für ganz Wien. Ein Wiener Straferkenntnis wegen der Parkometerabgabe (Parkschein) geht ebenfalls nicht an das Verwaltungsgericht Wien.
- Vorschlag: „In Wien: Bundesfinanzgericht“ in beide Zeilen und in die Antwort; Rechtsgrundlage Art 131 Abs 5 B-VG samt WAOR.

**K1-3 „Bei Arbeitslosengeld und anderen Leistungen, die nicht in der Zeile stehen, gilt diese Regel nicht.“**
- Grund: § 65 Abs 1 Z 6 bis 8 ASGG (`NOR40257215`) und § 7 Abs 1. Kinderbetreuungsgeld, Familienzeitbonus, Sonderruhegeld, Sonderunterstützung und Insolvenz-Entgelt sind Sozialrechtssachen vor dem Landesgericht bzw. Arbeits- und Sozialgericht.
- Der Baum führt einen Bescheid über Kinderbetreuungsgeld zum Verwaltungsgericht.
- Vorschlag: „Auch Kinderbetreuungsgeld, Familienzeitbonus und Insolvenz-Entgelt gehören hierher. Arbeitslosengeld nicht: Bundesverwaltungsgericht (§ 56 AlVG, `NOR40168302`).“ Baumknoten ergänzen.

**K1-4 Strafsachen: Einzelrichter und Schöffen.**
- Grund: § 31 Abs 3 Z 2 bis 6 StPO (`NOR40279849`) weist viele Taten mit höchstens 5 Jahren dem Schöffengericht zu, etwa §§ 77, 142 Abs 2, 202, 207, 302 Abs 1 StGB (jeweils bis 5 Jahre). Die Zeile „mehr als 1 Jahr bis 5 Jahre möglich“ schickt sie zum Einzelrichter.
- Die Schöffenzeile „etwa Amtsmissbrauch oder Untreue mit über 100 000 Euro Schaden“ liest sich so, als gelte die Schadensgrenze auch für den Amtsmissbrauch. Er ist immer Schöffensache (Z 6).
- Vorschlag: „außer den Taten in der nächsten Zeile“; dort „immer: Amtsmissbrauch und bestimmte Sexualdelikte; bei Vermögensdelikten wie Untreue ab über 100 000 Euro“.

**K1-5 Baum: Familie/Nachlass und Wohnungseigentum führen immer zum Bezirksgericht.**
- Pflichtteils- und Vermächtnisklagen sind streitig und richten sich nach dem Wert (§§ 49, 50 JN). Die Frage „… oder Nachlass?“ erfasst sie.
- § 52 WEG (`NOR40240622`) zählt nur bestimmte Außerstreitsachen auf. Eine Klage auf rückständige Beiträge oder Betriebskosten von 20 000 Euro oder eine Gewährleistungsklage gehört nach dem Wert zum Landesgericht.
- Vorschlag: „Verlassenschaftsverfahren (nicht: Klage auf Pflichtteil)“ und „Wohnungseigentum: Beschlüsse, Verwalter, Nutzwerte“.

**K1-6 Baum: beim Betrag fehlen die Eigenzuständigkeiten.**
- Grenzstreit und Besitzstörung (eigene Tabellenzeile, § 49 Abs 2 Z 3 und 4 JN) kommen bei „Streitwert über 15 000“ zum Landesgericht.
- Eine Amtshaftungsklage gegen die Republik über 5 000 Euro kommt zum Bezirksgericht. § 9 Abs 1 AHG (`NOR12014359`): ausschließlich Landesgericht.
- Vorschlag: Frage „Grenze oder Besitzstörung?“ → Bezirksgericht und „Schaden durch eine Behörde?“ → Landesgericht. Die Reihenfolge ist sonst richtig (Sozialrecht vor Behörde).

## K2: irreführend oder wesentliche Einschränkung fehlt

**K2-1 Keine einzige Frist außer beim Einspruch gegen die Strafverfügung.** Vorschlag: eine kurze Liste „Achtung, Fristen“.
| Fall | Frist | Fundstelle |
|---|---|---|
| Klage gegen Pensions- oder Pflegegeldbescheid | 3 Monate, sonst 4 Wochen | § 67 Abs 2 ASGG, `NOR40150743` |
| Bescheidbeschwerde | 4 Wochen; Abgaben 1 Monat | § 7 Abs 4 VwGVG, § 245 BAO |
| Asyl (Bundesamt) | teils 10 Tage oder 2 Wochen | § 16 BFA-VG, `NOR40278188` |
| Berufung im Strafverfahren anmelden | 3 Tage | §§ 284, 466 StPO |
| Einspruch gegen Zahlungsbefehl | 4 Wochen | § 248 ZPO |
| Besitzstörungsklage | 30 Tage | § 454 ZPO |
| Kündigung anfechten | 2 Wochen | § 105 ArbVG |

**K2-2 Wo die Beschwerde einzubringen ist, fehlt.** § 12 VwGVG (`NOR40147925`): bei der Behörde, nicht beim Gericht. Die Tabelle heißt „Erste Instanz: Landesverwaltungsgericht“ und „Wo? steht in der Rechtsmittelbelehrung“. Ebenso § 249 BAO (dort schadet die Einbringung beim Gericht nicht) und § 25a Abs 5 VwGG (Revision beim Verwaltungsgericht).

**K2-3 Unzuständiges Gericht und Anwaltspflicht fehlen.**
- Kein Satz dazu, was bei Einbringung beim falschen Gericht geschieht (§ 230a ZPO: Überweisungsantrag binnen 14 Tagen; § 44 JN außer Streit).
- § 27 Abs 1 und 2 ZPO: Anwaltspflicht vor dem Bezirksgericht über 5 000 Euro (nicht bei Eigenzuständigkeit) und vor allen höheren Gerichten.

**K2-4 Licht und Luft: der Link trägt die Aussage nicht.** § 364 ABGB enthält kein Vorverfahren. Es steht in Art III Z 1 BGBl I 2003/91: Schlichtungsstelle, Antrag nach § 433 Abs 1 ZPO oder Mediation (mit Einverständnis); Klage erst, wenn binnen längstens drei Monaten keine Einigung zustande kommt. Vorschlag: diese Vorschrift verlinken und die drei Wege nennen.

**K2-5 Unterhalt.**
- „Wo?“ nennt nur minderjährige Kinder und Eheleute während der Scheidung. Es fehlen volljährige Kinder und Eltern (§ 114 Abs 2 JN: allgemeiner Gerichtsstand der berechtigten Person) und der Unterhalt nach der Scheidung oder bei Trennung (beklagte Person).
- § 49 Abs 2 Z 2 JN **nimmt** den Unterhalt in gerader Linie aus. Der erste Link trägt die Kinderfälle nicht (dort § 104a JN außer Streit).

**K2-6 „Scheidung, auch Streit zwischen Eheleuten“ ist zu weit.** § 49 Abs 2 Z 2b JN erfasst nur Streit aus dem gegenseitigen Verhältnis der Ehegatten, nicht etwa ein Darlehen oder eine Teilungsklage. Die eingetragene Partnerschaft fehlt.

**K2-7 „Firma“: die Voraussetzung „im Firmenbuch eingetragen“ fehlt** (§ 51 Abs 1 Z 1 JN). Ein nicht eingetragener Einzelunternehmer wird nicht beim Handelsgericht bzw. BG für Handelssachen geklagt. Betrifft beide Firmenzeilen, die Zusätze in den Geldzeilen, die Baumendpunkte (dort jede „Klage gegen Firma“) und die 18 000-Euro-Frage.

**K2-8 „Leistungen der Kranken- oder Unfallversicherung“:** nur die gesetzliche Sozialversicherung. Streit mit einer privaten Unfall- oder Krankenzusatzversicherung geht nach dem Wert an BG oder LG. Vorschlag: „gesetzliche“ in Tabelle und Baumknoten.

**K2-9 Baum: Strafverfügung und Gemeindesachen.** Wer eine Strafverfügung (ein Bescheid) hat, landet beim Verwaltungsgericht statt beim Einspruch bei der Behörde. In Gemeindesachen fehlt die Berufung in der Gemeinde. Vorschlag: Endknoten „zuerst Rechtsmittelbelehrung lesen; Schriftstück geht an die Behörde“.

**K2-10 Die Liste ordnet Bezirksgerichte keinem Landesgericht zu.** In Niederösterreich und Oberösterreich (je vier) und in der Steiermark weiß der Leser nicht, welches Landesgericht sein Rechtsmittelgericht oder seine erste Instanz ist. Vorschlag: nach Landesgericht gliedern, mit Beleg, oder sagen „nicht zugeordnet, siehe Gerichtssuche“.

## K3: Modell, Test, Beleg

**K3-1 Der Seitentest ist nur teilweise an die Module gebunden.** Aus dem Modul liest er nur `tabelle_werte`; „Wo?“, Links und Hinweise sichern allein die Prüfsummen. An einer Kopie ausprobiert, alle mit „OK“:
1. In `Fragen/Gerichte.lean` „15 000 Euro“ → „25 000 Euro“.
2. In `site/dot/gericht-welches.dot` „15 000 Euro?“ → „25 000 Euro?“.
3. Im SVG „Landesgericht“ → „Bezirksgericht“.
4. In `Uebersicht.lean` (Satz `oertlich_arbeit`) `.ausgeschlossen` → `.besteht` (das fiele erst beim Bauen auf).

**K3-2 Lücken in den Modulen.**
- Zeile Unterhalt: `zivil (some .unterhalt)` ist § 49 Abs 2 Z 2 JN, der gerade die Kinder ausnimmt. Der Kinderfall müsste über `ausserStreit` laufen.
- `sozialZustaendig g []` liefert `nichtGeregelt`, obwohl § 7 Abs 2 den Fall regelt (nur nicht modelliert). Die Fälle des § 65 Abs 1 Z 3 und 7 sind als Eingabe nicht unterscheidbar.
- `oertlich_arbeit`: Docstring „fünf Orte“, bewiesen sind zwei.
- `oertlich_straf`: Docstring nennt fünf Stufen, geprüft sind die erste und die letzte.
- `Diagramm.endknoten_wert`: „Die Endpunkte sind die Werte der Funktionen“, der Endpunkt `verwaltung` fehlt.
- Kein Modul trägt Wien (WAOR, K1-2).
- „Überlebende Mutanten gleichwertig“ konnte ich nicht nachprüfen (keine Liste im Bericht, Mutation war nicht erlaubt). Nach den letzten Ergänzungen wurde laut Bericht nicht neu mutiert. Die festen Ersatzzweige in `grundbuch`, `wegGericht`, `pfaendung`, `firmenbuch` werden von keiner Zeile erreicht.

Sonst im Wortvergleich: `ersteInstanz` entspricht § 3 ASGG. `verwaltungsgericht` entspricht Art 131 Abs 1 bis 3; die Ausnahmen (Vergabe, Dienstrecht, Abs 4 bis 6) sind als nicht modelliert genannt, ein Stichtag fehlt. Die Übersichtssätze rufen die Fachfunktionen auf; `.vfgh` ist eingetragen und als solches ausgewiesen.

## K4: Form

**K4-1** Amtssprache („allgemeinen Gerichtsstand“ in den Zeilen Arbeit, Pfändung, Verlassenschaft). Der Satzname `ausnahmen` kommt auch in `AlVG/Ruhen.lean` vor (`doppelte-saetze.py` listet ihn; `weg_folgt_kanten` und `endknoten_erreichbar` ebenfalls, als Baum-Muster). Die Straferkenntnis-Antwort lässt „wegen Verletzung in Rechten“ weg.

## Frage 1: alle 29 Tabellenzeilen

| Zeile | Gesetzeswortlaut (kurz) | stimmt |
|---|---|---|
| Geld bis 15 000 | § 49 Abs 1 JN „nicht übersteigt“; § 66; § 3 | ja (Firma: K2-7) |
| Geld über 15 000 | § 50 „nicht den Bezirksgerichten zugewiesen“; § 4 | ja |
| Miete | § 49 Abs 2 Z 5, § 83 „wo … die Sache liegt“ | ja |
| Wohnungseigentum | § 52 Abs 1 und 3 WEG | ja („etwa“; Baum: K1-5). Gemeinde zuerst nur bei Nutzwerten: richtig |
| Grenze, Besitz | § 49 Abs 2 Z 3, 4; § 81 Abs 1 | ja (30 Tage: K2-1) |
| Scheidung | § 49 Abs 2 Z 2a, 2b; § 76 Abs 1 | Ort ja; Anliegen K2-6 |
| Obsorge | §§ 104a, 109 Abs 1 | ja |
| Erwachsenenvertretung | §§ 104a, 109 Abs 1 | ja |
| Unterhalt | § 114 Abs 1, § 76a | unvollständig, K2-5 |
| Verlassenschaft | §§ 104a, 105 Abs 1 | ja |
| Arbeit | §§ 3, 4 Abs 1 Z 1 ASGG | ja („unter anderem“) |
| Pension, Pflegegeld | §§ 3, 7 Abs 1, 65 | Ort ja; K2-8, K2-1, Satz darunter K1-3 |
| Firma bis 15 000 | §§ 51 Abs 1 Z 1, 52 Abs 1; § 3 Abs 1 JN | K2-7 |
| Firma über 15 000 | § 51 Abs 1 Z 1 und Abs 3 | K2-7 |
| Grundbuch | § 118 Z 4 | ja |
| Firmenbuch | § 120 Abs 1 Z 1, Abs 2 | ja |
| Privatkonkurs | §§ 63, 182 Abs 1 IO | ja |
| Unternehmensinsolvenz | §§ 63 Abs 1, 181 IO | ja |
| Pfändung | §§ 3, 4 EO | ja |
| Straf BG | §§ 30, 36 Abs 3 StPO | ja („etwa“-Ausnahmen) |
| Straf Einzelrichter | § 31 Abs 4 | K1-4 |
| Straf Schöffen | § 31 Abs 3 | K1-4 |
| Straf Geschworene | § 31 Abs 2 Z 1 bis 12 | ja |
| Jugendliche | §§ 27, 29 JGG | ja; auch der Satz „16 bis unter 21“ (§ 27 Abs 1 Z 2, 3 mit §§ 5, 19 JGG) |
| Verkehrsstrafe | Art 11 Abs 1 Z 4, Art 131 Abs 1 B-VG | Wien-Parkstrafen K1-2; K2-2 |
| Bescheid Gemeinde/BH | Art 131 Abs 1, 118 Abs 4 | ja („wenn es sie gibt“); K2-2 |
| Bundesbehörde | Art 131 Abs 2 | ja; K2-1, K2-2 |
| Steuerbescheid | Art 131 Abs 3 | Wien K1-2 |
| Grundrecht | Art 144 Abs 1 | ja |

Die RIS-Nummern der Tabellen zeigen in den gelesenen Fällen auf die am Stichtag geltende Fassung. Bei `§ 7 ASGG` kommt 2027 eine neue Fassung (im Bericht genannt). Nicht neu gelesen: `NOR40278179` (§ 7 BFA-VG) nur abgerufen, nicht im Einzelnen verglichen; `NOR40261486` (Art 11) nur auf „Straßenpolizei“.

## Zu den übrigen Fragen

**Frage 3, Zählung.** Am Verordnungstext nachgezählt: Niederösterreich 26, Oberösterreich 18, Steiermark 15, Tirol 13, Salzburg 6, Burgenland 6, Wien 12 Sprengelgerichte (§ 2 BGOrgG-Wien) plus BG für Handelssachen. Kärnten ab 2027: 8, die drei genannten Zuordnungen stimmen (`NOR40282310`). Die Kärntner Paragraphen von 1972 und Vorarlberg habe ich nicht gelesen; die Summe 113 stimmt rechnerisch. In den BGBl-Änderungen seit Juli 2026 fand ich als neue Bezirksgerichte-Verordnung nur Kärnten.

**Frage 4, Text außerhalb der Tabellen.** § 14 KSchG, § 39 MRG, § 49 VStG, § 25a Abs 4 VwGG, Art 92, 129, 133, 144 B-VG, §§ 49, 54 JN: stimmen. Ausnahme Licht und Luft (K2-4). § 39 MRG gilt für Verfahren nach § 37 Abs 1, der Satz trifft das. Der VfGH-Satz verschweigt die Gesetzesbeschwerde (Art 140 Abs 1 Z 1 lit d), das ist vertretbar („etwa“).

**Frage 5, Fehlendes (nach Nutzen).**
1. Fristen und Einbringungsort (K2-1, K2-2).
2. Mahnklage und Zahlungsbefehl bis 75 000 Euro (§§ 244, 248 ZPO).
3. Einstweilige Verfügung gegen Gewalt (§§ 382b ff EO; Zuständigkeit § 387 EO samt Sonderregeln, noch zu lesen).
4. Arbeitslosengeld (§ 56 AlVG: Bundesverwaltungsgericht).
5. Amtshaftung (§ 9 AHG).
6. Unterbringung (§ 12 UbG, `NOR40245850`: BG am Ort der Abteilung).

Zu viel oder doppelt: Die beiden Firmenzeilen wiederholen die Geldzeilen samt Zusatz; eine Zeile mit „eingetragene Firma, Wien“ reichte. Der Ort-Text der Strafzeilen steht viermal gleich. Ton: Sie-Form, sonst kurz.

**Frage 7, unmögliche Eingaben und Doppelungen:** siehe K3-2. Eine zweite Umsetzung von § 3, § 7 ASGG oder Art 131 im Bestand fand ich bei der Textsuche nicht.

**Frage 8, Rechtsprechung.** Abfragen wiederholt. `ASGG §7`: RS0046279 und RS0085478 vorhanden, Zitate wörtlich. `ASGG §3`: drei Treffer. `B-VG Art131` (Justiz): RS0050212, RS0053656, RS0053496 wie angegeben. Die Übersichtsmodule nennen sonst keine Entscheidung.

**Frage 10, Fragen.** Höchstens fünf Sätze, Sie-Form, Antwort zuerst, `FRAGEN_GRUPPE` vorhanden. Nachgerechnet: 18 000 über 15 000, richtig. Mängel: Wien (K1-2), „eingetragen“ (K2-7), Klagefrist nur „steht im Bescheid“ (K2-1). Einen vollständigen Widerspruchsvergleich mit allen vorhandenen Fragen habe ich nicht gemacht.

**Frage 11, Navigation und Werkzeuge.** Eintrag in `UEBERSICHT_SEITEN` und Fragengruppe vorhanden; die Modulpfade der Seite existieren. Mit Rückgabewert 0: Seitentest (29 Zeilen, 148 Gerichte), `stellen.py --streng` (0 Fehler), `hinweise.py --nur-fehler`, `kernlogik.py`, `zitate_gate.py`, `check_sources.sh --ohne-tests`, `test_ris.py` (90 Tests), `doppelte-saetze.py` (nur Liste, siehe K4-1). Die Webseite habe ich nicht gebaut.

**RIS-Schreibfehler (nur zur Kenntnis, am PDF nicht geprüft):** „Taufkichen an der Pram“ (`NOR40172520`); „das das die Organisation“ (Art 144 Abs 4, `NOR40139706`).

## Alle Befunde, je eine Zeile

| Nr. | Befund |
|---|---|
| K1-1 | OLG-/LG-Links zeigen auf die Strafvollzugs-Sprengelverordnung und andere Fehlstellen |
| K1-2 | Wien: Abgaben und Abgabenstrafen gehen an das Bundesfinanzgericht |
| K1-3 | Kinderbetreuungsgeld, Insolvenz-Entgelt u. a. fälschlich vom Sozialgericht ausgenommen |
| K1-4 | Schöffentaten bis 5 Jahre dem Einzelrichter zugewiesen; Amtsmissbrauch scheinbar erst ab 100 000 Euro |
| K1-5 | Baum: Pflichtteils- und Wohnungseigentumsklagen immer zum Bezirksgericht |
| K1-6 | Baum: Grenze/Besitzstörung zum Landesgericht, Amtshaftung zum Bezirksgericht möglich |
| K2-1 | Fristen fehlen |
| K2-2 | Einbringung der Beschwerde bei der Behörde fehlt |
| K2-3 | Unzuständiges Gericht und Anwaltspflicht fehlen |
| K2-4 | Licht und Luft: falsche Fundstelle, Wege unvollständig |
| K2-5 | Unterhalt: Fälle und Gerichtsstände fehlen, Link trägt nicht |
| K2-6 | „Streit zwischen Eheleuten“ zu weit |
| K2-7 | „im Firmenbuch eingetragen“ fehlt |
| K2-8 | private Versicherung nicht abgegrenzt |
| K2-9 | Baum überspringt Einspruch und Gemeindeberufung |
| K2-10 | keine Zuordnung der Bezirksgerichte zu Landesgerichten |
| K3-1 | Test nur an `tabelle_werte` gebunden |
| K3-2 | Modulwerte, Docstrings und Mutationsbeleg lückenhaft |
| K4-1 | Amtssprache, Satzname doppelt, Antwort verkürzt |

## Erledigung

| Nr. | Erledigung |
|---|---|
| K1-1 | Landes- und Oberlandesgerichte ohne Link (außer Arbeits- und Sozialgericht Wien), Satz darüber berichtigt, Stand zur Strafvollzugs-Sprengelverordnung entfernt. |
| K1-2 | Neues Modul `WAOR/Abgabenbeschwerde`; Zeilen Verkehrsstrafe, Gemeindebescheid, Steuerbescheid und die Frage nennen für Wien das Bundesfinanzgericht. |
| K1-3 | Kinderbetreuungsgeld, Familienzeitbonus und Insolvenz-Entgelt in Zeile und Baum; Arbeitslosengeld als eigene Zeile (Bundesverwaltungsgericht). |
| K1-4 | Beide Strafzeilen berichtigt, Taten des § 31 Abs 3 StPO im Punkt darunter. |
| K1-5 | Verlassenschaftsverfahren und Wohnungseigentum eingegrenzt; Pflichtteil und Geldforderungen gehen nach dem Wert. |
| K1-6 | Baum neu: Grenze und Besitzstörung zum Bezirksgericht, Amtshaftung zum Landesgericht, der Betrag zuletzt. |
| K2-1 | Abschnitt „Achtung, Fristen“. § 39 Abs 4 ASGG (§ 222 ZPO gilt nicht) steht nicht auf der Seite, weil die Liste nur Klage- und Rechtsmittelfristen nennt. |
| K2-2 | Abschnitt „Wo gebe ich die Beschwerde ab?“. |
| K2-3 | Abschnitt „Falsches Gericht und Anwalt“. |
| K2-4 | Art III BGBl I 2003/91 verlinkt, drei Wege genannt. |
| K2-5 | Zwei Zeilen: gerade Linie (außer Streit) und Partner. |
| K2-6 | Streit „aus der Ehe oder Partnerschaft selbst“, eingetragene Partnerschaft ergänzt. |
| K2-7 | „im Firmenbuch eingetragen“ in Zeile, Zusätzen, Baum und Frage; eine statt zwei Firmenzeilen. |
| K2-8 | „gesetzliche“ in Zeile und Baum. |
| K2-9 | Baum beginnt mit dem Schreiben der Behörde; Gemeindeberufung in der Zeile. |
| K2-10 | Nicht zugeordnet (kein RIS-Text gefunden); die Seite sagt das und nennt die Gerichtssuche. |
| K3-1 | Test bindet Sätze, Fragen samt Text, Knoten und Kanten in DOT und SVG; die vier Änderungen werden rot. |
| K3-2 | Unterhalt der Kinder über `ausserStreit`; `sozialZustaendig` wählt aus `Orte` die für die Sache maßgebende Liste; `oertlich_arbeit` und `oertlich_straf` beweisen alle genannten Fälle; keine stillen Ersatzzweige; Mutation neu (siehe Paketbericht). |
| K4-1 | „allgemeinen Gerichtsstand“ in den Zellen ersetzt, Satz heißt `gericht_ausnahmen`, Antwort ergänzt. |

Offen: Zuordnung der Bezirksgerichte zu Landesgerichten; Vorschriften, die Landes- und Oberlandesgerichte einrichten. Keine Änderung an einem veröffentlichten Ergebnis. Mutation: `WAOR` 18 von 18, `ASGG/Zustaendigkeit` 4 von 4, `Gerichte/Diagramm` 20 von 22, `Gerichte/Uebersicht` 120 von 201; die Überlebenden sind nach Durchsicht gleichwertig (Liste im Paketbericht).
