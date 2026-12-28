# Review Jagd: Abschuss und Verbote, Niederösterreich und Oberösterreich

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser. Zuerst wurden nur Gesetzestext, Fragen und Signaturen gelesen und die Fragen samt Grenztagen selbst beantwortet, dann der Code verglichen. Die vier Module bauen, `tools/zitate.py` meldet „OK“. Die Grenztage aus Prüfblatt Abschnitt 4 (NÖ, OÖ) stimmen mit der eigenen Rechnung überein. Die Grenzbeispiele unten sind aus den Definitionen von Hand gerechnet.

Pfade: `NA` = AustrianLawLean/NOeJagdG/Abschuss.lean, `NV` = AustrianLawLean/NOeJagdG/Verbote.lean, `OA` = AustrianLawLean/OoeJagdG/Abschuss.lean, `OV` = AustrianLawLean/OoeJagdG/Verbote.lean, `F` = AustrianLawLean/Fragen/JagdAbschussNoeOoeBgldVbg.lean.

## Befunde

### K1 (falsches Ergebnis)

**K1-1. OÖ: Hirsche der Klasse I und II sind nicht „ohne Plan“ frei.** OA `hirschFrei`, F `frage_ooe_hirsch`.
§ 45 Abs 2 Satz 1 nennt als vom Plan unabhängig nur „Rotwild (Schmalspießer, Kahlwild und Hirsche der Klasse III)“. Satz 2 ist eine zusätzliche Schranke („Dies jedoch unter der Voraussetzung, dass ein Hirsch der Klasse I bzw. II erst dann entnommen werden darf, wenn …“). Er befreit die Klassen I und II nicht vom Plan nach Abs 1. Docstring („ein Hirsch der Klasse I oder II ohne Plan entnommen werden“) und Frage („Darf ich jetzt einen Hirsch der Klasse I ohne Abschussplan erlegen? … wäre es erlaubt“) sagen das Gegenteil. In § 1 bis § 8 der Oö. Abschussplanverordnung 2024 wurde dafür keine Grundlage gefunden. Vorschlag: „ohne Plan“ streichen; die Funktion sagt, ob die Schranke des Satzes 2 erfüllt ist, der Abschuss selbst braucht den Plan.

**K1-2. OÖ: Eine Bewilligung nach Z 5 erlaubt Nachtzielhilfen für jedes Wild und jede Person.** OV `nachtzielhilfeErlaubt`.
`bewilligungZ5 = true` gibt immer `true`; das Beispiel `.rehwild 5 false true` hält das fest. § 60 Abs 1 Z 5 lässt die Bewilligung nur für Rotwild zu (grundsätzlich Kahlwild), Abschuss nur durch den Jagdausübungsberechtigten oder sein Jagdschutzorgan, und die Waffe nur, wenn die Bewilligung sie erlaubt. Vorschlag: eigene Wildart Rotwild, Eingaben für Schützenkreis und erlaubte Waffe; sonst `false`.

**K1-3. NÖ: Fangschuss mit Posten oder gehacktem Blei gilt als nicht verboten.** NV `Schuss.schrot`, `munitionVerbot`, `schrotBewilligungGreift`.
Das Feld `schrot` fasst Schrot, Posten und gehacktes Blei zusammen. § 95 Abs 1 Z 2 nimmt nur Fangschüsse „auf Schalenwild mit Schrot“ aus und erlaubt die Bewilligung nur für Schrot. `munitionVerbot .rehwild false ⟨true, false, 0, 0, true, 0, false⟩` gibt auch für Posten `false`; ebenso greift eine Schrotbewilligung für Posten ab 4 mm. Vorschlag: Munitionsart als eigener Typ.

**K1-4. NÖ: Haarraubwild nach Anhang V lit a lässt sich nicht richtig eingeben.** NV `Wild.haarraubwild`, `faustfeuerFangschussAusgenommen`, `jagdhilfeVerboten`.
Der Konstruktor schließt diese Arten aus (richtig für § 95 Abs 1 Z 4). § 95 Abs 2 nimmt den Faustfeuerfangschuss aber auf alles Haarraubwild aus. Wer ein solches Tier (nach Kenntnis des Prüfers etwa Iltis oder Baummarder, hier nicht in der Richtlinie nachgelesen) als `.raubwildSonst` eingibt, bekommt beim Fangschuss `false` statt ausgenommen; als `.haarraubwild` wird die Jagdhilfe fälschlich erlaubt. Vorschlag: eigener Konstruktor.

**K1-5. NÖ: `munitionVerbot` kennt die Ausnahme des § 95 Abs 2 nicht.** NV `munitionVerbot`.
Ein Fangschuss mit der Faustfeuerwaffe (Hülse unter 40 mm, ab 250 J und 8,5 mm) auf Schalenwild ist von „diesen Verboten“ ausgenommen; `munitionVerbot` gibt trotz `fangschuss = true` `true`. Die Ausnahme steht nur in der getrennten Funktion, ohne Hinweis am Doc. Vorschlag: Waffenart als Eingabe oder eine zusammengesetzte Funktion. Die Ausnahme für Langwaffen beim Fangschuss auf Schwarzwild in Kastenfallen (Abs 2) fehlt ganz und steht auch nicht unter „Nicht modelliert“.

**K1-6. NÖ: § 82 kann die Abweichungen nach § 83 Abs 3 außer Kraft setzen.** NA `ueberschreitungErlaubt`, `klassenTauschErlaubt`; Prüfblatt Zeile „80, 82“.
§ 82: Die Behörde hat unter den dort genannten Gründen „die nach § 83 Abs. 3 Z 1 und 2 bestehende Abschußmöglichkeit außer Wirksamkeit zu setzen“. Dafür gibt es keine Eingabe; beide Funktionen geben dann `true`. Das Prüfblatt führt § 82 nur als Ermessen. Vorschlag: Pflichtfeld bzw. Parameter „nach § 82 außer Wirksamkeit gesetzt“.

**K1-7. OÖ: `planNoetig` übergeht § 45 Abs 2.** OA `planNoetig`.
Für Kahlwild, Schmalspießer und Hirsche der Klasse III in Wechselwildgebieten oder außerhalb der Kerngebiete ist kein Plan nötig; die Funktion kann das nicht ausdrücken und antwortet `true`.

### K2 (irreführende Aussage)

**K2-1. OÖ: Die Zweiwochenfrist wird auf jedes tot aufgefundene Schalenwild erstreckt.** OA `meldungSchalenwild` (Docstring „zwei Wochen ab Abschuss oder Auffinden“).
§ 46 Abs 1 Satz 1 nennt den Abschuss von Schalenwild und Schwarzwild, beim Auffinden nur „jedes tot aufgefundene Stück Schwarzwild“. Für ein tot gefundenes Reh ordnet Satz 1 nichts an.

**K2-2. OÖ-Kopf nennt eine Eingabe, die es nicht gibt.** OV, „Nicht modelliert“: „Eingabe `beutegreiferOderSchwarzwild`“. Kein Name dieser Art existiert. Außerdem fehlt in `nachtAusgenommen` und `Wild` das „für die Sicherheit von Menschen gefährliche Wild“ des § 57 Abs 1, das § 60 Abs 1 Z 5 mit erfasst.

**K2-3. „Für frühere Tage geben die Funktionen `none`“ stimmt nicht.** OV, Abschnitt „Geltungsbeginn“: Keine Funktion dort gibt `none`, es gibt nur `modelliert : Bool`. In NV rechnet nur `nachtverbotAm` mit Datum, in NA und OA nur die Fristfunktionen. Vorschlag: „die Funktionen mit Datum“.

**K2-4. Docstrings sagen mehr als die Sätze.** NA `unterschreitung_verstoss` („Genau die verfügte Zahl ist nie ein Verstoß“ ist nicht bewiesen). NV `jagdhilfe_auf_rehwild_immer_verboten` („Außer Schwarz- und Haarraubwild gibt es keine Ausnahme“, bewiesen nur für Rehwild).

**K2-5. OÖ: Beim Bleischrot fehlt die Jagd in Feuchtgebieten.** OV `bleischrotVerbot`.
§ 60 Abs 1 Z 15 lit b verbietet das Mitführen „während der Jagd in Feuchtgebieten oder auf dem Weg zur Jagd in Feuchtgebieten“. Wer 50 m neben einem Feuchtgebiet eine andere Jagd ausübt und nichts verschießt, erhält `true`. Weder Signatur noch Docstring nennen die Voraussetzung.

### K3 (Lücke)

**K3-1.** OA `spaetestens1Juni`: § 45 Abs 3 Satz 2 verlangt die Anzeige „spätestens drei Tage nach der frühestmöglichen Begehung“ und nur bei witterungsbedingt nicht möglicher Begehung. Ein `.ja` am 31. Mai ist ohne diese Eingaben nicht belegt. Der Kopf sagt nur „wird nur als `spaetestens1Juni` geführt“.

**K3-2.** OA `planGeltung`: Am Ende der acht Wochen hängt eine Handlung (Bescheid); die Lesart „keine Verschiebung“ entscheidet fest. Nach AGENTS.md 3.2 (Fristen) gehört bei freiem letztem Tag ein offener Ausgang hin, oder ein Satz zeigt den Unterschied zur Gegenlesart. „Tag des Bescheids“ sollte außerdem sagen, ob Erlassung (Zustellung) gemeint ist.

**K3-3.** NA `Vorlage`: kein Feld für Wildgehege, obwohl § 81 Abs 1 letzter Satz und § 83 Abs 7 sie ausnehmen; ein Plan dafür „gilt“ im Modell.

### K4 (Prosa)

- OV Docstring `posten_auf_schwarzwild`: „Posten auf Schwarzwild erlaubt das Verbot nicht zu, Schrot schon.“ ist unverständlich.
- NV Befunde: „Seit der geltenden Fassung beginnt die Nacht 60 Minuten“ behauptet, die Änderung komme mit der Fassung von 2026. Belegt ist nur, dass die Entscheidung von 2004 noch 90 Minuten nennt.
- OA `meldungSonstige`: „am 15. des Folgemonats“ als „bis zum 15.“ gelesen, ohne die Lesart zu nennen.
- F `frage_noe_nachtziel`: Das „Nein“ gilt für die Nachtzeit und außerhalb eines festgestellten Seuchenfalls; beides steht nicht in der Frage oder Antwort. F `frage_ooe_posten`: „Ja beim Wildschwein“ besser „nach Z 1 nicht verboten“.

## Prüfblatt

- „80, 82: nicht modelliert (Inhalt, Ermessen)“: für § 82 unzutreffend, siehe K1-6.
- „OÖ § 57: wirkt, Eingabe“: die Eingabe gibt es nur als Konstruktoren; das gefährliche Wild fehlt (K2-2).
- „NÖ §§ 1 bis 3: kein Einfluss, Art ist Eingabe“: nachgelesen (§ 3), für die gerechneten Regeln nachvollziehbar.
- Rechtsprechungsabfrage wiederholt (VwGH): ‚JagdG OÖ 2024 §46‘ 0 Treffer, ‚§45‘ 1 Treffer (Ra 2025/03/0022). Bestätigt.
- In der OÖ-Tabelle fehlen Zeilen für §§ 42 und 47 bis 55.

---

# Review Jagd: Abschussplan und Verbote, Teil Burgenland und Vorarlberg

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten (zweiter Leser).

**Ergebnis: so nicht mergen.** K1: 4, K2: 4, K3: 4, K4: 3.
Umfang: `AustrianLawLean/BgldJagdG/Abschuss.lean`, `AustrianLawLean/BgldJagdG/Verbote.lean`, `AustrianLawLean/VbgJagdG/Abschuss.lean` und die
Fragen zu Burgenland und Vorarlberg in `AustrianLawLean/Fragen/JagdAbschussNoeOoeBgldVbg.lean`.
Vorgehen: zuerst eigene Antworten aus Normtext, Fragen und Signaturen, dann Vergleich mit dem Code. Die drei Module bauen mit `--wfail`; die
unten genannten Funktionswerte sind mit `#eval` nachgerechnet. Die Zitate der drei Dateiköpfe stehen wörtlich in den gelesenen Texten.

## K1: falsches Rechtsergebnis

### K1.1 Umfriedete Eigenjagdgebiete gibt es seit 1. Februar 2023 nicht mehr
`BgldJagdG.Abschuss.planNoetig`: `planNoetig .rehwild true = false`.
§ 170 Abs 3a: Umfriedete Eigenjagdgebiete, die vor dem Inkrafttreten bewilligt oder als bestehend zur Kenntnis genommen waren, „sind mit
1. Februar 2023 aufzulassen“. Neue kann es nach § 10 Abs 3 nicht geben.
VwGH 25. 6. 2025, Ra 2025/03/0050 (ECLI:AT:VWGH:2025:RA2025030050.L01): Die Auflassung erfolgte ex lege, auch wo die Einfriedung noch steht.
Zweiter Rechtssatz desselben Erkenntnisses (ECLI:AT:VWGH:2025:RA2025030050.L02): Die nicht formell aufgehobenen Sonderbestimmungen begründen
für faktisch weiter umfriedete Gebiete keine Sonderbehandlung bei der Abschussplanung.
Wer das Feld für ein eingezäuntes Gebiet auf `true` setzt, bekommt „kein Plan nötig“. Die Entscheidung steht unter ‚JagdG Bgld 2017 §82‘, also
in der Abfrage, die das Prüfblatt mit ‚keine Abweichung von den Lesarten‘ führt.
Vorschlag: Parameter streichen (oder ohne Wirkung mit Satz `planNoetig w true = planNoetig w false`), Ra 2025/03/0050 und § 170 Abs 3a in den
Kopf; der Satz des § 82 Abs 1 über umfriedete Gebiete als Spannung.

### K1.2 Verfolgungsverjährung ohne § 33 Abs 2 AVG
`BgldJagdG.Abschuss.verfolgbar`. `verfolgbar ⟨2027,1,30⟩ ⟨2028,1,31⟩ = false`; der 30. Jänner 2028 ist ein Sonntag, die Frist endet am Montag,
dem 31. Jänner. Der VwGH wendet § 33 Abs 2 AVG auf die Verjährungsfristen des § 31 VStG an (Belege im Kopf von
`AustrianLawLean/VStG/Verjaehrung.lean`, etwa VwGH Ra 2021/17/0092).
Vorschlag: `VStG.Verjaehrung.verfolgungsfristEnde` mit Kalender verwenden (nicht von Hand rechnen) und den Grenzfall als Beispiel.

### K1.3 Kurze Hülse auch ohne Büchsenpatrone verboten
`BgldJagdG.Verbote.munitionVerbot`. § 95 Abs 1 Z 3 nennt „Büchsenpatronen, deren Hülsen kürzer als 40 mm sind“. Die Funktion prüft die
Hülsenlänge jeder Patrone: `munitionVerbot true false false 190 = true`, also etwa auch der Fangschuss auf ein Reh mit der Faustfeuerwaffe, den
§ 95 Abs 1 Z 1 lit b gerade ausnimmt. Ob dieser nach Z 3 aus einem anderen Grund unzulässig wäre, sagt der Wortlaut nicht.
Vorschlag: Eingabe `buechsenpatrone`, Beispiel mit `false`.

### K1.4 Stein- und Gamswild: Erlass bis 31. Juli
`VbgJagdG.Abschuss.planErlassRechtzeitig` kennt weder Wildart noch Umstände. § 38 Abs 7: Lassen sich die Verhältnisse für Stein- oder Gamswild
im April nicht ermitteln, ist der Plan „bis zum 31. Juli des Jahres“ zu erlassen. `planErlassRechtzeitig 2027 ⟨2027,7,31⟩ = some .nein`.
Vorschlag: Eingabe für diesen Ausnahmefall (Wildart und Wertung), sonst den Docstring auf den Regelfall des § 38 Abs 4 beschränken und im Kopf
‚§ 38 Abs 7‘ als nicht gerechnete Ausnahme dieser Funktion nennen.

## K2: irreführende Aussage

### K2.1 „für frühere Tage `none`“ trifft nicht zu
Alle drei Köpfe, Abschnitt `## Geltungsbeginn`.
* `VbgJagdG.Abschuss.geltungAb` wird nirgends verwendet. `nichterfuellungStrafbar`, `hegeabschussErlaubt`, `strafeMaxEuro` (§§ 39, 40, 68)
  nehmen keinen Tag und liefern nie `none`.
* Burgenland: `erfuellung`, `strafrahmenEuro`, `unterschreitungStrafbar`, `planNoetig` und alle Verbotsfunktionen haben ebenfalls kein Datum;
  bei den Verboten muss der Aufrufer `modelliert` selbst prüfen.
* Wo geprüft wird, teils am falschen Tag: `verfuegung` prüft `heute`, nicht das Jahr der Vorlage (`jahr = 2023` mit `heute` 2027 gibt
  `some .planGilt` nach der Fassung von 2024). `planErlassRechtzeitig 2025 ⟨2025,8,1⟩ = some .nein` misst den 30. April 2025 an der erst ab
  16. Juli 2025 modellierten Fassung. Ebenso `vorlageRechtzeitig` und `listeRechtzeitig` mit früherem `jahr`.

Vorschlag: Den Fristtag (`jahr`) mitprüfen; im Kopf genau sagen, welche Funktionen ein Datum prüfen.

### K2.2 Fehlende Zustimmung des Bezirksjägermeisters verdrängt die zugestellte Verfügung
`BgldJagdG.Abschuss.verfuegung`. Mit `zustimmungBjm = false` kommt `nichtGeregelt`, bevor `zugestellt` gelesen wird, auch wenn die Behörde am
1. März eine Abschussverfügung zugestellt hat. Außerdem lässt sich § 82 Abs 4 Satz 2 auch so lesen, dass die Zustimmung Voraussetzung der
behördlichen Entscheidung ist („sofern nach Zustimmung … die Bezirksverwaltungsbehörde … nicht … zustellt“): Dann gilt der Plan ohne
Entscheidung auch ohne Zustimmung. Der Docstring setzt eine Lesart als „der Satz sagt nichts“, der Kopf nennt sie nicht.
Vorschlag: eine zugestellte Entscheidung zuerst auswerten; die zwei Lesarten unter ‚Wortlautfragen‘ nennen.

### K2.3 Freizone: Lesart und Bezug auf die Wildart fehlen
`VbgJagdG.Abschuss.planNoetig`. Die Einschränkung „außerhalb von Freizonen“ steht in § 37 Abs 1 Satz 1; Satz 2 (Rot-, Reh-, Gams- und
Steinwild „jedenfalls“) wiederholt sie nicht. Dass sie auch dort gilt, ist vertretbar, aber eine Lesart. Freizonen werden je Wildart
festgelegt (§ 35 Abs 1 und 3): `inFreizone` muss eine Freizone für genau diese Wildart meinen, sonst nimmt eine Rotwild-Freizone auch das Reh
vom Plan aus. Beides steht nicht im Docstring.

### K2.4 Unterschreitung beim Höchstabschuss
`BgldJagdG.Abschuss.erfuellung`: „beim Höchstabschuss … keine Untererfüllung zu rechnen“, `erfuellung .hoechstabschuss 2 0 0 = .eingehalten`.
§ 84 Abs 1 Satz 2: „Jede Unterschreitung des Abschusses ist in der Abschussliste zu begründen.“ Ob „jede“ auch den Höchstabschuss erfasst, ist
offen. Die Begründungspflicht selbst gibt das Modell für keinen Fall aus und führt sie auch nicht unter `## Nicht modelliert`.
Vorschlag: als Lesart benennen (Strafbarkeit nach § 162 Abs 2 Z 14 und Begründungspflicht trennen).

## K3: Lücke

* `VbgJagdG.Abschuss.nichterfuellungStrafbar` hat keine Eingabe zum Beginn der Schonzeit (§ 39 Abs 1) oder zu Teilterminen. Läuft die Schusszeit
  noch, steht „nicht strafbar“ fest, die Funktion sagt `offen`.
* § 162 Abs 1 Z 10 (im Abschussplan nicht genehmigte Wildart) und Z 11 (Verstoß gegen § 93) mit 360 bis 3 600 Euro fehlen und stehen nicht
  unter `## Nicht modelliert`. `erfuellung` mit `festgesetzt = 0` führt auf Z 13 (36 bis 1 800 Euro), auch wenn die Wildart gar nicht im Plan
  steht; `Verbote.strafrahmen` kennt nur Ziffern des § 95 Abs 1, obwohl der Kopf ‚Fallen und Strafen‘ ankündigt.
* Unmögliche Eingaben liefern ein Ergebnis: `fallenVerbot .toetend true true true 13 = false` (ebenso Monat 0: erlaubt);
  `meldungRechtzeitig ⟨2027,10,4⟩ ⟨2027,9,1⟩ = some .ja`; `erfuellung` mit `nachAbs3 > erlegt`.
* `VbgJagdG/Abschuss.lean`, `## Nicht modelliert`: Meldung und Vorlage beim Hegeabschuss (§ 40 Abs 1 Satz 2 bis 4) und § 40 Abs 2 fehlen.

## K4: Prosa

* `BgldJagdG/Verbote.lean`, `## Nicht modelliert`: Z 13 steht als nicht modelliert, ist es aber (`fahrzeugVerbot`); § 95 Abs 1 Z 1 lit a, b, d,
  e und Z 7 fehlen in der Liste.
* `frage_bgld_toleranz`: Das „Ja“ zu acht Stück setzt voraus, dass kein Fallwild anzurechnen ist (§ 84 Abs 2). Dass Stücke nach Abs 3 nicht zur
  Überschreitung zählen, ist laut Docstring eine Lesart; die Antwort sagt es ohne diesen Hinweis.
* Arbeitsprüfblatt (nicht im Repository): In der Zeile ‚Vbg §§ 37 bis 40‘ steht Ra 2024/03/0047, das zum Burgenland ergangen ist.

## Geprüft ohne Befund

* 20 % Toleranz aufgerundet, 5 % beim Rotwild (10 Stück: 10), Vorzeigepflicht, Höchststrafen 7.000 und 700 Euro, Strafrahmen je Ziffer des
  § 95 Abs 1, Nachtzeit 90 Minuten mit offenem Grenzzeitpunkt, Hochstand 100 m samt Ausnahmen, Waffe mit mehr als zwei Patronen, Treiber unter
  14 Jahren, Grenztage der Listen- und Meldefristen, Fragen zum Hochstand und zu Vorarlberg.
* Prüfblatt, Stichprobe ‚kein Einfluss‘: Bgld § 3, Vbg §§ 5, 27, 36 und 41 nachgelesen; keine Änderung an einem gerechneten Ergebnis (§ 41 lässt
  Abschüsse ‚ungeachtet‘ des Plans zu, das bleibt im Kopf als nicht modelliert genannt).
* Rechtsprechung wiederholt: ‚JagdG Bgld 2017 §162‘ (VwGH) 0 Treffer, wie angegeben. Die zusätzliche Abfrage zu § 170 führte zu K1.1.

---

## Erledigung

| Fund | Erledigung |
|---|---|
| NÖ/OÖ K1.1 `hirschFrei` | behoben: heißt `hirschEntnahmeSchranke`, befreit nicht vom Plan; Frage neu |
| NÖ/OÖ K1.2 Bewilligung Z 5 | behoben: nur `Wild.rotwild`; Personenkreis als Voraussetzung genannt |
| NÖ/OÖ K1.3 Posten, gehacktes Blei | behoben: Feld `posten`, ohne Fangschuss- und Bewilligungsausnahme |
| NÖ/OÖ K1.4 Anhang-V-Haarraubwild | behoben: `Wild.haarraubwildAnhangV` |
| NÖ/OÖ K1.5 § 95 Abs 2 | behoben: `schussVerboten`; Kastenfalle unter „Nicht modelliert“ |
| NÖ/OÖ K1.6 § 82 | behoben: Eingabe `ausserKraft82` |
| NÖ/OÖ K1.7 planfreies Rotwild | behoben: `planNoetig` mit `planfreiAbs2` |
| NÖ/OÖ K2.1 bis K2.5 | behoben: Docstrings, Kopf, Geltungsbeginn; `bleischrotVerbot` mit Eingabe für Jagd oder Weg dorthin |
| NÖ/OÖ K3.1 | Docstring nennt die nicht geprüften Voraussetzungen; bleibt offen |
| NÖ/OÖ K3.2, K3.3 | behoben: `planGeltung` lässt freie Fristenden offen (`none`); Feld `imWildgehege` |
| NÖ/OÖ K4 | behoben |
| Bgld/Vbg K1.1 umfriedete Gebiete | behoben: Eingabe entfernt, Spannung im Kopf |
| Bgld/Vbg K1.2 Verfolgungsfrist | behoben: freies Fristende `offen` |
| Bgld/Vbg K1.3 40 mm | behoben: nur Büchsenpatronen |
| Bgld/Vbg K1.4 § 38 Abs 7 | behoben |
| Bgld/Vbg K2.1 Geltungsbeginn | behoben: Kopf nennt, welche Funktionen ein Datum prüfen; `verfuegung` prüft auch das Planjahr |
| Bgld/Vbg K2.2 bis K2.4 | behoben: Zustellung geht der Zustimmung vor, zweite Lesart genannt; Freizone als Lesart; `begruendungNoetig` |
| Bgld/Vbg K3 | behoben: Eingabe Schonzeitbeginn, Listen „Nicht modelliert“, unmögliche Eingaben (`unmoeglich`, Monat, Meldung vor Abschuss) |
| Bgld/Vbg K4 | behoben |
| Prüfblatt | §§ 82 (NÖ), 42, 47 bis 55, 57 (OÖ) und Rechtsprechungszeilen berichtigt |

## Nach dem Review ergänzt

Die Funktionen ohne Datum haben je eine Form `…Am` mit Stichtag bekommen, die vor dem Beginn der gerechneten Fassung `none`
liefert, samt einem Grenzbeispiel je Modul. Diese Ergänzung wurde nicht unabhängig geprüft.
