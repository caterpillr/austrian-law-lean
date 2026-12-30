# Review: Bgld. HKG, Überprüfung, Mängelfristen und Strafen (`BgldHKV/Feuerungsanlagen`, `Maengel`, `Strafen`, `Fragen/BgldHeizung`)

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-bgld-feuerungsanlagen-pruefung-pr.md`.

**K1: 4 · K2: 2 · K3: 3 · K4: 3**

Zuerst wurden Antworten und Grenztage nur aus dem Gesetzestext bestimmt, dann mit dem Code verglichen. Die Grenztage (4 Wochen, 56 Tage, 84 Tage
minus Nachfrist, 250 Stunden, 26/50/400 kW, 1/20 MW, 70/290 kW, 12 kW, 28./29. September 2021) stimmen, außer in den Funden unten. Inoffiziell,
keine Rechtsauskunft.

## K1 (falsches oder zu sicheres Ergebnis)

**K1-1 `Feuerungsanlagen.einfachAbstand`, `Strafen.z20`: Einzelraumheizgeräte werden wie Heizkessel wiederkehrend geprüft.**
§ 26 Abs 1 verlangt nur „einer erstmaligen Überprüfung“; § 26 Abs 3: „Einzelraumheizgeräte, die mehrere Aufstellungsräume beheizen, sind ebenfalls
nur einer einfachen Überprüfung im Sinne des Abs. 1 und 2 … zu unterziehen. Bei dieser erstmaligen Überprüfung …“. Die frühere Fassung sagte für
Ein-Raum-Geräte ausdrücklich, sie seien „nicht wiederkehrend prüfpflichtig“. `Anlage` hat kein Merkmal dafür, ein Gasraumheizgerät mit 15 kW
bekommt `jahre 4`, und `z20` gibt für die versäumte Wiederholung `ja`. „Nicht modelliert“ nennt nur § 26 Abs 2 bis 4.
Vorschlag: Feld `einzelraumheizgeraet`; dann `keiner` (oder ein offener Ausgang, weil § 25 Abs 1 allgemein „wiederkehrend“ sagt), in `z20` bei
wiederkehrender Überprüfung nicht `ja`.

**K1-2 `Maengel.hoechstfristTage`, `sanierungRechtzeitig`, Satz `andere_maengel_grenze`: acht Wochen auch ab 100 kW.**
§ 32 Abs 5b: „Abweichend von Abs. 1 und 5a sind bei Anlagen mit einer Brennstoffwärmeleistung ab 100 kW die erforderlichen Maßnahmen so rasch zu
setzen, dass die Emissionsgrenzwerte ohne vermeidbare Verzögerungen wieder eingehalten werden.“ `hoechstfristTage .emission false 5000000` gibt
`some 56` (im Satz so behauptet), `sanierungRechtzeitig` kennt keine Leistung. Das widerspricht `hoechstfrist` und dem Befund im Modulkopf.
Vorschlag: Ab 100 kW beim Emissionsmangel `none` bzw. `offen`; Leistung als Eingabe von `sanierungRechtzeitig`.

**K1-3 `Maengel.hoechstfrist`, Satz `ab_hundert_kw`: § 32 Abs 5b auch für andere Mängel.**
§ 32 Abs 5b handelt nur davon, „dass die Emissionsgrenzwerte … wieder eingehalten werden“. `Bescheidlage` hat keine Mangelart; ein anderer Mangel
bei 150 kW (§ 32 Abs 2, unter 1 MW) bekommt `ohneVermeidbareVerzoegerung`, obwohl § 32 Abs 5a „höchstens acht Wochen“ sagt. Der Doc-Kommentar
„was immer sonst vorliegt“ behauptet mehr, als der Text trägt.
Vorschlag: `Mangel` in `Bescheidlage`; Abs 5b nur beim Emissionsmangel.

**K1-4 `Feuerungsanlagen.fensterUmfassend`: am Monatsletzten `nein` statt `offen`.**
Für die obere Grenze wird nur `spaetester.plusMonate 3` gerechnet. Beim spätesten Zeitpunkt 30. April 2027 ergibt der 31. Juli `nein`, beim
28. Februar 2027 der 31. Mai `nein`. Nach der Zählweise Monatsletzter auf Monatsletzter, die das Modul für die anderen Grenzen offen hält
(`dreiMonateVor`, `einMonatNach`), liegt der Tag noch im Fenster.
Vorschlag: beide Zählweisen auch für die drei Monate nachher; dazwischen `offen`, Beispiel dazu.

## K2 (zu sicher, irreführend)

**K2-1 `Maengel.behoerdenfristEnde`: ein festes Datum, obwohl der Kopf den freien Tag offen nennt.**
„Lesarten“: „Die Wochenfristen sind Fristen zum Handeln: Fällt ihr Ende auf einen freien Tag, ist der Zeitraum bis zum verschobenen Tag `offen`.“
Die Funktion gibt bei § 32 Abs 5a immer den rechnerischen Tag.
Vorschlag: ein Ende mit zwei Tagen (oder eine Funktion „rechtzeitig am Tag“ als `Wertung`).

**K2-2 `Strafen`, Befund zu 12 kW: § 2 Abs 1 Z 6 fehlt.**
Dass § 35 Abs 1 „ab 12 kW“ und § 51 Abs 1 Z 30 „mehr als 12 kW“ sagt, stimmt. Aber auch der Geltungsbereich in § 2 Abs 1 Z 6 nennt „Klimaanlagen
mit einer Nennleistung von mehr als 12 kW“. „Ist zu überprüfen“ für genau 12 kW ist damit nicht so sicher, wie der Befund es sagt.
Vorschlag: § 2 Abs 1 Z 6 im Befund nennen (Spannung innerhalb des Gesetzes).

## K3 (Lücke)

**K3-1 `Feuerungsanlagen`: Zeitfenster der einfachen Überprüfung fehlt.** § 27 Abs 1: „innerhalb von drei Monaten vor oder innerhalb von einem Monat
nach“. Es steht weder im Modell noch unter „Nicht modelliert“. Vorschlag: ergänzen oder dort nennen.

**K3-2 Alle drei Module: § 2 Abs 3 fehlt.** Bei Anlagen, die gewerbe-, abfall- oder elektrizitätsrechtlich genehmigungspflichtig sind, beschränkt
sich das Gesetz auf das Inverkehrbringen und „die Überprüfung von Heizungsanlagen“. Mängelfristen, Lärm, Inspektion und Klimaanlagen werden ohne
diese Voraussetzung beantwortet. Vorschlag: als Annahme im Kopf nennen.

**K3-3 `Maengel`: mittelgroße Anlagen.** § 46 Abs 5 („so schnell wie möglich“) und § 47 Abs 1 („innerhalb einer festgesetzten angemessenen Frist“)
regeln Mängel an mittelgroßen Feuerungsanlagen. `hoechstfristTage .anderer` gibt ab 1 MW `none`, der Doc-Kommentar sagt, die Bestimmungen nennten
keine Frist. §§ 46 und 47 stehen nicht unter „Nicht modelliert“. Vorschlag: nennen und den Doc-Kommentar auf § 32 beschränken.

## K4 (Text)

**K4-1 `Fragen.BgldHeizung.frage_bgldheizung_meldung`:** „eine neue Heizung“ kann eine Wärmepumpe oder Fernwärme sein; § 23 Abs 2 betrifft nur
Feuerungsanlagen und Blockheizkraftwerke. Vorschlag: „einen neuen Heizkessel“.

**K4-2 `Feuerungsanlagen`, „Geltungsbeginn“:** Zwischen den genannten Fassungen und dem 29. September 2021 lagen weitere (§ 27: `LBG40022285`,
`LBG40023129`; § 28: `LBG40022291`). Auch dort gelten für Gas unter 26 kW drei Jahre; das Fenster lautete „eines Monats vor oder innerhalb von drei
Monaten nach“. Vorschlag: nennen.

**K4-3 Inkrafttreten des § 36a:** Die neuen Module sagen 24. November 2026 (so das RIS-Feld Inkrafttretensdatum), das bestehende Modul
`BgldHKV/Ueberpruefung` sagt 25. November 2026 (das ist „Im RIS seit“). Vorschlag: dort angleichen.

## Geprüft und bestätigt

* § 51 Abs 1 Z 20 nennt § 26 Abs 5, § 26 hat vier Absätze; Z 34 nennt § 37 Abs 10, § 37 hat neun (derselbe Verweis steht in § 38 Abs 3 Z 2 lit c).
* Der Schlussteil des § 28 Abs 1 ist so verstümmelt wie zitiert.
* Gas unter 26 kW bis 28. September 2021 drei Jahre; Ausfallreserve früher mit „oder“; § 26 früher fünf Absätze; § 36a früher zwölf Jahre;
  § 51 Abs 1 Z 30 früher ohne Wärmepumpe.
* Die übrigen Fragen beginnen richtig mit Ja oder Nein.
* Rechtsprechung: Die Abfrage mit den Suchworten „Bgld HKG“ (Lvwg, Entscheidungstexte) wiederholt, 0 Treffer. Eine zusätzliche Abfrage „Burgenland
  Feuerungsanlage“ (Lvwg) ergab 3 Treffer, davon einer aus dem Burgenland (E 178/10/2023.001/002, Normen nach der Trefferliste: Bgld. KehrG 2022;
  nicht gelesen).
* Nebenbei: § 33 Abs 3 Z 3 sagt „weniger als 250 Stunden“, § 25 Abs 2 Z 1 „nicht mehr als 250 Stunden“; bei genau 250 Stunden folgt das Modell
  § 25.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K1-1 Einzelraumheizgeräte | behoben: Eingabe `einzelraumheizgeraet`; wiederkehrend `offen`, auch in `z20` |
| K1-2 acht Wochen ab 100 kW | behoben: `hoechstfristTage` `none`, `sanierungRechtzeitig` und `z27` `offen` ab 100 kW |
| K1-3 § 32 Abs 5b nur Emissionsmangel | behoben: `Bescheidlage.mangel` |
| K1-4 Monatsletzter im Fenster | behoben mit beiden Zählweisen und Beispielen in `umfassend_fenster` |
| K2-1 Ende an freiem Tag | behoben: `behoerdenfrist` gibt eine `Wertung` |
| K2-2 § 2 Abs 1 Z 6 | im Befund von `Strafen` genannt, die Pflicht bei genau 12 kW als zweifelhaft bezeichnet |
| K3-1 Fenster des § 27 | unter „Nicht modelliert“ |
| K3-2 § 2 Abs 2 und 3 | als Annahme unter „Nicht modelliert“ |
| K3-3 mittelgroße Anlagen | unter „Nicht modelliert“, Aussage auf § 32 beschränkt |
| K4-1 bis K4-3 | Frage, Geltungsbeginn und Datum des § 36a berichtigt |
| Prüfblatt | Zeilen zu §§ 2, 26 und 44 bis 47 berichtigt; die zusätzliche Entscheidung gelesen (Kehrgesetz, nicht einschlägig) |
