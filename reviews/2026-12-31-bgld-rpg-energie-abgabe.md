# Semantische Prüfung: Bgld. RPG 2019 (Solar, Einkaufszentren, Speicher, Bausperre)

Gegenprüfung durch ein zweites Modell. Keine Rechtsauskunft. Grundlage ist der gespeicherte Gesetzestext (Fassung 31. 12. 2026);
RIS und Web wurden nicht abgefragt, Rechtsprechung wurde nicht geprüft. Die unten genannten Gegenbeispiele wurden mit `#eval` in
einer Testdatei nachgerechnet (außer Fund 13 und 14, die aus Code und Text folgen).

Klassen: 1 = falsches Ergebnis, 2 = fehlt oder zu stark, 3 = klein, 4 = Prosa.

## Klasse 1

**1. Verwaltungsstrafe auch für Supermärkte ohne Bewilligung** (`BgldRPG/Einkaufszentren.lean`, `strafe`).
§ 22c Z 1: „entgegen § 22b Abs. 10 ein **Einkaufszentrum** ohne Bewilligung errichtet, …“. Supermärkte nennt Z 1 nicht.
`strafe` hat keine Eingabe zur Betriebsart: `strafe ⟨2027,1,1⟩ true false true = some 730000` gilt also auch für einen Supermarkt.
Vorschlag: Eingabe „Einkaufszentrum“ (Wertung oder Ergebnis von `pruefeArt`), die nur für Z 1 (`ohneBewilligung`) gilt; Z 2
(Abweichung von der Bewilligung) bleibt ohne sie. Docstring anpassen.

**2. Ausnahme des Abs 9 fehlt bei Stellplätzen, Bäumen, Ladestellen und Fahrradplätzen** (`stellplaetzeMax`, `baeumeMin`,
`eLadestellenMin`, `radplaetzeReichen`).
§ 22b Abs 9: Für Supermärkte mit 80 bis 300 m² „sind die Regelungen des Abs. 7 Z 1 bis 4 nicht anzuwenden.“ Nur `geschosseReichen`
beachtet das. `radplaetzeReichen 20000 0 = .nein` und `stellplaetzeMax 20000 = 6` für einen 200-m²-Supermarkt, für den Z 2 nicht gilt.
Vorschlag: wie bei `geschosseReichen` eine Eingabe `supermarkt` und `none` im Ausnahmebereich.

**3. `pruefe` sagt „unzulässig“, wo Abs 5 die Anlage erlaubt** (`BgldRPG/Solaranlagen.lean`, `pruefe`, `inZone`).
§ 22d Abs 5: Eigenversorgungsanlagen „können im Fall der Z 1 auf sich in einer Eignungszone gemäß Abs. 4 befindlichen Betriebs- oder
Industriegebietsflächen … errichtet werden“. Für eine große Photovoltaikanlage auf Betriebsgebiet in der Zone unter 10 ha gilt:
`pruefe { musterPark with widmung := .betriebsgebiet, gebaeudeWidmung := .betriebsgebiet } = .unzulaessig`, zugleich
`eigenversorgung … .betriebsstaette true .betriebsgebiet true 80 100 .ja = some .ja`. Annahme (4) („nicht erfüllt heißt nicht
unzulässig“) hilft nicht, weil `pruefe` Abs 5 gar nicht ansieht.
Vorschlag: Abs 5 in `pruefe` einbeziehen (Eingabe „Eigenversorgungsweg“ als Wertung, mit `oder`), mindestens `.offen` für
Photovoltaik über der Grenze in der Zone auf Betriebs- oder Industriegebiet.

**4. Die Bausperre wirkt im Modell schon am Erlassungstag** (`BgldRPG/Bausperre.lean`, `wirksam`, `bewilligungMoeglich`).
§ 52 Abs 1: Die Verordnung ist kundzumachen „und tritt nach Ablauf des Tages ihrer Kundmachung in Kraft“.
`bewilligungMoeglich musterSperre ⟨2027,3,1⟩ .nein = some .nein` (Erlassungstag). Vor dem Tag nach der Kundmachung steht noch keine
Sperre entgegen. Die Zweijahresfrist darf weiter an die Erlassung anknüpfen (Abs 2), der Beginn nicht.
Vorschlag: Feld `kundgemacht : Datum`, wirksam erst für `kundgemacht < tag`.

**5. Betrieblicher Speicher und Hybridanlage schließen sich im Modell aus und widersprechen einander** (`BgldRPG/Speicher.lean`,
`Art`, `zulaessig`).
Ein Speicher kann zugleich Hybridanlage an einer Freiflächen-PV (Abs 2) sein und einer Betriebsstätte dienen (Abs 5). Abs 5:
„… dürfen außerhalb einer Eignungszone gemäß § 22d Abs. 3 **nur** innerhalb einer … Batterie-Energiespeicher-Eignungszone … errichtet
werden.“ Dieselben Tatsachen (nur Grünfläche mit Sonderwidmung, keine Zone) ergeben als `.hybridPhotovoltaik` `keinHindernis`, als
`.betrieblich` `unzulaessig`. Umgekehrt entfällt als `.betrieblich` in der PV-Zone die 0,5-%-Grenze des Abs 2
(`versiegeltNeuM2 := 50000` von 100 000 m² ergibt `keinHindernis`).
Vorschlag: „dient dem Betrieb“ als eigenes Merkmal neben der Art; Abs 5 zusätzlich prüfen (und die 0,5 % für PV-Hybride); wo die
Absätze kollidieren, `.offen`.

**6. Frage zu genau 500 m²: die Antwort widerspricht dem Satz** (`Fragen/RaumplanungBurgenland.lean`, `genau_fuenfhundert`).
Frage: „Ist das noch ein Supermarkt?“ Antwort: „Das ist offen“. Der Satz beweist `supermarkt := .ja` und `einkaufszentrum := .ja`,
und „bis zu 500 m²“ schließt 500 ein. Richtig: „Ja, und zugleich erfüllt er die Begriffsmerkmale eines Einkaufszentrums; welche
Regeln dann vorgehen, sagt Abs 2 nicht.“

## Klasse 2

**7. Über 10 ha: `keinHindernis` ohne Prüfung gegen die Verordnung** (`inZone`, `zehnHektar_ohne_regel`).
§ 22d Abs 4 Satz 2: Bewilligungen mit über 10 ha „sind nur zulässig, wenn sie der Verordnung nicht widersprechen.“ `inZone` gibt
`.ja` ohne jede Eingabe dazu, auch für `.sonstigesGruenland`. Vorschlag: Wertung `widerspruchsfreiZurVerordnung` (Vorgabe `.offen`).
Der Kopf nennt den Inhalt der Verordnung unter „Nicht modelliert“, aber die Bedingung darf dann nicht als erfüllt gelten.

**8. Abs 5 Z 2 auf zwei Widmungen verengt** (`eigenversorgung`).
Der Text nennt „Grünflächen mit gesonderter Ausweisung gemäß § 40 Abs. 2“ ohne Beschränkung auf Photovoltaik oder erneuerbare
Energie. `.gruenHausgaerten` mit allen übrigen Voraussetzungen ergibt `some .nein`. Vorschlag: für andere gesonderte
Ausweisungen `.offen` (Spannung zu Abs 4 Satz 3 nennen), nicht `.nein`.

**9. § 56 Abs 12 fehlt bei Speichern** (`Speicher.zulaessig`).
„Auf zum Zeitpunkt des Inkrafttretens von … Eignungszonen bereits gewidmeten Flächen dürfen der Widmung entsprechende Anlagen auch
dann errichtet … werden, wenn sie nicht vom räumlichen Geltungsbereich … der Eignungszone umfasst sind.“ Die Bestimmung ist nicht
auf PV beschränkt; das Solarmodul wendet sie an, das Speichermodul nicht und nennt sie auch nicht unter „Nicht modelliert“. Ein
alleinstehender Speicher auf schon gewidmeter Fläche mit Zusatz Batteriespeicher ohne Speicherzone ist `unzulaessig`. Ob Abs 12
gegen „ausschließlich“ (§ 22h Abs 4) durchgreift, sagt der Text nicht. Vorschlag: Wertung `altwidmung` wie im Solarmodul, Ergebnis
dann `.offen` (für Windhybride spricht Abs 3 Satz 2 ausdrücklich für die Speicherzone).

**10. Altfälle bei §§ 22h, 22i werden entschieden, obwohl der Kopf das Gegenteil sagt** (`speicherEingestellt`, `sicherheitNoetig`).
Kopf: „ob die Paragraphen bestehende Speicher treffen, entscheidet das Modell nicht.“ Es gibt dafür aber keine Eingabe:
`speicherEingestellt ⟨2027,1,1⟩ ⟨2023,1,1⟩ .nein = some .ja` (Stillstand fast ganz vor dem 29. 10. 2026) und
`sicherheitNoetig ⟨2027,1,1⟩ true .nein = some .ja`, auch wenn die Errichtung Jahre früher begann (§ 22i Abs 4: „vor Beginn der
Errichtung“). Vorschlag: Eingabe zum Errichtungs- bzw. Bewilligungsdatum; für Bestandsanlagen und vor Geltungsbeginn liegende
Stillstandszeiten `.offen`.

**11. Geltungsbeginn und Altfälle bei den Einkaufszentren** (Kopf, `ortskernlage`, Gestaltungsfunktionen, `hoechstflaecheDm2`,
`baubeginnRechtzeitig`, `fertigstellungRechtzeitig`, `stellungnahmeEnde`).
Kopf: „Jede Prüfung antwortet davor `nichtGeregelt` bzw. `none`.“ Das tun nur `pruefeArt` und `strafe`. Beispiel:
`baubeginnRechtzeitig ⟨2020,1,1⟩ ⟨2022,6,1⟩ none false = .nein`, also Erlöschen einer unter dem früheren § 37 erteilten Bewilligung
nach § 22b Abs 14, dessen Vorgänger nicht modelliert ist. Vorschlag: Bewilligungen mit Rechtskraft vor dem 20. 12. 2024 als
`.offen`, für die übrigen Funktionen einen Stichtag oder den Satz im Kopf einschränken.

**12. Stellungnahmefrist von Hand gerechnet** (`stellungnahmeEnde`).
`uebermittlung.toTag + 42` ohne Wochenende und Feiertage (AGENTS.md 3.2, „Fristen nie von Hand rechnen“). Übermittlung am Samstag,
2. 1. 2027: das Modell gibt Samstag, 13. 2. 2027; nach § 33 Abs 2 AVG (falls anwendbar) endet die Frist am Montag. Vorschlag:
Fristende-Bausteine mit Kalender verwenden.

**13. Beschwerde macht auch die sicher rechtzeitige Handlung „offen“** (`baubeginnRechtzeitig`, `fertigstellungRechtzeitig`).
Eine Unterbrechung verlängert nur. Beginn am 1. 6. 2027 bei Rechtskraft am 4. 3. 2027 ist mit `beschwerde := true` `.offen`;
richtig `.ja` (feststehend schlägt offen). Vorschlag: bis zum rechnerischen Ende `.ja`, erst danach `.offen`.

**14. „Höchstens drei Jahre“ gilt nicht für jede Bausperre** (`Bausperre.lean`, Befund, Modultabelle, `spaetestesEnde`).
§ 33 Abs 6: „… für den Zeitraum von maximal **fünf** Jahren eine befristete Bausperre in sinngemäßer Anwendung von § 52 erlassen
werden“ (Hochwasserfreiheit). Vorschlag: Befund, Kopf und Frage auf die Bausperre nach § 52 Abs 1 beschränken und § 33 Abs 6 unter
„Nicht modelliert“ nennen.

**15. Frage zum Hausgarten sagt „Nein“ ohne die Altwidmung** (`solar_im_garten`).
Der Satz setzt `altwidmung := .nein` voraus (`musterHausgarten`); die Frage nennt nur „keine Eignungszone“. Mit `.offen` ergibt das
Modell `.offen`. Vorschlag: in der Frage ergänzen, dass § 56 Abs 12 nicht greift.

## Klasse 3

**16. Fehlende Stellen unter „Nicht modelliert“** (`Einkaufszentren.lean`): § 22b Abs 6a (Ausnahme von der Ortskernlage bei
Leerstand; der Kopf begründet sogar den Geltungsbeginn mit Abs 6a) und Abs 3 (Verkaufsfläche, Zusammenrechnung mehrerer Gebäude zu
einem Einkaufszentrum). Ohne Abs 6a liest sich `ortskernlage = .nein` wie ein Bewilligungshindernis.

**17. Offene Zählweise ungleich behandelt:** `radplaetzeReichen` lässt den Rest offen, `baeumeMin` entscheidet bei vier Plätzen
„kein Baum“, ohne Satz, der die Gegenlesart zeigt.

**18. „insoweit“ in § 22i Abs 5:** Eine nur teilweise deckende andere Sicherheit lässt die Pflicht zum Rest bestehen;
`sicherheitNoetig` kennt nur ganz oder gar nicht. Vorschlag: Docstring und Feldname auf „deckt den ganzen Sicherungszweck“.

**19. Zusammenrechnung nach § 22h Abs 6:** Steht unter „Nicht modelliert“, aber `kapazitaetKwh` sagt nicht, dass der schon
zusammengerechnete Wert einzusetzen ist. Zwei zusammenhängende Anlagen zu 20 MWh würden sonst einzeln beurteilt.

**20. `@key 20001224/p53/abs1`** deckt den ganzen Absatz, modelliert ist nur die Jahresfrist (nicht: geeignetes Grundstück,
verhinderte Bebauung, Wertminderung, unbillige Härte als Voraussetzungen).

**21. `Zentrum.kleinregionalOderStandortgemeinde`:** § 22b Abs 11 Z 7 lit c nennt kleinregionale Zentren „oder Orten gemäß Abs. 4
Z 3“ (Einkaufsorte), nicht die Standortgemeinde. Umbenennen; bei `.regional` die Orte nach Abs 4 Z 2 im Docstring nennen.

## Klasse 4

**22.** „der Widmung entspricht“ (Kopf Solar) und „zehn Prozent ... mindestens zwei“, „für je 50 m² ... mindestens zwei“ (Kopf
Einkaufszentren, Annahmen) stehen in „…“, sind aber gekürzte bzw. eigene Formulierungen; Hausstil: ‚…‘.

**23.** Frage `baubeginn`: Die Bewilligung wurde am 4. 3. 2027 „bekommen“, der Satz rechnet ab diesem Tag als Rechtskraft.

## Prüfblatt: drei Abschnitte „no effect“

* **§ 55 (Behörden):** bestätigt, nur Zuständigkeit.
* **§§ 22f, 22g:** bestätigt. § 22g Abs 4 nennt Speicher am selben Standort nur für Minderungsmaßnahmen der Verordnung.
* **§§ 23 bis 51 „sonst no effect: Planungsverfahren“:** **nicht bestätigt.** § 33 Abs 6 enthält eine Bausperre bis fünf Jahre
  (Fund 14). § 45 Abs 4 letzter Satz betrifft Speicher auf Grünflächen und verweist auf § 22h (bestätigt das Modell, gehört aber
  nicht unter „Verfahren“); § 40 Abs 4 schließt bei Aufhebung befristeter Ausweisungen die Entschädigung nach § 53 aus.

## Geprüft und in Ordnung

* Modulflächen 35 m² und 200 m² (inklusiv), Widmungskategorien Z 1 bis 6 und 9 ohne Zentrumsgebiete, genau 10 ha offen,
  Eigenversorgung 70 % inklusiv, Stichtag 19./20. 12. 2024.
* Supermarkt 80 bis 500 m², Einkaufszentrum ab 500 m² mit überörtlichem Bedarf; Ortskernlage (vier Seiten, drei Seiten
  Hauptgebäude, drei verschiedene Einrichtungen bis 500 m); Erweiterung bis 300 m²; Flächengrenzen 1 300, 1 100, 800 m²;
  Höchststrafe 7 300 Euro; Fristdauern zwei, fünf Jahre.
* Speicher: 0,5 % inklusiv, 25 MWh („höchstens“) inklusiv, Windhybrid nur in der Speicherzone, Gebäude nicht erfasst, „jedenfalls“
  ergibt nie „nein“, „mehr als zwei Jahre“ am Folgetag, Hybrid braucht alle drei Merkmale.
* Bausperre: zwei Jahre, einmal ein weiteres Jahr, Ende mit Inkrafttreten des Planes; Jahresfrist des § 53; unbillige Härte ohne
  Umkehrschluss.
* Zitate der vier Köpfe gegen den Gesetzestext verglichen: die Normzitate sind wörtlich (Ausnahme nur die unter Fund 22 genannten
  Nicht-Zitate).

## Erledigung (31. 12. 2026)

Alle Funde gegen den Gesetzestext nachgelesen; die vier Module und die Fragen bauen danach mit `--wfail`.

1. Behoben: `strafe` hat die Eingabe `einkaufszentrum` für Z 1 (`strafe_supermarkt`).
2. Behoben: Stellplätze, Bäume, Ladestellen und Fahrradplätze geben bis 300 m² `none` (`kleiner_markt_ohne_parkvorgaben`).
3. Behoben: Eingabe `eigenversorgungsweg` in `pruefe`, nur Photovoltaik in der Zone (`eigenversorgungsweg_in_zone`).
4. Behoben: `Sperre.kundgemacht`, wirksam nach Ablauf des Kundmachungstages (`erst_nach_kundmachungstag`).
5. Behoben: `dientBetrieb` neben der Art; Kollisionen zwischen Abs 2 bis 4 und Abs 5 sind `offen`.
6. Behoben: Antwort der Frage zu 500 m².
7. Behoben: `vereinbarMitVerordnung` ab 10 ha.
8. Behoben: andere Grünflächen-Ausweisungen sind `offen`.
9. Behoben: `altwidmung` bei Speichern macht `unzulaessig` höchstens `offen`.
10. Behoben für § 22i: Eingabe `errichtungsbeginn`; Altanlagen und alter Stillstand sind `offen`.
11. Behoben: Fristen des Abs 14 bei Rechtskraft vor dem 20. 12. 2024 `offen`; der Satz im Kopf zum Stichtag ist eingeschränkt
    (statt eines Stichtags in jeder Funktion).
12. Behoben: `stellungnahmeEnde` über `fristendeAvg33` (Annahme (7)).
13. Behoben: Beschwerde lässt `ja` stehen.
14. Behoben: Befund auf § 52 beschränkt, § 33 Abs 6 und § 40 Abs 4 unter „Nicht modelliert“.
15. Behoben: Frage nennt § 56 Abs 12.
16. bis 21. Behoben (Abs 3 und 6a genannt, `baeumeReichen` dreiwertig, `andereDecktGanzenZweck`, Docstring zu Abs 6,
    Docstring zu § 53 Abs 1, `kleinregionalOderEinkaufsort`).
22. und 23. Behoben.
