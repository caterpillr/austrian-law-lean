# Review: Kärntner Aufzugsgesetz, Geltung, Verfahren, Personen, Betriebskontrolle, Strafen, 28. 12. 2026

Geprüft: `KtnAG/Geltung.lean`, `KtnAG/Verfahren.lean`, `KtnAG/Personen.lean`, `KtnAG/Betriebskontrolle.lean`, `KtnAG/Strafen.lean`,
die Änderungen in `KtnAG/Betrieb.lean` und `KtnAG/Pruefung.lean` sowie `Fragen/AufzuegeKaernten.lean`.
Zuerst wurden der Gesetzestext, §§ 6, 7 und 16 HBV 2009, frühere Fassungen, die Fragen und die Grenztage für sich gelesen, dann die
Modelle. Einzelne Gegenbeispiele (Befunde 1, 3, 5 (zweiter Teil), 6 und 18) sind mit `#eval` nachgerechnet, die übrigen folgen aus den Definitionen.
Kein neuer RIS-Abruf. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`Personen.praxisNachgewiesen` und `bestellbar`, anderer Nachweis ohne zeitlichen Zusammenhang.** § 15 Abs 3 erlässt nur die
   „Vorlage der in Abs. 2 lit. b vorgeschriebenen Nachweise“, nicht den Satz, dass die Praxis in zeitlichem Zusammenhang mit der
   Ausbildung stehen muss. Im Zweig `praxisart = .andere` wird `zusammenhang` nicht gelesen:
   `bestellbar ⟨2027,1,1⟩ { musterBewerbung with praxisart := .andere, andersNachgewiesen := true, zusammenhang := .nein }` gibt
   `offen`, richtig ist `nein` (feststehend schlägt offen).
   Vorschlag: `zusammenhang.und (if praxisart != .andere then .ja else if andersNachgewiesen then .offen else .nein)`, mit Beispiel.
2. **`Personen.Bewerbung` und `bestellbar`, Studienrichtung fehlt.** § 15 Abs 2 lit a verlangt in Z 1 und 2 „Elektrotechnik oder …
   Maschinenbau oder … vergleichbare Studienrichtung“, in Z 3 eine HTL „elektrotechnischer oder maschinenbautechnischer oder
   vergleichbarer Richtung“. Weder ein Feld noch eine Annahme nennt das. Ein HTL-Abschluss der Richtung Hochbau mit 36 Monaten Praxis
   ist im Modell `ja`. Vorschlag: Pflichtfeld `richtungPasst : Wertung` in `Bewerbung`, in `bestellbar` verknüpft; Docstring von
   `Ausbildung` ergänzen.
3. **`Verfahren.Aenderung` und `wesentlich`, § 6 Abs 5 lit a: Lageänderung ohne Höhenänderung fehlt.** Wesentlich ist „die Änderung der
   Lage der Halte- oder Ladestellen, Höhenänderungen bis 0,25 m bleiben unberücksichtigt“. Unberücksichtigt bleiben nur kleine
   Höhenänderungen. Das einzige Lagefeld ist `lageVerschiebungMm` (Höhenverschiebung). Wird eine Ladestelle in gleicher Höhe an eine
   andere Schachtseite verlegt, bleibt nur `musterKeine`, und `wesentlich … .nein` gibt `nein`, obwohl lit a den Fall nennt.
   Vorschlag: Feld `lageSonstGeaendert : Bool` (Lage anders als in der Höhe), in `genannterFall` aufnehmen.

## Klasse 2: irreführend

4. **`Fragen.frage_htl_als_pruefer`, Antwort zu fest und unvollständig.** „Ja, wenn …“ nennt weder die Richtung des Abschlusses (Befund 2)
   noch § 15 Abs 2 lit b Z 1: Praxis im Aufzugsbau zählt nur, wenn „Tätigkeiten auf folgenden Gebieten nachweislich durchgeführt wurden“
   (Konstruktion und Bemessung, Schaltpläne, Einbau). Drei Jahre im Aufzugsbau belegen das nicht. Außerdem hängt die Bestellung an
   Antrag, Verlässlichkeit und Unabhängigkeit. Vorschlag: Antwort mit „Offen.“ beginnen und diese Bedingungen nennen (Maschinenbau und
   36 Monate genügen nach lit a Z 3 für Ausbildung und Dauer).
5. **`Verfahren.betriebOhneZeugnis`, Altanlagen.** § 7 Abs 3 knüpft an das Prüfzeugnis „nach Abs. 2“, das es nur nach einer
   Abnahmeprüfung (erstmalige Inbetriebnahme, wesentliche Änderung) gibt. § 18 Abs 1 und Art II Abs 2 LGBl. Nr. 47/2011 lassen alte
   rechtskräftige Bewilligungen unberührt. `betriebOhneZeugnis ⟨2027,1,1⟩ true false …` sagt auch für einen 1995 bewilligten,
   unveränderten Aufzug `untersagen := true`. Der Docstring beschränkt das nicht (anders als bei `inbetriebnahmeZulaessig`).
   Im anderen Zweig steht `sperreZulaessig := .nein`, obwohl § 10 Abs 2 eine Sperre aus anderen Gründen zulässt; § 7 Abs 3 schweigt dort
   nur. Vorschlag: Eingabe `neuOderWesentlichGeaendert` (sonst `none`), und im Docstring sagen, dass `.nein` nur § 7 Abs 3 meint, oder
   `none` liefern.
6. **`Geltung.gueterArt`, Steuereinrichtungen fehlen.** Ein betretbarer Lastträger nur für Güter ist nach § 2 lit a Z 3 ein **Aufzug**,
   wenn die Steuereinrichtungen innen oder in Reichweite sind, und nur sonst ein Güteraufzug (lit d). `gueterArt true` gibt immer
   `gueteraufzug`; davon hängen `massgeblicheVerordnung` (ASV 2015 statt MSV 2010), `abstand` und § 10 Abs 2 lit c ab.
   Vorschlag: zweite Eingabe `steuerungInnen` (dann `.aufzug`), oder Name und Docstring auf „setzt lit d voraus“ einschränken.
7. **`Betriebskontrolle`, ‚Befunde‘.** „ein Güteraufzug höchstens alle sieben Tage“ liest sich als Obergrenze der Häufigkeit; § 7 Abs 4
   HBV verlangt „in längstens einwöchigen Abständen“, also **mindestens** wöchentlich. Der genannte Satz `ausstattung_nur_bei_aufzuegen`
   beweist zudem keine der beiden Aussagen, nur die Unabhängigkeit von der Ausstattung. Vorschlag: „spätestens alle sieben Tage“ und auf
   die Beispiele bzw. einen Satz `abstand … .gueteraufzug a = some .laengstensWoechentlich` verweisen.
8. **`Verfahren`, ‚Befunde‘, 25 cm.** „eine Verschiebung einer Haltestelle um höchstens 25 cm allein nicht [wesentlich]“ sagt mehr als
   `verschiebung_bis_25cm_zaehlt_nicht`: Der Satz gibt `w` zurück, die Änderung kann nach § 6 Abs 5 Satz 1 wesentlich sein.
   Vorschlag: „ist kein genannter Fall; es kommt auf den Einfluss auf die Beschaffenheit an“.

## Klasse 3: Lücke oder kleiner

9. **`Geltung.Bestimmung`** hat `p5abs2`, aber kein `p5abs3`. Gerade der Treppenschrägaufzug fällt unter § 5 Abs 3, und § 1 Abs 4 nennt nur
   § 5 Abs 1. `massgeblicheVerordnung … .treppenschraegaufzug` gibt ohne Vorbehalt `msv2010`, der Verweis in Annahme 6 auf
   `bestimmungGilt` hilft nicht. Vorschlag: `p5abs3` ergänzen und im Docstring nennen.
10. **`Strafen.stufe`** nennt keine Annahme zum Anwendungsbereich. Beim privaten Treppenschrägaufzug gelten §§ 8, 11a, 11 Abs 2, 12, 13
    nicht (§ 1 Abs 4), `stufe` straft sie dennoch. Vorschlag: Annahme im Kopf mit Verweis auf `bestimmungGilt`.
11. **`Verfahren.vorpruefungNoetig`** lässt „im Rahmen eines Umbaus oder einer Modernisierung“ (§ 6 Abs 1) weg; eine wesentliche Änderung
    ohne Umbau (etwa nur der Art der Benützung) gibt `ja`. Vorschlag: als Annahme ausweisen oder als Eingabe führen.
12. **`Betriebskontrolle.bremsfangGrundsatz`** hat weder „Modernisierung“ noch „Aufzug oder Hebeeinrichtung“ als Eingabe; `some true` gilt
    im Aufruf auch für Umbauten und Güteraufzüge. `altOhneCE` meint hier nur ASV 1996, in `verbesserungBeiUmbau` MSV oder ASV 1996.
    Vorschlag: beide Eingaben ergänzen, Feldname `vorAsv1996OhneCE`.
13. **`Personen.unternehmenBeauftragbar`** gibt `ja` auch für ein nach § 13 Abs 3 untersagtes Unternehmen. Vorschlag: Eingabe `untersagt`
    oder Hinweis im Docstring.
14. **`Personen.darfEintragen`**: § 8 Abs 4 verlangt, dass Wärter oder Vertreter des Betreuungsunternehmens die Kenntnisnahme des Befundes
    unterschreiben. `darfEintragen … .waerter .sonstige` ist `some false` (und wäre nach § 16 Abs 2 lit d unbefugt). Vorschlag: eigene
    Eintragung `kenntnisnahme` für Wärter und Unternehmen.
15. **`Personen.waerterZuStreichen`** und **`waerterDarfTaetigSein`**: § 12 Abs 4 nennt für fehlende fachliche Eignung nichts; `some false`
    ist nur „nicht nach Abs 4“, das sollte der Docstring sagen (oder `none`). `fachliche_eignung_kein_streichungsgrund` ist `rfl` und steht
    in ‚Befunde‘ und Modultabelle, ohne als Entfaltung ausgewiesen zu sein. `waerterDarfTaetigSein … = some true` prüft § 12 Abs 1 (18 Jahre,
    Eignung) nicht; Verweis auf `Betrieb.waerterBestellbar` ergänzen.
16. **`Geltung.sonst_alles`**: „Für andere Anlagen gelten alle Bestimmungen“ ist zu weit; `bestimmungGilt … false` prüft weder § 1 Abs 5 noch
    die Art (§ 11b nur Aufzüge und Hebeeinrichtungen). Vorschlag: „§ 1 Abs 4 schränkt für andere Anlagen nichts ein“.
17. **`Geltung.ueberwachungsbeduerftig`**: `festeBahn` ersetzt auch „dauerhaft verbunden“ und „festgelegte Ebenen“. § 1 Abs 2 kann so
    gelesen werden, die Lesart steht aber nicht unter ‚Annahmen‘. Vorschlag: ausweisen.
18. **`Geltung.behoerde`** nimmt jede Zahl: `behoerde … 99` gibt `buergermeister`, ebenso §§ 17 bis 19. Vorschlag: außerhalb der
    Paragraphen mit Vollzug `none`.
19. **Art VI Abs 2 LGBl. Nr. 48/2021** (am 1. 6. 2021 anhängige Verfahren nach bisherigem Recht) wirkt auf `bestellbar` und `zuWiderrufen`,
    steht aber nur im Kopf von `Geltung`. Vorschlag: in `Personen` unter ‚Annahmen‘ nennen.

## Klasse 4: Prosa

20. `Strafen.Adressat.sonstige`: „nur lit d, e der Abs 1 und 2“ ist falsch; § 16 Abs 2 lit e betrifft den Aufzugsprüfer. Richtig: Abs 1
    lit d und e sowie Abs 2 lit d.
21. `Strafen.pruefer_nie_hohe_stufe`: „nie“, obwohl der Satz zwei Ausnahmen nennt. Vorschlag: `pruefer_hohe_stufe_nur_abs1_de`.
22. `Verfahren`, ‚Geltungsbeginn‘: „§ 9 ab 1. Juli 2011“; `verstaendigungWegenAenderung` und `behebungsauftrag` rechnen aber erst ab
    1. Jänner 2014.
23. `Verfahren`, ‚Befunde‘: Für die Art der Benützung steht nur ein Beispiel, kein Satz.
24. `Betriebskontrolle`, Beispiel `{ musterVoll with sicherungJederOeffnung := false }`: Türen an allen Öffnungen (Abs 3 Z 1) ohne Tür an
    jeder Öffnung (Abs 2 Z 1) ist unmöglich.
25. `Personen`, ‚Geltungsbeginn‘: Die gespeicherte Fassung vom 1. 1. 2014 enthält die ‚Hebeanlagengruppe(n)‘; ob LGBl. Nr. 3/2014 oder
    48/2021 sie gestrichen hat, zeigen die gelesenen Texte nicht. Vorschlag: „in der Fassung vom 1. Jänner 2014“ oder am Dokument prüfen.
26. `Geltung.Ausnahme.bundesanlage` umfasst auch gewerbliche Betriebsanlagen. Vorschlag: `verkehrsMilitaerGewerbeanlage`.

## Ohne Befund

* **§ 16 Abs 1 lit a bis e und Abs 2 lit a bis f**, Punkt für Punkt gegen den Wortlaut: Adressaten, Verweisstellen und Stufen in
  `Strafen.stufe` stimmen; lit d und e des Abs 1 und lit d des Abs 2 treffen jede Person.
* § 1 Abs 4: die Liste in `giltPrivatemTreppenlift` stimmt. § 1 Abs 5 samt Gegenausnahmen der lit d und j, § 2 lit b (15 cm/s einschließlich)
  und lit g: stimmen.
* § 6 Abs 5 lit b bis n und Abs 6: Schwellen (25 cm, 10 %, 50 mm, Bezug auf die Errichtung) stimmen. § 7 Abs 1 und 2: stimmen.
* § 15 Abs 2 lit a (18, 24, 36 Monate einschließlich), Abs 5 und Abs 10 (1. 3. 2029 nein, 2. 3. 2029 ja): stimmen.
* § 7 HBV: Abstände stimmen; 14. 5. 2027 `ja`, 18. 5. `offen`, 19. 5. `nein`.
* Fragen zu Treppenlift (Nein), Antriebsart (Ja), Hinterlegung (Nein), Leitsystem (Nein) und Strafhöhe (Ja, bis 15 000 Euro): stimmen.
* Prüfblatt: § 15a (bloße Ermächtigung) und § 19 haben keine eigene Wirkung im Modell. „Köpfe (Übergang)“ reicht für § 18 Abs 1, Art II
  Abs 2 LGBl. Nr. 47/2011 und Art VI Abs 2 LGBl. Nr. 48/2021 nicht (Befunde 5 und 19). Nachgesehen in den gespeicherten Trefferlisten:
  VfGH G20/03 (Baurecht), A11/10 (Staatshaftung) und B617/99 (Einkommensteuer) betreffen die modellierten Bestimmungen nach ihren
  Stichworten nicht; das passt zu „nicht bekannt“.

## Erledigung

| Fund | Ergebnis | Änderung |
|---|---|---|
| 1 | behoben | `praxisNachgewiesen` verknüpft den Zusammenhang immer; Beispiel mit anderem Nachweis und `zusammenhang := .nein`. |
| 2 | behoben | Feld `Bewerbung.richtungPasst` (Wertung) in `bestellbar`, zwei Beispiele. |
| 3 | behoben | Feld `Aenderung.lageSonstGeaendert` in `genannterFall`, ein Beispiel. |
| 4 | behoben | Frage antwortet `Offen.` mit den Bedingungen. |
| 5 | behoben | `betriebOhneZeugnis` mit Eingabe `neuOderGeaendert`; sonst `none` (§ 18 Abs 1, Art II Abs 2 LGBl. Nr. 47/2011). |
| 6 | behoben | `gueterArt` mit zweiter Eingabe `steuerungInnen`, Ergebnis `Option Art`. |
| 7 | behoben | Befund: ‚spätestens alle sieben Tage‘. |
| 8 | behoben | Befund: ‚kein genannter Fall‘, die Wertung bleibt. |
| 9 | behoben | `Bestimmung.p5abs3` ergänzt. |
| 10 | behoben | Annahme 3 in `Strafen`. |
| 11 | behoben | Annahme im Docstring von `vorpruefungNoetig`. |
| 12 | behoben | `bremsfangGrundsatz` mit Anlagenart und Modernisierung. |
| 13 | behoben | `unternehmenBeauftragbar` mit Eingabe `untersagt`; Satz, Beispiele und Frage angepasst. |
| 14 | behoben | `Eintragung.kenntnisnahme` und `Person.betreuungsunternehmen`. |
| 15 | behoben | Docstrings auf Abs 4 begrenzt, `rfl`-Satz als ausgewiesen gekennzeichnet. |
| 16 | behoben | Docstring auf § 1 Abs 4 begrenzt. |
| 17 | behoben | Lesart als Annahme 4 in `Geltung`. |
| 18 | behoben | `behoerde` gibt außerhalb der §§ 1 bis 19 `none`. |
| 19 | behoben | Annahme 7 in `Personen` (Art VI Abs 2). |
| 20 | behoben | Kommentar zu `Adressat.sonstige`. |
| 21 | behoben | Umbenannt in `pruefer_hohe_stufe_nur_wiederbetrieb`. |
| 22 | behoben | Kopf von `Verfahren` nennt die Vereinfachung für § 9. |
| 23 | behoben | ‚Art der Benützung‘ aus dem Befund entfernt. |
| 24 | behoben | Beispiel mit unmöglicher Eingabe entfernt. |
| 25 | behoben | Aussage auf die Fassung vom 1. Jänner 2014 begrenzt. |
| 26 | behoben | Umbenannt in `verkehrsMilitaerGewerbeanlage`. |

Nachträglich (Zeitbezug): `Strafen.stufe` hat jetzt selbst einen Stichtag (vor dem 1. Jänner 2014 `none`), die Zuordnung ohne
Zeitbezug heißt `stufeLautText`; die Stichtag-Parameter der übrigen neuen Funktionen heißen einheitlich `stichtag`.
