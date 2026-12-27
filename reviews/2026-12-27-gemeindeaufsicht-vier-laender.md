# Review: Gemeindeaufsicht und Haushalten ohne Voranschlag in vier Ländern (27. 12. 2026)

Zwei unabhängige Prüfdurchgänge, je erst nur aus dem Gesetzestext, danach gegen das Modell.

## Teil A: Oberösterreich, Niederösterreich, Voranschlagsprovisorium

Ablauf: erst Gesetzestext, Fragen und Signaturen , dann die Module. Nr. 1, 3, 5, 7, 9 per Scratch-Datei nachgerechnet.

## Klasse 1 (falsches Ergebnis)
1. `NOeGO.Aufsicht.aufloesung`: § 121 NÖ GemO (`LNO40085303`) rundet Bruchzahlen in allen Hauptstücken (nur über 0,5 auf). Zwei Drittel von 23/29/41 Mandaten sind danach 15/19/27. Das Modell rechnet `3 * besetzt < 2 * mandate` und gibt bei genau so vielen besetzten Mandaten `muss` (nachgerechnet: 23/15). `NOeGO/Volksrechte.lean` wendet § 121 bereits an. Mindestens beide Lesarten führen und dazwischen `offen`; Beispiel 23/15 und 23/14 ergänzen.
2. `Provisorium.grundlage`, NÖ und Bgld: ein beschlossener, dann aufgehobener Voranschlag gibt `.voranschlag` (ein Beispiel schreibt `⟨true, true, false⟩` für NÖ so fest). § 74 NÖ und § 69 Bgld. regeln den Fall nicht ausdrücklich; ein aufgehobener Voranschlag ist aber keine Grundlage. Richtig: `.offen`.

## Klasse 2 (fehlende Bedingung oder irreführend)
3. `NOeGO.Aufsicht.aufloesung`: ohne Organwahlen kommt immer `.nicht`, auch bei Gründen nach Abs 1 und voll besetztem Rat. Der Satz „nicht zulässig bevor die Wahlen …“ steht in § 94 Abs 2. Der Docstring sagt „und wäre Abs 2 erfüllt“, der Code prüft das nicht. Offene Lesart fest verdrahtet und nicht unter `## Lesarten`; `vor_organwahlen_nie` zementiert sie.
4. `NOeGO.Aufsicht.beschlussAufzuheben`: es fehlt § 92 Abs 1 Satz 1: nur Beschlüsse der Kollegialorgane, „die nicht Bescheide oder Verordnungen zum Gegenstand haben“. Sonst gelten § 88 (6 Monate) und § 93 (vier Gründe), das Modell sagt aber „muss aufheben“. VwGH 92/12/0252 (RS X02, 28. 9. 1993) sagt genau das; Modulkopf („ändern an den Antworten nichts“) und PRUEFBLATT sind insoweit falsch.
5. `Fragen.GemeindeAufsicht.noe_alter_beschluss`: die Antwort „Ja“ verschweigt die im selben Absatz stehende Ausnahme (vollzogen und gutgläubiger Dritter hat Rechte erworben) und die Einschränkung aus Nr. 4.
6. `NOeGO.Aufsicht.abhilfeZulaessig`: § 91 Abs 3 fehlt („Zur Erlassung von Bescheiden an Stelle säumiger Gemeindeorgane ist die Aufsichtsbehörde nicht berufen.“). Ist die Maßnahme ein Bescheid, ist `.ja` falsch; auch nicht unter „Nicht modelliert“.
7. `Provisorium.ausgabeGedeckt` `.ooe`: `gesetzlichOderVertraglichGeschuldet = true`, `dientBestandOderPflicht = false` gibt `.nein`, obwohl § 78 Z 1 die „rechtlichen Verpflichtungen“ nennt. Widersprüchliche Eingabe wird nicht abgefangen; richtig (geschuldet ∨ dient) ∧ sparsam.
8. `Provisorium.ausgabeGedeckt`, `abgabensatzGedeckt`, `kassenkreditGedeckt`: ohne Stichtag und ohne Bindung an `grundlage`. Für das Burgenland im August kommt `.ja`, obwohl `grundlage` `nichtGeregelt` gibt; auch vor dem Geltungsbeginn wird geantwortet. Die Annahme „nur solange ermächtigt“ steht nicht dort.
9. `NOeGO.Aufsicht.aufsichtsbehoerde`: die Anzeigen und Untersagungen nach § 87 Abs 2 gehen laut Text an die Landesregierung; `Gegenstand` kennt sie nicht, `.sonstiges` gibt die Bezirkshauptmannschaft.
10. `OoeGO/Aufsicht.lean`: Schonung erworbener Rechte und gelindestes Mittel werden mehrfach als § 97 Abs 1 (`LOO12003809`) zitiert (Kopf, Docstrings von `aufhebbar` und `aufloesungZulaessig`, Abschnittsüberschrift, PRUEFBLATT). Sie stehen in § 98 Abs 1 (`LOO40019352`).
11. `OoeGO/Aufsicht.lean`: § 98 Abs 2 (Information und Gelegenheit zur Stellungnahme bei begründetem Verdacht) fehlt ganz, auch unter „Nicht modelliert“. `aufhebbar`, `belehrungZulaessig`, `aufloesungZulaessig`, `ersatzvornahmePflicht` sagen `.ja` ohne diese Voraussetzung.
12. `OoeGO.Aufsicht.weiterBehandeln`: § 102 Abs 2 Z 1 verweist auf alle Anforderungen des Abs 1; modelliert ist nur „schriftlich“. Es fehlen „bei der Aufsichtsbehörde einzubringen“ und „Amtsführung von Gemeindeorganen oder deren Mitgliedern“.

## Klasse 3 (kleiner)
13. `massnahmenMitteilungRechtzeitig` (beide): Fristbeginn „Übermittlung“ steht nicht im Text und ist fest verdrahtet; in NÖ spricht der Absatz vorher von der Behandlung im Gemeinderat, dann wäre `.nein` falsch. Besser `offen` zwischen beiden oder als Eingabe.
14. `Provisorium.abgabensatzGedeckt` `.ooe`: § 78 Z 2 spricht vom „Ausmaß“ und von feststehenden bzw. jährlich zu beschließenden Abgaben; ein geänderter Satz einer nicht jährlich beschlossenen Abgabe gibt glatt `.nein`. Für NÖ gilt der Vorjahresvergleich nur für „Hebesätze“.
15. `Provisorium.ausgabeGedeckt` `.noe`: „die laufende Verwaltung zu besorgen“ (lit a) wird an die Sparsamkeit gebunden; die Lesart ist genannt, aber kein Satz oder Beispiel zeigt den Unterschied als Lesart.
16. `OoeGO.Aufsicht.versagungZulaessig`: „darf nur versagt werden, wenn“ ist nach AGENTS 3.2 eine notwendige Bedingung; bei erfülltem Grund gibt das Modell schon `.ja`. Begründen oder anpassen.
17. `NOeGO.Aufsicht.versagungPflicht`: § 90 Abs 5 Z 3 Satz 2 (keine Schmälerung bei Einnahmesteigerungen und Vorteilen) steht weder in Docstring noch Lesarten.
18. § 109 Abs 1 Oö. ordnet das AVG für das Verfahren an. PRUEFBLATT („keine Wirkung“) übersieht, dass das z. B. für das Ende der vier Wochen in `angehoert` (§ 33 Abs 2 AVG, dann nicht offen) zählen kann; Anwendbarkeit auf die Verordnungsprüfung klären. Auch der Fristbeginn (Zustellung der Aufforderung) sollte im Docstring stehen.
19. PRUEFBLATT Abschnitt 1 führt die Oö. Übergangsartikel nicht. Art V Abs 5 der Novelle LGBl 91/2018 (am 1. 1. 2019 anhängige Verfahren nach altem Recht) fehlt als Annahme.
20. `ein_aufloesungsgrund_genuegt_ooe` beweist nur den ersten der drei Gründe; `antrag_nur_anregung` entfaltet bloß die Definition und steht ohne Kennzeichnung als Schlüsselsatz in der Modultabelle.

## Klasse 4 (Prosa)
21. PRUEFBLATT „§§ 95, 96 Parteistellung, Rechtsschutz“: § 96 NÖ ist die erste Sitzung des Gemeinderats (Abs 2: Einladung durch die Aufsichtsbehörde bei Säumnis), nicht Rechtsschutz.
22. PRUEFBLATT Grenztage: erster „nein“-Tag zu § 93 Abs 2 ist der 5. 1. 2030, nicht „spätestens 8.1.2030“; in Lean fehlt das Beispiel dafür.
23. Befund „Nach sechs Monaten ist die Verordnung sicher“: gemeint ist nur vor der Aufhebung durch die Aufsichtsbehörde (nicht vor dem VfGH).

## Geprüft
Wiederholte Abfragen: Oö. § 103 (VwGH 19 Treffer, stimmt) und NÖ § 92 (3 Treffer, stimmt; siehe Nr. 4). Ohne Wirkung nachgelesen: Oö. § 100 (bestätigt), § 109 (Nr. 18), NÖ §§ 95/96 (Nr. 21), §§ 125/126 (bestätigt).
Grenztage NÖ § 88 Abs 3 (1./2. 9. 2027), § 93 Abs 2 (4. 1. 2030), Bgld § 69 (31. 3., 30. 6.), Oö. § 108 Abs 4 (Tag 42/43) und die Antworten zu den Fragen 6, 7, 8 und 10 stimmen mit meiner Rechnung überein.

## Teil B: Steiermark und Burgenland

Zuerst eigene Antworten aus Gesetzestext, Fragen und Signaturen, danach Modelle. Fragen 1, 2, 3, 5, 9, 11 decken sich in der Antwort (zu 3 siehe Fund 4). Frage 6 (Bgld § 69) nicht geprüft.

## Funde

1. **Klasse 1, `BgldGO.Aufsicht.beschlussAufhebbar`: § 43 Bgld. GemO fehlt.** Beschlüsse unter Nichtbeachtung der §§ 37, 38 Abs 2, 41 Abs 1 und 2 „sind mit Nichtigkeit bedroht und von der Aufsichtsbehörde innerhalb von drei Jahren nach Beschlussfassung als nichtig zu erklären“. Das ist eine Pflicht mit Frist. Die Funktion kennt für jeden Beschluss nur das „kann“ des § 90 Abs 2 ohne Frist. § 43 steht weder unter „Nicht modelliert“ noch im Prüfblatt. Ob § 90 Abs 2 nach den drei Jahren noch greift, ist offen. Vorschlag: eigene Funktion oder Eingabe mit Frist, nach Fristablauf `.offen`.

2. **Klasse 1, `bescheidAufhebbar`, `nichtigkeit_auch_nach_jahren`, Befund „Nach drei Jahren bleiben drei Gründe“: für Z 4 gegen Rechtsprechung.** VwGH 1. 12. 2015, Ra 2015/06/0107 (`ECLI:AT:VWGH:2015:RA2015060107.L01`, Norm `GdO Bgld 2003 §91 Abs1 Z4`): Die Befristungen der Nichtigerklärung im verwiesenen Gesetz (§ 33 Bgld BauG, § 20 Abs 6 Bgld RPG: zwei Jahre) kommen „jedenfalls“ auch bei § 91 Abs 1 Z 4 zum Tragen (Entscheidung über aufschiebende Wirkung). Ebenso zur Stmk VwGH Ro 2020/06/0005 (J05, Frist des § 8 Abs 5 ROG). Das Modell gibt 2040 für einen Bescheid von 2027 `ja`; Satz und Docstring („auch nach beliebig langer Zeit“) sind so nicht haltbar. Der Rechtssatz steht unter den 6 Treffern zu § 91, wurde aber nicht verarbeitet. Vorschlag: Eingabe „Frist des Nichtigkeitsgesetzes gewahrt“ (Wertung) für Z 4; § 91 GemO selbst befristet nur Z 1.

3. **Klasse 2, `BgldGO.Aufsicht.Beschwerde.bereitsErledigt`, `erledigt_nie`, Modulkopf:** § 86b Abs 3 verlangt Erledigung „auf Grund einer Aufsichtsbeschwerde der einschreitenden Person“. Feldname, Kopf („in bereits erledigten Angelegenheiten“) und Satz-Docstring lassen das weg. Wer wegen der Beschwerde eines anderen `true` setzt, bekommt fälschlich `nein`. Vorbild: Stmk `vonDerselbenPersonErledigt`.

4. **Klasse 2, Stmk Befund „Beschlüsse sind nach drei Jahren sicher“ (`beschluss_nach_drei_jahren_sicher`):** § 100a Abs 1 sagt nur „nach dieser Gesetzesstelle nicht mehr zulässig“. Nach § 58a sind bestimmte Beschlüsse (Ladung, Vorsitz, Tagesordnung, Beschlussfähigkeit, Befangenheit, Öffentlichkeit) ohne Frist und ohne Aufhebung ungültig. § 58a fehlt im Modul auch unter „Nicht modelliert“. Titel und Satzname sagen mehr als bewiesen. Die Antwort zu Frage 3 (`steiermark_alter_beschluss`) nennt § 100a richtig, sollte aber § 58a vorbehalten.

5. **Klasse 2, `StmkGO.Aufsicht.amtsverlustZulaessig` und `ordnungsstrafeZulaessig`:** § 97 Abs 2 („das jeweils gelindeste noch zum Ziel führende Mittel“) gilt für alle Aufsichtsmittel. Beide Funktionen haben keine Eingabe dafür; `amtsverlustZulaessig true .ja .ja` ist `ja`. Beschluss, Bescheid und Auflösung haben sie, und der Abschnitt „Lesarten“ nennt nur diese.

6. **Klasse 2, `selbstaufloesungBeschlossen`:** Die Beschlussfähigkeit (§ 41) wird weder geprüft noch als Annahme genannt. `5 5 21` gibt `offen`, obwohl mindestens die Hälfte (zweite Sitzung), sonst zwei Drittel anwesend sein müssen, also `nein`. Unbesetzte Mandate zählen dabei nicht (§ 41 Abs 1), daher `mitglieder` als besetzte Mandate dokumentieren.

7. **Klasse 3, `selbstaufloesungBeschlossen 0 0 0`** ergibt `ja` (unmögliche Eingabe, sollte `offen` sein).

8. **Klasse 3, `StmkGO.Aufsicht.verordnungVorlageRechtzeitig`:** § 100 Abs 1 sagt „unverzüglich, spätestens jedoch einen Monat nach Kundmachung“. Das Modell gibt am letzten Tag `ja`, Docstring und Kopfzitat lassen „unverzüglich“ weg. Entweder umbenennen (Monatsgrenze gewahrt) oder innerhalb des Monats `unverzueglich` als Wertung führen.

9. **Klasse 3, `aufsichtsbehoerde`:** Die Ermächtigung nach § 86 Abs 5 (Verordnung, beide Richtungen) ändert die Antwort; sie steht nur unter „Nicht modelliert“, nicht im Docstring oder als Eingabe. Für Genehmigungen nach § 87 Abs 2 (dort ausdrücklich Landesregierung, 6. Hauptstück) gibt es keinen `Gegenstand`; `.sonstiges` führt zur BH.

10. **Klasse 4, Stmk:** „Unschriftlich: `offen`“ fehlt im Abschnitt „Lesarten“ (Bgld führt es). „Ein `nein` ist keine Rechtswidrigkeit“ (`erledigtInSollfrist`) ist eine Lesart ohne Beleg; § 98a sagt „spätestens aber sechs Monate“.

## Prüfblatt

11. **Klasse 4/3:** Abschnitt 1 deckt nur das Aufsichtshauptstück ab und übersieht so Bgld § 43 und Stmk § 58a (Funde 1, 4). Abschnitt 3 nennt bei Bgld § 91 nicht Ra 2015/06/0107 (Fund 2). Grenztag Stmk § 100a: erster Tag „nein“ ist genau der 5. 1. 2030, nicht „spätestens 8. 1.“ (nachgerechnet).
- Nachgelesen: Stmk § 101c (Verwaltungsstrafe der BH, neben § 101b), § 104 (AVG-Ausschluss für §§ 98a, 100; wirkt nur auf die Fristrechnung, in Abschnitt 2 genannt), Bgld § 94 (Parteistellung). „Keine Wirkung“ auf die modellierten Antworten trägt.
- Abfrage wiederholt: Bgld § 93 VwGH 0 Treffer (bestätigt); § 91 6 Treffer (bestätigt, siehe Fund 2).

## Geprüft ohne Fund

Grenztage § 98a (18./19. 1. 2027), § 103 Abs 4 (1./2. 9. 2027), 750-Euro-Grenze. §§ 100a, 101, 103 Stmk und §§ 89, 90 Abs 3, 92, 92a, 93 Abs 1 Bgld in den Voraussetzungen (ausser oben). Rechtssätze 93/01/0670 (X05, X06), 2006/06/0053 (X03), Ro 2020/06/0005 (J02), 2011/06/0213 (X04), VfGH V1/97 sind richtig wiedergegeben. Die übrigen Fragen meiner Hälfte stimmen mit den Sätzen überein. Zitate nur stichprobenweise verglichen.

## Erledigung

### Teil A

| Fund | Erledigung |
|---|---|
| 1 | behoben: `zweiDrittelGerundet` nach § 121, Beispiele 23/15 und 23/14 |
| 2 | behoben: aufgehobener Voranschlag in NÖ und Burgenland `offen` |
| 3 | behoben: ohne Organwahlen bei Abs 1 `offen`, Lesart genannt, Satz umbenannt |
| 4 | behoben: Eingabe `bescheidOderVerordnung`, VwGH 92/12/0252 |
| 5 | behoben: Ausnahmen in der Antwort |
| 6 | behoben: Eingabe `bescheidAnstelle` |
| 7 | behoben: Verpflichtung oder Bestandserhaltung |
| 8 | behoben: die drei Funktionen hängen an Lage und Stichtag (`waehrendErmaechtigung`) |
| 9 | behoben: Gegenstand `anzeigeUntersagung` |
| 10 | behoben: § 98 Abs 1 |
| 11 | behoben als ausgewiesene Annahme |
| 12 | behoben: Eingabe `beiAufsichtUeberAmtsfuehrung` |
| 13 | behoben: nur `ja` oder `offen` |
| 14 | behoben: Eingabe `jaehrlichZuBeschliessen` |
| 15 | Lesart beibehalten; ein Beispiel zeigt den Fall und nennt die Gegenlesart |
| 16 | behoben: umbenannt in `versagungsgrundLiegtVor` (Oberösterreich und Burgenland) |
| 17 | behoben: Lesart |
| 18 | behoben: Lesart |
| 19 | behoben: Annahme im Kopf |
| 20 | behoben: Satz für alle drei Gründe, Definitionssatz gekennzeichnet |
| 21 | behoben |
| 22 | behoben |
| 23 | behoben |

### Teil B

| Fund | Erledigung |
|---|---|
| 1 | behoben: `nichtigerklaerungPflicht` (§ 43), nach Fristablauf `offen` |
| 2 | behoben: Eingabe `nichtigkeitsfristGewahrt`, Ra 2015/06/0107; in NÖ als Analogie |
| 3 | behoben: `vonDerselbenPersonErledigt` |
| 4 | behoben: Satzname und Befund auf § 100a beschränkt, § 58a genannt |
| 5 | behoben: Eingabe `verhaeltnismaessig` bei Amtsverlust und Ordnungsstrafe |
| 6 | behoben: Anwesenheit nach § 41 |
| 7 | behoben: `offen` |
| 8 | behoben: umbenannt in `verordnungVorlageInMonatsfrist` |
| 9 | behoben: Gegenstand `genehmigung87`, Docstring zu § 86 Abs 5 |
| 10 | behoben: Lesarten |
| 11 | behoben: §§ 43 und 58a im Prüfblatt, Grenztag berichtigt |

## Zweite Durchsicht

Ablauf: erst Gesetzestext und Signaturen, dann die Module. Klassen: 1 falsches Rechtsergebnis, 2 fehlende Bedingung oder irreführend, 3 kleiner, 4 Text.

1. **Klasse 1, `BgldGO/Aufsicht.lean`, `ersatzvornahmeZulaessig`: Die unbedingte Notwendigkeit fehlt.** Art 119a Abs 7 Satz 2 B-VG (`NOR40139689`): „Die Zulässigkeit der Ersatzvornahme als Aufsichtsmittel ist auf die Fälle unbedingter Notwendigkeit zu beschränken.“ § 92 Abs 2 Bgld. GemO wiederholt das nicht, die Schranke gilt aber von Verfassungs wegen. Das Modell gibt bei abgelaufener Frist ohne jede Notwendigkeit `ja` (Beispiel `.ja .ja .nein false`). Vorschlag: Eingabe `unbedingtNotwendig : Wertung`, mit `und` verknüpft, B-VG im Kopf und Docstring nennen (vgl. `BVG.Gemeindeaufsicht`), Satz „ohne Notwendigkeit nie“. Im Prüfblatt steht zu Art 119a „eine Abweichung davon wurde nicht geprüft“.

2. **Klasse 1, `NOeGO/Aufsicht.lean`, `aufloesung` (Folge der Korrektur zu Teil A Nr. 3):** Ohne Organwahlen, unterbesetzt **und** mit Gründen nach Abs 1 kommt `.nicht` (Beispiel `⟨.ja, .ja, .ja, 21, 13, false⟩`). Docstring und Lesart sagen, ob § 94 Abs 2 Satz 2 („Eine Auflösung des Gemeinderates ist nicht zulässig bevor die Wahlen …“) auch Abs 1 sperrt, sei offen. Dann ist auch in diesem Fall `.offen` richtig; jetzt ist der schlechter besetzte Gemeinderat strenger geschützt als der voll besetzte (dort `.offen`). Vorschlag: ohne Organwahlen bei Gründen `.nein` → `.nicht`, sonst `.offen`, unabhängig von der Besetzung; `vor_organwahlen_unterbesetzt_nicht` braucht die Voraussetzung, dass beide Gründe `.nein` sind; Beispiel und Lesart anpassen.

3. **Klasse 3, `NOeGO/Aufsicht.lean`, Befund „Beschlüsse müssen aufgehoben werden“:** „Anders als im Burgenland … ist es eine Pflicht“ ist zu weit: § 43 Bgld. GemO verlangt bei Verfahrensverstößen die Nichtigerklärung („sind … als nichtig zu erklären“). Vorschlag: „Anders als bei § 90 Abs 2 Bgld. GemO und § 103 Oö. GemO; das Burgenland kennt die Pflicht nur bei den Verfahrensverstößen des § 43.“

4. **Klasse 3, `BgldGO.Aufsicht.beschlussAufhebbar`:** Der Docstring verweist nicht auf § 43. Wer einen Beschluss mit Verstoß gegen §§ 37, 38 Abs 2 oder 41 mit `verhaeltnismaessig = .nein` prüft, bekommt `nein`, obwohl binnen drei Jahren für nichtig zu erklären ist. Vorschlag: Satz im Docstring („nicht für die Fälle des § 43, siehe `nichtigerklaerungPflicht`“).

5. **Klasse 4, Kopf `BgldGO/Aufsicht.lean`:** Der Punkt zu § 43 samt dem halben Satz „Das Aufsichtsrecht sichert …“ ist unter „Annahme zum Anwendungsbereich“ geraten (gehört zur Liste der Bestimmungen); 2011/06/0213 steht zweimal; § 43 fehlt unter „Geltungsbeginn“, obwohl `nichtigerklaerungPflicht` vor dem 2. Oktober 2017 `none` gibt (Fassung laut RIS ab 29. Mai 2010).

6. **Klasse 4, Lesart „Verhältnismäßigkeit“ in den vier Aufsichtsmodulen:** „nicht dort, wo das Gesetz sie vorschreibt“ meint „wo das Gesetz die Aufhebung oder Auflösung vorschreibt“. In Niederösterreich nennt der Satz zudem Beschlüsse, obwohl `beschlussAufzuheben` (§ 92 Abs 1, Pflicht) keine solche Wertung hat.

7. **Klasse 4, `NOeGO.Aufsicht.abhilfeZulaessig`:** § 91 Abs 1 betrifft nur eine „durch Gesetz auferlegte Verpflichtung zur Erbringung einer Leistung“. Docstring und Eingabe `pflichtNichtErfuellt` sollten das sagen.

8. **Klasse 4, Oö. und Provisorium:** Im Kopf von `OoeGO/Aufsicht.lean` steht die Lesart zu den vier Wochen zweimal. Der Docstring von `Provisorium.Lage` ist verstümmelt („in Oberösterreich geregelt, sonst `offen`, `provisoriumDesGemeinderats` nur im Burgenland“).

9. **Klasse 4, Prüfblatt, § 99 Stmk. GemO:** „keine Wirkung: Verweis“ trifft Abs 2 nicht: Genehmigungsbedürftige Maßnahmen „werden erst mit der Genehmigung rechtswirksam“. Das steht in keinem der Aufsichtsfunktionen; wenn es auch `StmkGO/Haushalt.lean` nicht abbildet, unter „Nicht modelliert“ nennen.

Nachgelesen ohne Wirkung: § 106g Stmk. GemO (Berufungsverfahren, alte Energiegemeinschaften) und § 97 Bgld. GemO (Übergangsbestimmungen). Die Rechtssätze wurden nicht erneut abgerufen.

### Erledigung der zweiten Durchsicht

| Fund | Erledigung |
|---|---|
| 1 | Eingabe `unbedingtNotwendig` in `BgldGO.Aufsicht.ersatzvornahmeZulaessig`, B-VG zitiert, Satz `ersatzvornahme_nie_ohne_notwendigkeit`. |
| 2 | Ohne Organwahlen: ohne Gründe nach Abs 1 `nicht`, sonst `offen`, unabhängig von der Besetzung; Satz, Beispiel und Lesart angepasst. |
| 3 | Befund eingeschränkt. |
| 4 | Verweis auf § 43 im Docstring. |
| 5 | Kopf geordnet, doppelten Eintrag zusammengeführt, Geltungsbeginn § 43 ergänzt. |
| 6 | Satz zur Verhältnismäßigkeit in vier Modulen neu gefasst. |
| 7 | Docstring nennt die Leistungspflicht nach § 91 Abs 1. |
| 8 | Doppelte Lesart entfernt, Docstring `Lage` neu. |
| 9 | § 99 Abs 2 Stmk. GemO unter „Nicht modelliert“. |

## Schlussdurchsicht

Definitionen und Fragen gegen die gespeicherten Gesetzestexte gelesen, dazu die Behebungen der zweiten Durchsicht. Beide Funde der
Klasse 1 (`BgldGO.Aufsicht.ersatzvornahmeZulaessig`, `NOeGO.Aufsicht.aufloesung`) sind richtig behoben. Drei Ergänzungen im Text,
keine Änderung an Definitionen:

| Fund | Erledigung |
|---|---|
| Kopf von `NOeGO/Aufsicht.lean` nennt VwGH 92/12/0252 nicht | ergänzt, samt der Aussage zum Beschluss, der eine Verordnung ablehnt |
| § 121 NÖ GemO gilt erst seit 27. Jänner 2026 ausdrücklich für alle Hauptstücke | Lesart im Kopf, Fassung davor gelesen (`LNO40001797`) |
| § 101a Stmk. GemO (Ersatzvornahme) stand nicht unter „Nicht modelliert“ | ergänzt |
