# Review: Übersichtsseite „Draußen: Zelten, Bäume, Lärm, Betteln“ (2fa6cec4b, Vergleich c4b8a1207)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nicht reif.** Stand der Prüfung: 25. Dezember 2026. Nichts gebaut, nicht mutiert, im Worktree nichts geändert.

## Befunde

### K1: falsche Aussage oder falsches Ergebnis

**B1 Wien, Zelten und Wohnmobil.** „Verboten im Grünland“ unterschlägt die Kampierverordnung. Außerhalb von Campingplätzen sind an öffentlichen Orten **im ganzen Stadtgebiet** verboten: Schlafsäcke auflegen und benützen, Zelte aufstellen, Pkw, Wohnmobile und Wohnwagen zu Wohnzwecken abstellen und darin schlafen. Fundstelle: oesterreich.gv.at, „Campen in Wien“ (Stand 16. 3. 2026); VfGH 3. 10. 2019, V11/2019. Im RIS-Landesrecht ist die Verordnung nicht konsolidiert; den Wortlaut vor dem Einbau bei der Stadt Wien lesen. Wer nach der Seite im Bauland im Camper auf der Straße schläft, tut Verbotenes. Vorschlag: Zelle „Verboten im Grünland; auf öffentlichem Grund in ganz Wien (auch Schlafen im Auto)“, Modul und Test dazu.

**B2 Kärnten, Betteln: „gewerbsmäßig; in organisierter Gruppe“.** § 27 Abs 3 K-LSiG nimmt stilles (passives) Betteln aus. VfGH 30. 6. 2012, G118/11, begründet die Abweisung gerade so: stilles Betteln ist „expressis verbis“ vom Verbot der gewerbsmäßigen Bettelei ausgenommen. `KtnLSiG.Draussen.bettelVerboten` gibt für gewerbsmäßig ohne Rücksicht darauf `.ja`; die Eingaben kennen „still“ nicht. Die Lesart für die Gruppe ist am Wortlaut mitzuprüfen. Vorschlag: Zelle „aufdringlich oder aggressiv; mit Kind unter 14; gewerbsmäßig oder in Gruppe nur, wenn nicht still“; Modul, Satz, Docstring (nennt nur „abgewiesen“, nicht den Grund).

**B3 Kärnten, Zeltlager.** „Ausgenommen sind unter anderem … Zeltlager ohne Gewinnabsicht“. Nach § 15 Abs 2 Z 3, Abs 4 K-NSG gilt das nur für Lager gemeinnütziger Jugendorganisationen, der öffentlichen Jugendbetreuung und öffentlicher Freiluftveranstaltungen, höchstens drei Tage, auf Sport- oder Veranstaltungsflächen, mit Anzeige eine Woche vorher. Eine Gruppe von Freunden liest das als Erlaubnis. Vorschlag: „Zeltlager von Jugendorganisationen und öffentlichen Veranstaltungen (bis drei Tage, mit Anzeige)“. Burgenland „Zeltlager“ ebenso: § 18 Bgld. Camping- und Mobilheimplatzgesetz erfasst nur Jugendorganisationen, öffentliche Jugendbetreuung und öffentliche Freiluftveranstaltungen (teils mit Anmeldung).

**B4 Lärm, Wien: „Ausnahme im Gesetz: Kunst kann ausgenommen sein“.** § 1 WLSG enthält keine solche Ausnahme. Sie ist eine Abwägung nach Art 17a StGG (VfGH B3516/96, so auch der Docstring des Moduls) und gilt nicht nur in Wien. Vorschlag: „Keine im Gesetz genannt“, darunter ein Satz zur Kunstfreiheit für alle Länder.

**B5 Baum-Entscheidungsbaum, Wien.** „Unter 40 cm“ führt zu „Kein Schutz nach dem Baumschutzgesetz“. Ersatzpflanzungen gelten nach § 7 Abs 2 Wiener Baumschutzgesetz als Baumbestand, auch unter 40 cm (`WrBaumSchG.Schutz` nennt das unter „Nicht modelliert“). Vorschlag: Frage „Wurde er als Ersatzbaum gepflanzt?“ oder Blatt und Tabellenzelle ergänzen.

**B6 Kärnten und Vorarlberg, Bäume: nur das örtliche Naturdenkmal.** Kärnten hat daneben Naturdenkmale der Bezirksverwaltungsbehörde (§ 28 K-NSG), Vorarlberg solche durch Verordnung der Bezirkshauptmannschaft (§ 28 GNL). Die Spalte „Wann ein Baum geschützt ist“ ist damit falsch eng; die Fußnote („daneben kann es Naturdenkmale geben“) widerspricht den Zeilen, die nur das Naturdenkmal nennen. Vorschlag: „Als Naturdenkmal (Bezirksbehörde oder Gemeinde)“; in NÖ (§ 12 NSchG), Salzburg (§ 6) und Steiermark „oder als Naturdenkmal“ ergänzen.

### K2: irreführend oder wesentliche Einschränkung fehlt

**B7 NÖ, Erlaubnis „Offen (Raumordnung)“ ist mit einem Abruf lösbar.** § 21 Abs 2 NÖ ROG (LNO40012631): Campingplatz ist eine Einrichtung für mehr als eine Woche **und** mehr als zehn Personen. Mit Zustimmung gilt eine Verordnung nach § 10 PolStG also nicht, außer beides trifft zu. § 6 Z 3 NSchG (Wohnmobil im Grünland außerhalb des Orts) bleibt. `campierVerbot` und `zustimmung_tabelle` anpassen.

**B8 Burgenland ab 1. 1. 2027 (in sieben Tagen).** § 12 Abs 1 neu (LBG40029906): zusätzlich erlaubt sind bei der Behörde angezeigte und nicht untersagte Wohnmobilstellplätze und Mikrocampingplätze. An der Zelle „Erlaubnis ändert nichts“ ändert sich: bloße Erlaubnis weiterhin nicht, eine angezeigte Fläche schon. Die Seite und das Modul haben keinen Stichtag. Vorschlag: Satz unter der Tabelle.

**B9 Burgenland, Garten.** „Freie Landschaft“ ist nach § 12 mit § 11 NG nicht jeder Grund; § 11 stellt Ortsgebiet, Ortsrand sowie Vor- und Hausgärten bei verstreuten Wohnbauten außerhalb (Lesart, am Wortlaut prüfen). Die Spalte „Erlaubnis oder Garten“ sagt für den Garten nichts und lässt ihn als verboten erscheinen. `BgldNG.Draussen.verboten` ignoriert `hausgarten`.

**B10 Nirgends steht, was „freie Landschaft“, „Grünland“, „außerhalb des Orts“ heißt.** Je Land ein Halbsatz (Kärnten § 5: außerhalb geschlossener Siedlungen und ihrer Gärten und Parkplätze; NÖ § 6: außerhalb vom Ortsbereich und Grünland; Wien: Widmung). Ebenso fehlt: einzelne Nacht oder Dauer (OÖ § 70 Abs 2: mehr als 90 Minuten in drei Stunden; Tirol: Nächtigen) und das Schlafen im Pkw (OÖ und Tirol erfasst; Wien B1; sonst nennt das Gesetz nur Wohnwagen und Wohnmobil). Der Titel fragt nach dem Auto.

**B11 Wald.** „Nur mit Zustimmung des Waldeigentümers“ liest sich als ausreichend. Die Landesverbote gelten daneben (Tirol, Wien Grünland, Kärnten, Burgenland). Vorschlag: „… und das Landesrecht darunter“.

**B12 Steiermark, Erlaubnis.** „die Verordnung muss sie ausnehmen“ steht so in § 1 Abs 3 StLSG („insbesondere bei Zustimmung“), entscheidend ist aber die Verordnung der Gemeinde. Vorschlag: „Die Verordnung muss Ausnahmen vorsehen, auch für Ihre Erlaubnis: dort nachsehen.“

**B13 Bäume: Bewilligungen außerhalb der Naturdenkmale fehlen.** Beispiele aus den gelesenen Gesetzen: Vorarlberg § 24 GNL (Bäume beseitigen im Uferstreifen, 50 m an Seen, 10 m an Fließgewässern auch im bebauten Bereich); OÖ § 5 Z 14 NSchG und die Uferschutzbereiche (Gehölzgruppen, Hecken, Ufergehölze); Tirol § 5 und § 8 TNSchG (Gehölze außerhalb eingefriedeter bebauter Grundstücke, Auwald). Ebenfalls nicht genannt: Vogelbrutzeit und Artenschutz, Wald (Forstgesetz), Baubescheid und Bebauungsplan. „Am eigenen Grund“ ist mehr als der Garten. Die Antwort „Nein“ plus „Als Naturdenkmal“ klingt, als sei sonst alles frei. Vorschlag: Kasten vor der Tabelle mit diesen Punkten.
Gemeindeermächtigungen für Baumschutzverordnungen in Burgenland, Kärnten, OÖ, Tirol, Vorarlberg: keine gefunden (Naturschutzgesetze im Volltext, Kärntner Ortsbildpflegegesetz, RIS-Titel „Baum*“ und Suchworte „Baumschutzverordnung“, „Baumbestand Gemeinderat“). Bau- und Raumordnungsgesetze sind nicht durchsucht. Salzburg: § 11 nur Stadt, bestätigt.

**B14 Ersatz „Nicht erfasst“ (fünf Zeilen).** Gelesen: Die Naturdenkmal-Bestimmungen sehen Eingriffsverbot oder Bewilligung vor, keinen Ersatz (OÖ § 16 Abs 3, Tirol § 27 Abs 3, Vorarlberg § 28 Abs 2 mit § 29 Abs 6; Kärnten § 32a Abs 3, 4 und Burgenland über die Schutzbestimmungen). Vorschlag: „Fällen nur mit Bewilligung; Ersatz im Gesetz nicht genannt“ (je Zeile am Wortlaut; OÖ: Eingriffe nur in engen Fällen).

**B15 Bettelspalte „Still betteln: Nicht verboten“.** Gewerbsmäßig ist auch das stille Betteln verboten (Burgenland, NÖ, Wien; Tirol ausdrücklich „es sei denn“). Wer regelmäßig still bettelt, um sich eine Einnahme zu verschaffen, wird bestraft (LVwG Tirol 28. 9. 2015, LVwG-2015/26/1030-7; VfGH G134/10 zu Wien). Vorschlag: „Ja, aber nicht gewerbsmäßig“ und ein Satz, was gewerbsmäßig heißt. In OÖ fehlt ein Satz, warum offen.

**B16 NÖ „aufdringlich“ verkürzt.** § 1a Abs 1 Z 1: „über das bloße **kein Hindernis bildende** Sitzen oder Stehen“. Wer im Weg sitzt, gilt als aufdringlich.

**B17 Tirol „mit Kind unter 14“.** § 10 Abs 1 verlangt „aktive Mitwirkung“. Und Steiermark „mit Tier“ steht unbedingt in der Zelle, gilt aber nur, um den Ertrag zu steigern (Assistenzhunde ausgenommen): in die Zelle. Burgenland § 6 Abs 2: Die Gemeinde kann auch eine vorherige persönliche Anzeige verlangen, das fehlt.

**B18 „Uhrzeiten … kann nur eine Verordnung der Gemeinde bringen.“** Zu weit: Hausordnung, Mietvertrag, andere Vorschriften (Gewerbe, Bau) können Zeiten nennen. Vorschlag: „In diesen Gesetzen steht keine Uhrzeit; fragen Sie bei der Gemeinde nach einer Verordnung.“ Der Satz davor ist belegt (neun Gesetze nach „Uhr“ durchsucht, Treffer nur ohne Lärmbezug).

**B19 Defekter RIS-Link im Baum.** `risUrl` baut für LWI40016878 eine Adresse unter `Bundesnormen` (HTTP 404); die Verweistabelle unter dem Bild verlinkt sie zweimal. Vorschlag: Landesadresse setzen; Test auf die Links in `baum-faellen.dot`.

**B20 Steiermark und Wien, Obstbäume.** „Nussbäume … geschützt“ gilt nur in der Baumschutzzone ab dem Mindestumfang. Wien: Die Vogelkirsche ist kein Obstbaum; die Baumfrage „Ist es ein Obstbaum?“ führt Kirschbaumbesitzer leicht falsch.

### K3: Modell, Test, Beleg

**B21 Eingabe `frei` wird nie mit `false` geprüft.** Kein Satz und kein Beispiel; alle nutzen `freierGrund` mit `frei := true`.
**B22 Lean-Link trägt die Zelle nicht.** Ersatz NÖ, Salzburg, Steiermark (Module sagen selbst „nicht modelliert“ bzw. rechnen ihn nicht); Lärmverordnung OÖ, Bettelverordnung OÖ, Steiermark, Wien und `eigenesGesetz` sind Literale in `Uebersicht.lean`; `baumSchuetzer` Wien ist `.gesetz` ohne Aufruf. Der Paketbericht nennt `WrBaumSchG.Bewilligung.ersatz`, `Uebersicht.lean` importiert es nicht.
**B23 Wertung falsch gebaut.** `NOeNSchG.baumGeschuetzt` gibt `.nein`, wenn „unumgänglich“ verneint wird, obwohl eine kundgemachte Verordnung bis zur Aufhebung gilt. `StLSG.Zelten.verboten` rechnet eine Lesart (gesetzmäßige Verordnung) als sicheres Nein.
**B24 Artefakt im Übersichtsmodul.** `bettelVerbot .steiermark` setzt bei `tier` still auch `umErtragZuSteigern := ja`.
**B25 Entscheidungsbaum.** `wien_wie_gesetz` bindet die Frage nicht an die Funktion (bloße Konjunktion); „40 cm“ im Text kann beliebig geändert werden. Der Docstring behauptet, die Schwelle stamme aus dem Gesetzesmodul.
**B26 Fragen.** `frage_tirol_rasen`: „Uhrzeiten“ und „immer“ deckt der Satz nicht (`laerm .ja .ja`, Ausnahme Bundessache nicht genannt). Rechtsprechung: In den Modulen steht „nicht recherchiert“; mindestens G118/11 (B2), V11/2019 (B1), die VfGH-Entscheidungen zu Ortsverordnungen (V27/2017 Salzburg, V58/2017 Bludenz, V23/2016 Bregenz, E552/2016 Dornbirn, V19/2018 Feldkirch) und LVwG-2025/15/3075-1 (Tirol, Parkplatz) sind einschlägig.
**B27 Docstrings.** `NOeNSchG/Draussen.lean` nennt Ausnahmen in § 6 Z 3 (Flächen des ruhenden Verkehrs), die der geltende Text nicht hat.

### K4: Form

**B28** Satznamen nicht eindeutig: `baumGeschuetzt_nein` in drei Modulen, `jedes_blatt` zweimal; `still_ohne_merkmale` (`rfl`) steht als Schlüsselsatz in der Modultabelle.
**B29** Das Baumbild ist 610 × 394 pt (quer); am Handy auf etwa 40 % verkleinert, Schrift rund 6 px. Hochkant und schmäler. „Offen (Raumordnung)“ ist Amtssprache; „Gemeindebaum“ in der Frage zur Linde ist kein Begriff.

## Tabellen, Zeile für Zeile

Wortlaut in der geltenden Gesamtfassung gelesen. Dokumentnummern über den Seitentest gegen `stand/` geprüft. Wien § 6 (Ersatz) nicht neu gelesen.

| Zeile | Ergebnis |
|---|---|
| Zelt Wald | Wortlaut stimmt; B11 |
| Zelt Burgenland | stimmt für die freie Landschaft bis 31. 12.; B3, B8, B9 |
| Zelt Kärnten | Zellen stimmen; Hinweis B3 |
| Zelt NÖ | Zelt und Wohnmobil stimmen; B7 |
| Zelt OÖ | stimmt (§ 76 Abs 1, 4); auch wenn der Eigentümer selbst ohne Gewinnabsicht campt |
| Zelt Salzburg | stimmt (§ 13; „ändert nichts“ ist Schweigen des § 13, kein ausdrücklicher Wortlaut) |
| Zelt Steiermark | B12 |
| Zelt Tirol | stimmt mit dem Hinweis zum Tourismus; „ändert nichts“ aus § 3 Abs 1 (keine Ausnahme) |
| Zelt Vorarlberg | stimmt (§ 14) |
| Zelt Wien | B1 |
| Baum Burgenland | Naturdenkmal stimmt; B14 |
| Baum Kärnten | B6, B14 |
| Baum NÖ | § 15 stimmt; B6 (Naturdenkmal), B22 |
| Baum OÖ | stimmt (§ 16); B13, B14 |
| Baum Salzburg | § 11 stimmt (Obstbäume außer Walnuss ausgenommen, fehlt); B6, B22 |
| Baum Steiermark | stimmt (§§ 1, 2); B20, B22 |
| Baum Tirol | stimmt (§ 27); B13, B14 |
| Baum Vorarlberg | B6, B13, B14 |
| Baum Wien | stimmt für Bestandsbäume; B5 (Ersatzbäume), B20 |
| Lärm Burgenland | stimmt (§ 3, § 6) |
| Lärm Kärnten | stimmt (§ 2; Verordnung nach Abs 4); „Keine hier erfasst“ → „Keine im Gesetz genannt“ |
| Lärm NÖ | stimmt (§ 1; im PolStG keine Lärmverordnung, nur Alkohol) |
| Lärm OÖ | stimmt (§§ 3, 4); B22 |
| Lärm Salzburg | stimmt (§ 28) |
| Lärm Steiermark | stimmt (§ 1) |
| Lärm Tirol | stimmt (§§ 1, 2) |
| Lärm Vorarlberg | stimmt (§ 1 Abs 2, § 2) |
| Lärm Wien | Grundregel stimmt; B4 |
| Betteln Burgenland | Merkmale stimmen (§ 5); B15, B17 |
| Betteln Kärnten | B2 |
| Betteln NÖ | Merkmale stimmen; B15, B16 |
| Betteln OÖ | stimmt, offene Lesart vertretbar (§ 1a Abs 1 „in dieser Weise“); B15 |
| Betteln Salzburg | stimmt (§ 29) |
| Betteln Steiermark | stimmt mit Hinweis; B17 |
| Betteln Tirol | B15, B17 |
| Betteln Vorarlberg | stimmt (§§ 7, 8) |
| Betteln Wien | Merkmale stimmen am Wortlaut („organisiert“, „gewerbsmäßig“: § 2 Abs 1 lit a); B15 |

„Keine hier erfasst“ kann in Kärnten, NÖ, OÖ, Salzburg, Steiermark und Tirol durch „Keine im Gesetz genannt“ ersetzt werden (Tirol und Burgenland: Vorbehalt für Bundessachen).

## Text außerhalb der Tabellen

Einleitung, Art 118 Abs 6 B-VG, § 364 Abs 2 ABGB, Steiermark-Tier, VfGH G155/10 und G64/11 (ausnahmslose Verbote aufgehoben), „veranlassen oder organisieren“: in Ordnung. Sonst B3, B8, B10, B13, B16, B18, B20. EGMR Lacatus ist für die Seite nicht nötig (nicht nachgelesen).

## Entscheidungsbaum

Kein Pfad endet in „Ja, fällen“. Bild, `.dot` und Lean-Wert stimmen im Aufbau überein; Bild und Tabelle weichen bei Ersatzbäumen nicht ab, sondern sind beide unvollständig (B5). Außerhalb Wiens fehlen Wald, Schutzbereiche und Brutzeit in der Frage „Schützt die Gemeinde …“; nach „nein“ verweist das Blatt auf Gemeinde und Bezirksbehörde, was trägt. „Kein Schutz … Anderes prüfen“ sollte das „Andere“ nennen. B19, B25, B29.

## Module (Wortvergleich)

Keine Funktion hat einen Stichtag (Burgenland ändert sich am 1. 1. 2027). Doppelungen mit `Landespolizeistrafrecht/*`, `OoePolStG`, `WLSG`, `StLSG`: Die Übersicht ruft für OÖ, Steiermark, Wien die vorhandenen Funktionen auf; kein Widerspruch zu `Fragen/PolizeistrafTatbestaende` gefunden. `Sbg/VbgCampG.verboten` enthalten die immer wahre Bedingung „Zelt oder Wohnmobil“.

Grenze je Modul, die kein Beispiel deckt (nicht mutiert, am Code gelesen):

| Modul | ungedeckt |
|---|---|
| BgldLSG | Betteln entgegen Verordnung |
| BgldNG | `frei = false` ergibt nein |
| KtnLSiG | stilles und zugleich gewerbsmäßiges Betteln (B2) |
| KtnNSG | `frei = false` |
| NOeNSchG | Wohnmobil mit `frei = false`; Baum mit Verordnung `.ja` |
| NOePolStG | Betteln entgegen Verordnung |
| OoeNSchG, TirNSchG, VbgNatSchG | erklärt und erfasst ergibt ja |
| OoeTourismusG | Verbot der Gemeinde `.offen` |
| SbgCampG, VbgCampG | Wohnmobil bei Verbot `.ja` |
| SbgLSG | Betteln entgegen Verordnung |
| SbgNSchG | Stadt `true` mit Verordnung `.ja` |
| StLSG.Zelten | Verbot `.offen` |
| StmkBaumSchG | Mindestumfang nicht erreicht; Schalenobst in der Zone geschützt |
| TirCampG | Gemeindeerlaubnis `.offen` |
| TirLPG | Betteln entgegen Verordnung |
| VbgLSG | aufdringlich von Haus zu Haus: keine Bewilligung, sondern Verbot |
| WrNSchG | `frei = false` (Bauland) ergibt nein |

Seitentest: exakter Vergleich über Prüfsummen je Zeile und für den Resttext; Änderungen an der Seite fallen auf. Drei Änderungen, die **nicht** auffielen: (1) `WrNSchG.Campieren.verboten` (ebenso `BgldNG`, `KtnNSG`) ohne `o.frei`; (2) „40 cm“ in Frage, `.dot` und `.svg` auf „30 cm“; (3) in `Fragen/DraussenUebersicht.lean` die Antwort von „Nein“ auf „Ja“. Weiter: In `Uebersicht.campieren` Salzburg nicht mehr die Fachfunktion, sondern `o.gemeindeVerbot` aufrufen.

## Aufteilung, Fehlendes, Ton

Empfehlung: zwei Seiten, „Zelten und Bäume“ (Grund und Natur, gleiche Begriffe: freie Landschaft, Schutzgebiet, Gemeinde) und „Lärm und Betteln“ (Verhalten im öffentlichen Raum, Landes-Polizeirecht). Jeder Abschnitt ist schon für sich lesbar; die Teilung folgt der Sache.

Fehlt, nach Nutzen: (1) Wiener Kampierverordnung; (2) was beim Fällen zusätzlich gilt (Brutzeit, Ufer, Wald, Bauverfahren); (3) Schlafen im Auto; (4) offenes Feuer und Grillen; (5) Burgenland ab 2027; (6) Feuerwerk. Zu viel: die Spalte „Eigenes Baumschutzgesetz“ (zwei Mal „Ja“, als Satz genug).

Ton: Sie-Form, kurz, Betteln ohne Wertung: in Ordnung.

## Fragen, Navigation, Werkzeuge

Fragen: höchstens fünf Sätze, mit Land; Aussagen gedeckt bis auf B26. `FRAGEN_GRUPPE` und `UEBERSICHT_SEITEN` eingetragen, verlinkte Module vorhanden. Alle Exit-Code 0: `stellen.py --streng`, `hinweise.py --nur-fehler`, `kernlogik.py`, `zitate_gate.py`, `check_sources.sh --ohne-tests`, Seitentest (37 Zeilen), `doppelte-saetze.py` (meldet die Namen aus B28).

## Zahl und Liste

K1: 6 · K2: 14 · K3: 7 · K4: 2

- B1 K1 Wien: Kampierverordnung fehlt
- B2 K1 Kärnten: stilles gewerbsmäßiges Betteln ist ausgenommen
- B3 K1 Zeltlager-Ausnahme Kärnten/Burgenland viel zu weit
- B4 K1 Wien: Kunst-Ausnahme steht nicht im Gesetz
- B5 K1 Baum: Wiener Ersatzbäume unter 40 cm geschützt
- B6 K1 Kärnten/Vorarlberg: Naturdenkmal der Bezirksbehörde fehlt
- B7 K2 NÖ Erlaubnis lösbar
- B8 K2 Burgenland ab 2027
- B9 K2 Burgenland Garten
- B10 K2 Begriffe, Dauer, Auto
- B11 K2 Wald: Landesverbote daneben
- B12 K2 Steiermark Erlaubnis
- B13 K2 Bewilligungen und Brutzeit bei Bäumen
- B14 K2 „Nicht erfasst“ beim Ersatz
- B15 K2 gewerbsmäßiges stilles Betteln
- B16 K2 NÖ „kein Hindernis bildende“
- B17 K2 Tirol Kind, Steiermark Tier, Burgenland Anzeige
- B18 K2 „kann nur eine Verordnung“
- B19 K2 RIS-Link 404
- B20 K2 Obstbäume
- B21 K3 `frei = false` ungeprüft
- B22 K3 Lean-Link trägt Zelle nicht
- B23 K3 Wertungen NÖ-Baum, Stmk-Zelten
- B24 K3 Tier-Artefakt
- B25 K3 Baumfrage nicht gebunden
- B26 K3 Frage und Rechtsprechung
- B27 K3 falscher Docstring NÖ
- B28 K4 Satznamen
- B29 K4 Bild am Handy, Wortwahl

**Urteil: nicht reif.**

## Erledigung

Stand 26. Dezember 2026. Inoffiziell, keine Rechtsauskunft. Die Befunde wurden am Normtext geprüft; alle haben getragen.

| Befund | Erledigung |
|---|---|
| B1 | Neues Modul `WrKampierV.Verbot`; Zelle Wien nennt den öffentlichen Grund in ganz Wien, eigene Spalte ‚Schlafen im Auto‘. Wortlaut aus dem Antrag des VGW an den VfGH (VGW-001/016/2971/2018) und oesterreich.gv.at; die Verordnung hat keine RIS-Dokumentnummer und keinen Stand-Eintrag. |
| B2 | `KtnLSiG`: Gewerbsmäßigkeit und Gruppe nur bei nicht stillem Betteln; Zelle und Sätze angepasst, G118/11 mit Grund. |
| B3 | Ausnahmen für Zeltlager mit allen Bedingungen auf der Seite (Kärnten und Burgenland). |
| B4 | ‚Keine im Gesetz genannt‘; Satz zur Kunstfreiheit über der Tabelle für alle Länder. |
| B5 | Neues Modul `WrBaumSchG.Draussen`; Frage nach dem Ersatzbaum im Entscheidungsbaum und in der Tabelle. |
| B6 | Beide Stellen (Behörde und Gemeinde) je Zeile; `baumSchuetzer` ist eine Liste. |
| B7 | § 21 Abs 2 NÖ ROG: Zustimmung hilft, außer beim Lager über eine Woche mit mehr als zehn Personen. |
| B8 | `BgldNG` mit Stichtag; Satz mit beiden Rechtslagen auf der Seite. |
| B9 | Garten im Ortsgebiet keine freie Landschaft, bei Häusern draußen offen. |
| B10 | Liste ‚Was die Begriffe in jedem Land heißen‘; Spalte ‚Schlafen im Auto‘. |
| B11 | Waldzeile: ‚und das Landesrecht darunter‘. |
| B12 | Steiermark: ‚Die Verordnung muss dafür eine Ausnahme vorsehen: dort nachsehen.‘ |
| B13 | Kasten vor der Baumtabelle (Ufer, Wald, Schutzgebiete, Brutzeit, Bauverfahren, Miete und Nachbarn). |
| B14 | ‚Fällen nur mit Bewilligung; Ersatz dort nicht genannt‘ (Oberösterreich: nur in engen Fällen). |
| B15 | ‚Still betteln‘ nennt je Land die Einschränkung; ein Satz, was gewerbsmäßig heißt. |
| B16 | ‚kein Hindernis bildende‘ mit dem Satz zum Sitzen im Weg. |
| B17 | Tirol: aktive Mitwirkung; Steiermark: Tier nur zur Ertragssteigerung; Burgenland: persönliche Anzeige. |
| B18 | Wie vorgeschlagen; dazu ein Satz zum Zivilrecht bei Nachbarlärm (§ 364 Abs 2 ABGB). |
| B19 | `risUrl` wählt die Anwendung nach der Dokumentnummer; der Seitentest prüft alle `.dot`-Links. Unter den schon vorhandenen Bildern war nur `baum-faellen` betroffen. |
| B20 | Obstbäume je Land (Steiermark, Wien mit Vogelkirsche, Stadt Salzburg). |
| B21 | Sätze für `frei = false`. |
| B22 | Gemeindeverordnungen, Ersatz und Schützer kommen aus den Fachmodulen. |
| B23 | NÖ-Baum ohne ‚unumgänglich‘; Steiermark-Zelten bei Zustimmung offen. |
| B24 | Tier und Ertragssteigerung getrennt. |
| B25 | `wien_wie_gesetz` für jeden Umfang und jede Baumart; Schwelle aus `schwelleCm`, im Test auch gegen Bild und Seite. |
| B26 | Frage zu Tirol neu gefasst; Rechtsprechung in den Modulen, Entscheidungen im RIS gelesen. |
| B27 | Docstring berichtigt. |
| B28 | Satznamen eindeutig; `grundfall_passiv` statt `still_ohne_merkmale`. |
| B29 | Bild hochkant (330 × 513 pt, neun Kästen); außerhalb Wiens ein Blatt ‚fragen‘; Wortwahl berichtigt. |

Die Lücken der Modultabelle sind durch Sätze geschlossen.

### Mutationsprobe

`tools/mutiere.py -j 1`. Landesmodule (Sätze auch in der Übersicht): 108 Mutanten, 106 getötet, 1 ungültig, 1 überlebt
(`gemeindeKannAnzeigeVerlangen`, jetzt vom Seitentest gebunden). `WrKampierV` und `WrBaumSchG.Draussen`: nach dem Satz zur
Datumsgrenze alle gültigen getötet (10 und 5). `Draussen.Begriffe`: 10 von 10. `Draussen.Uebersicht`: 70 gültig, 43 getötet,
27 gleichwertig: der Stichtag um Tag oder Jahr verschoben; `getD`-Ersatzwerte, die nie greifen; vertauschte Argumente der
symmetrischen Lärm-Verknüpfung; das Kind-Geburtsdatum unter 14; `lage` mit anderer Zustimmung oder offenem Gemeindeverbot;
Eingaben, die das Ergebnis nicht ändern (Anzeige vor 2027, Kunst ohne überwiegendes Interesse, Veranlassen bei Betteln um Geld,
‚passiv‘ bei aufdringlichem Betteln). `DiagrammBaum`: 24 gültig, 22 getötet; `Baum.kind` bei ‚offen‘ (die Pfeile fragen nur
‚ja‘ und ‚nein‘) und die Kastenform der ersten Frage sind nur Darstellung.

### Offen

* Den Wortlaut der Antworten in den Fragen-Docstrings prüft kein Test.
* Für mehrere Naturschutz-Bestimmungen fehlen `@key`-Marken (Normtext nicht im Zwischenspeicher, Abruflimit); sie sind im Kopf
  der Module genannt, die Dokumentnummern stehen in `stand/`.
* Offenes Feuer, Grillen und Feuerwerk fehlen weiterhin (nicht Teil des Auftrags).
