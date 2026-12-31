import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.WG.Grundwehrdienst

/-!
# Heeresgebühren: Monatsgeld, Grundvergütung und Prämien der Grundwehrdiener, Fahrtkosten (§§ 2, 3, 4, 5, 7, 8, 54 HGG 2001)

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (gelesen auf der RIS-Webseite am 11. 12. 2026), CC BY 4.0.
Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001, Gesetzesnummer `20001214`: § 2 (`NOR40249190`, Fassung ab
1. 1. 2023), § 3 (`NOR40249191`, ab 1. 1. 2023), § 4 (`NOR40218277`, ab 1. 12. 2019), § 5 (`NOR40249193`, ab 1. 1. 2023),
§ 7 (`NOR40218279`, ab 1. 12. 2019), § 8 (`NOR40109877`, ab 1. 9. 2009), § 11 (`NOR40155495`, ab 1. 1. 2014), § 54 (`NOR40262484`, ab 1. 9. 2024). Die Fassung
mit dem Stichtag 1. 1. 2027 war beim Vergleich am 11. 12. 2026 dieselbe. Seit der Kundmachung des Wehrdienstreformgesetzes (BGBl. I
Nr. 127/2026), gelesen am 30. 12. 2026, gelten ab 1. 1. 2027 neue Fassungen: § 5 (`NOR40282414`) und § 61 (`NOR40282421`).
Beträge: Verordnung der Bundesministerin für Landesverteidigung über die finanziellen Ansprüche der Anspruchsberechtigten,
BGBl. II Nr. 220/2026 (Gesetzesnummer `20013253`, § 1 `NOR40280188`, § 2 `NOR40280189`), und die gleichnamige Verordnung
BGBl. II Nr. 84/2025 (im RIS nur als Bundesgesetzblatt, keine konsolidierte Fassung). Zum Vergleich Zivildienstgesetz
1986 (ZDG, Gesetzesnummer `10005603`), § 25a (`NOR40249161`, ab 1. 1. 2023) und § 26 (`NOR40021220`, ab 1. 1. 2002), mit den
Verordnungen BGBl. II Nr. 112/2026 und BGBl. II Nr. 418/2024 (Pauschalvergütung für Zivildienstleistende).

Zitate:
* **§ 2 Abs 3 HGG 2001:** „Als Bezugsansatz nach diesem Bundesgesetz gilt der Referenzbetrag nach § 3 Abs. 4 des
  Gehaltsgesetzes 1956 (GehG), BGBl. Nr. 54/1956.“
* **§ 3 Abs 1 HGG 2001:** „Anspruchsberechtigten gebührt für jeden Kalendermonat ihrer Wehrdienstleistung ein Monatsgeld
  in der Höhe von 8,46 vH des Bezugsansatzes.“
* **§ 4 HGG 2001 (Satz 2 und 3):** „Der Bundesminister für Landesverteidigung hat die Höhe dieser Geldleistung für die
  einzelnen Dienstgrade in Hundertsätzen des Bezugsansatzes nach den militärischen Erfordernissen durch Verordnung
  festzusetzen. Dabei sind für den niedrigsten Dienstgrad mindestens zwei und für den höchsten Dienstgrad höchstens 17
  Hundertsätze des Bezugsansatzes vorzusehen.“
* **§ 5 Abs 1 HGG 2001:** „Anspruchsberechtigten, die den Grundwehrdienst leisten, gebührt 1. für jeden Kalendermonat eine
  Grundvergütung in der Höhe von 9,3 vH des Bezugsansatzes und 2. während der Heranziehung zu einem Einsatz nach § 2
  Abs. 1 lit. a bis c WG 2001 an Stelle der Grundvergütung nach Z 1 eine erhöhte Grundvergütung in der Höhe von 20,31 vH
  des Bezugsansatzes.“
* **§ 5 Abs 2 HGG 2001:** „Wehrpflichtigen, die sich freiwillig zur Leistung von Milizübungen nach § 21 Abs. 2 WG 2001
  gemeldet haben und auf Grund ihrer Eignung und des voraussichtlichen militärischen Bedarfes für die Heranbildung zu einer
  Funktion in der Einsatzorganisation des Bundesheeres in Betracht kommen, gebührt während des Grundwehrdienstes für jeden
  Kalendermonat bis zum Ende des Grundwehrdienstes eine Freiwilligenprämie in der Höhe von 14,86 vH des Bezugsansatzes.
  Der Kalendermonat, in dem die Meldung erfolgt, ist dabei einzurechnen.“
* **§ 5 Abs 3 HGG 2001 (Auszug):** „Anspruchsberechtigten mit Anspruch auf eine Freiwilligenprämie nach Abs. 2, die auf
  Grund ihrer Eignung und des voraussichtlichen militärischen Bedarfes für eine Offiziers- oder Unteroffiziersfunktion in
  der Einsatzorganisation nach § 21 Abs. 1 Z 1 oder 2 WG 2001 zu einer diesen Funktionen entsprechenden vorbereitenden
  Milizausbildung eingeteilt wurden, gebührt für jeden Kalendermonat dieser Ausbildung bis zum Ende des Grundwehrdienstes
  zusätzlich eine Kaderausbildungsprämie in der Höhe von 7,43 vH des Bezugsansatzes.“
* **§ 7 Abs 3 HGG 2001:** „Wird ein Anspruch auf Fahrtkostenvergütung vom Anspruchsberechtigten nicht binnen vier Wochen
  nach Beendigung der jeweiligen Fahrt bei der zuständigen militärischen Dienststelle geltend gemacht, so erlischt der
  Anspruch auf diese Geldleistung.“
* **§ 8 Abs 1 und 2 HGG 2001:** „Anspruchsberechtigten, die den Grundwehrdienst oder den Wehrdienst als Zeitsoldat oder
  den Ausbildungsdienst leisten, gebührt, sofern nicht § 7 Abs. 1 Z 1 über die Fahrtkostenvergütung anzuwenden ist, die
  kostenlose Benützung von Massenbeförderungsmitteln für Fahrten zwischen dem Hauptwohnsitz und dem Ort der
  Wehrdienstleistung. Dies gilt nur, sofern diese Wegstrecke mehr als zwei Kilometer beträgt.“ „(2) Personen nach Abs. 1
  gebührt die Vergütung jener Fahrtkosten für ein Massenbeförderungsmittel im Inland, die diesen Personen für Fahrten auf
  beliebigen Wegstrecken nachweislich bis zum Höchstausmaß von 320 Kilometern pro Monat erwachsen.“
* **§ 11 Abs 1 HGG 2001:** „Im Grundwehrdienst, Wehrdienst als Zeitsoldat und Ausbildungsdienst sind das Monatsgeld, die
  Dienstgradzulage, die Grundvergütung und die Monatsprämie am 15. jeden Monates auszuzahlen.“
* **§ 54 Abs 2 und 3 HGG 2001:** „(2) Erstreckt sich ein Anspruch auf monatlich auszuzahlende Leistungen nur auf einen
  Teil des Kalendermonates oder ändert sich im Laufe des Kalendermonates die Höhe dieser Leistungen, so gebührt für jeden
  Kalendertag der verhältnismäßige Teil der entsprechenden Leistung. (3) Beträge nach diesem Bundesgesetz sind
  nötigenfalls auf ganze Cent kaufmännisch zu runden.“
* **Verordnung BGBl. II Nr. 220/2026, § 1 (Einleitung) und § 2:** „Die finanziellen Ansprüche der Anspruchsberechtigten
  werden in folgenden betragsmäßigen Höhen festgestellt:“ […] „(1) Die finanziellen Ansprüche gebühren ab 1. Juli 2026.
  (2) Diese Verordnung tritt mit Ablauf des 31. Juli 2027 außer Kraft.“ Festgestellt sind unter anderem (§ 1): Z 1
  Referenzbetrag 3 522,35 €, Z 2 lit. a Monatsgeld 297,99 €, Z 3 Dienstgradzulage (Gefreiter 80,31 € bis General
  587,53 €), Z 4 lit. a bis d Grundvergütung 327,58 €, erhöhte Grundvergütung 715,39 €, Freiwilligenprämie 523,42 €,
  Kaderausbildungsprämie 261,71 €, Z 12 Mindestbemessungsgrundlage 1 690,73 € und Höchstbemessungsgrundlage 7 678,72 €,
  Z 13 Grundgebührenpauschbetrag 24,66 €.
* **Verordnung BGBl. II Nr. 84/2025, § 2 Abs 1:** „Die finanziellen Ansprüche gebühren ab 1. Jänner 2025.“ Festgestellt
  sind dort: Referenzbetrag 3 409,83 €, Monatsgeld 288,47 €, Dienstgradzulage (Gefreiter 77,74 € bis General 568,76 €),
  Grundvergütung 317,11 €, erhöhte Grundvergütung 692,54 €, Freiwilligenprämie 506,70 €, Kaderausbildungsprämie 253,35 €,
  Mindestbemessungsgrundlage 1 636,72 €, Höchstbemessungsgrundlage 7 433,43 €, Grundgebührenpauschbetrag 23,87 €.
* **§ 25a Abs 2 ZDG (Auszug):** „Die Höhe der monatlichen Pauschalvergütung (Grundvergütung und Zuschlag) bestimmt sich nach
  dem Referenzbetrag gemäß § 3 Abs. 4 des Gehaltsgesetzes 1956 (GehG), BGBl. Nr. 54/1956, und beträgt 1. für die
  Grundvergütung bei ordentlichem oder außerordentlichem Zivildienst 17,76 vH und“ […]
* **§ 26 Abs 2 ZDG:** „Sofern bei der Berechnung nach Abs. 1 ein Betrag nicht auf einen vollen 10-Cent-Betrag lautet, sind
  Bruchteile dieses Betrages auf den nächsten vollen 10-Cent-Betrag aufzurunden.“
* **Verordnung BGBl. II Nr. 112/2026 (Auszug):** „Mit Wirksamkeit vom 1. Juli 2026 beträgt die Grundvergütung für
  Zivildienstleistende nach § 25a Abs. 2 Z 1 ZDG € 625,60“; nach BGBl. II Nr. 418/2024 mit Wirksamkeit vom 1. Jänner 2025
  605,60 €.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Grundbetrag und geltender Wert.** Das Gesetz nennt nur Hundertsätze des Bezugsansatzes; die Verordnungen *stellen* die
Eurobeträge *fest*. Das Modell führt beides: die Hundertsätze (`satzMonatsgeld` usw.) mit der Rechnung `betrag` und die
festgestellten Beträge (`feststellung2025`, `feststellung2026`) mit ihrem Stichtag (`feststellungAm`). Der Satz
`verordnungen_nachgerechnet` zeigt, dass beide übereinstimmen.

**Wehrdienstreformgesetz (BGBl. I Nr. 127/2026), ab 1. Jänner 2027.** § 5 Abs 1 und 2 sind neu (`NOR40282414`, gelesen am 30. Dezember 2026):
„Anspruchsberechtigten, die den Grundwehrdienst oder den Wehrdienst als Zeitsoldat leisten, gebührt 1. für jeden Kalendermonat eine
Grundvergütung in der Höhe von 19,94 vH des Bezugsansatzes und 2. während der Heranziehung zu einem Einsatz nach § 2 Abs. 1 lit. a bis c
WG 2001 an Stelle der Grundvergütung nach Z 1 eine erhöhte Grundvergütung in der Höhe von 30,95 vH des Bezugsansatzes.“ Und Abs 2:
„Wehrpflichtigen, die auf Grund ihrer Eignung und des voraussichtlichen militärischen Bedarfes für die Heranbildung zu einer Offiziers- oder
Unteroffiziersfunktion in der Einsatzorganisation des Bundesheeres in Betracht kommen, und 1. sich freiwillig zur Leistung von Milizübungen
nach § 21 Abs. 2 WG 2001 gemeldet haben oder 2. eine Mitteilung nach § 23 Abs. 2 Z 1 WG 2001 erhalten haben, gebührt während des
Grundwehrdienstes und des Wehrdienstes als Zeitsoldat für jeden Kalendermonat bis zum Ende des Grundwehrdienstes oder des Wehrdienstes als
Zeitsoldat eine Kaderfunktionsprämie in der Höhe von 7,1 vH des Bezugsansatzes.“ Nach § 61 Abs 21 gilt für Wehrpflichtige, deren Eignung
„vor dem 1. Jänner 2027 erstmalig mit „Tauglich“ festgestellt wurde“, weiter § 5 „in der bis zum Ablauf des 31. Dezember 2026 geltenden
Fassung“. Eurobeträge zu den neuen Hundertsätzen sind noch nicht festgestellt; das Modell rechnet sie aus dem jeweiligen Referenzbetrag
(`betrag`).

## Rechtsprechung

Abgefragt auf der RIS-Webseite (11. 12. 2026): VwGH, Norm HGG 2001 (89 Treffer, Liste gelesen), eingeschränkt mit den Suchworten
Familienunterhalt oder Wohnkostenbeihilfe (31 Treffer), und Norm HGG 2001 § 5 (0 Treffer). Zu § 5 gibt es danach keine
Entscheidung; zu § 3 und § 54 wurde nicht eigens nach Norm gesucht, und die Trefferliste zu HGG 2001 nennt nur Geschäftszahlen
und Daten (gelesen wurden die Entscheidungen zum Familienunterhalt und zur Wohnkostenbeihilfe, siehe
`HGG/Familienunterhalt.lean`). Ob eine Entscheidung die Hundertsätze oder die Rundung des § 54 Abs 3 auslegt, ist also nicht
gefunden, aber nicht ausgeschlossen.

## Befunde

* **Die Verordnung rechnet das Gesetz exakt nach (`verordnungen_nachgerechnet`, `abrunden_traefe_nicht`):** Die acht im
  Modell geführten Beträge jeder der Verordnungen 2025 und 2026 sind der Hundertsatz des Gesetzes vom jeweiligen Referenzbetrag
  (dem ersten Feld, `bezugsansatz`),
  kaufmännisch auf Cent gerundet (§ 54 Abs 3). Mit Abrunden statt Runden käme 2026 bei der Grundvergütung 327,57 € statt
  327,58 € heraus. Der Referenzbetrag 2026 selbst folgt aus der Gehaltstabelle des GehG
  (`bezugsansatz_2026_aus_gehaltstabelle`).
* **Grundwehrdiener und Zivildiener: zusammen derselbe Hundertsatz, verschieden gerundet (`gleicher_hundertsatz_wie_zivildienst`, ausgewiesen als Rechnung,
  `zivildienst_verordnungen`, `zivildiener_hoechstens_zehn_cent_mehr`, `zivildiener_schranken_scharf`):** Monatsgeld
  (8,46 vH) und Grundvergütung (9,3 vH) ergeben zusammen genau die 17,76 vH, die § 25a Abs 2 Z 1 ZDG dem Zivildiener als
  Grundvergütung gibt. Der Grundwehrdiener bekommt jeden Teil kaufmännisch auf Cent gerundet (§ 54 Abs 3 HGG 2001), der
  Zivildiener den ganzen Betrag auf volle 10 Cent aufgerundet (§ 26 Abs 2 ZDG; Lesart (6): die Verordnung zum ZDG rechnet 17,76 vH
  vom Referenzbetrag und rundet so auf, belegt an den Verordnungen 2025 und 2026). Für jeden Referenzbetrag bekommt der
  Zivildiener daher zwischen einem Cent weniger und zehn Cent mehr; ab 1. 7. 2026 sind es 625,60 € gegen 625,57 €, 2025 waren
  es 605,60 € gegen 605,58 €. Seit dem Wehrdienstreformgesetz (siehe oben) gilt das ab 2027 nur noch für Wehrpflichtige, die vor dem
  1. 1. 2027 erstmals für tauglich befunden wurden.
* **Neu tauglich: 1 000,35 € statt 625,57 € (`monatsbezug_neu_2027`).** Wer ab 2027 erstmals tauglich ist, bekommt 8,46 vH Monatsgeld und
  19,94 vH Grundvergütung, also 28,4 vH; beim Referenzbetrag der Verordnung 2026 sind das 1 000,35 €, mit Kaderfunktionsprämie
  1 250,44 €.
* **Getrennt gerundet weicht höchstens um einen Cent ab (`getrennt_gerundet_hoechstens_ein_cent`,
  `getrennt_gerundet_weicht_ab`):** Monatsgeld und Grundvergütung einzeln gerundet ergeben für jeden Bezugsansatz höchstens einen
  Cent mehr oder weniger als 17,76 vH gemeinsam gerundet; 2025 war es ein Cent weniger (605,58 € gegen 605,59 €).
* **Was ein Grundwehrdiener im Monat bekommt (`monatsbezug_2026`):** ab 1. 7. 2026 625,57 € (Monatsgeld und Grundvergütung),
  mit Freiwilligen- und Kaderausbildungsprämie 1 410,70 €, im Einsatz statt der Grundvergütung die erhöhte: 1 013,38 €.
* **Die Meldung am Monatsletzten zählt den ganzen Monat (`praemie_meldung_monatsende`, `praemie_spaeter_nie_mehr`,
  `praemie_rumpfmonat_lesarten`):** Die Freiwilligenprämie gebührt für den Kalendermonat der Meldung mit (§ 5 Abs 2 Satz 2).
  Bei einem Grundwehrdienst bis 5. Jänner 2027 berührt die Prämie nach einer Meldung am 31. Oktober 2026 vier Kalendermonate,
  nach einer Meldung am 1. November drei; eine spätere Meldung bringt nie mehr Monate. Ob der Rumpfmonat Jänner voll
  (2 093,68 € für vier Monate) oder nach § 54 Abs 2 anteilig (1 654,68 €) zählt, ist offen (Lesart (5)).
* **Die Dienstgradzulagen halten den Rahmen des § 4 ein (`dienstgradzulage_im_rahmen`):** In beiden Verordnungen beträgt die
  Zulage des Gefreiten mindestens 2 vH, die des Generals höchstens 17 vH des Bezugsansatzes, und sie steigt mit dem Dienstgrad.
* **Ein Rumpfmonat wird tageweise gerechnet (`anteil_voller_monat`, `anteil_monoton`, `juli_2026_ab_sechstem`):** Nach § 54
  Abs 2 gebührt für jeden Kalendertag der verhältnismäßige Teil; für den ganzen Monat ist das genau der Monatsbetrag, und mehr
  Tage geben nie weniger. Wer am 6. Juli 2026 einrückt, bekommt für Juli 249,93 € Monatsgeld und 274,74 € Grundvergütung.
* **Fahrtkosten: vier Wochen, Freifahrt ab mehr als zwei Kilometern (`fahrtkosten_frist_grenze`, `freifahrt_grenze`,
  `vergueteteKilometer_grenze`):** Am 28. Tag nach der Fahrt ist der Anspruch noch zu stellen, am 29. erloschen (Lesart
  unten); bei genau 2 km Wegstrecke keine Freifahrt, ab 2,001 km schon; mehr als 320 km im Monat werden nicht vergütet.

**Annahmen (Lesarten):** (1) Die vier Wochen des § 7 Abs 3 enden am 28. Tag nach dem Tag, an dem die Fahrt beendet wurde; da
der Anspruch erlischt, wird eine materielle Frist angenommen, die sich nicht nach § 33 Abs 2 AVG auf den nächsten Werktag
verschiebt. (2) Der Stichtag der Beträge: Die Verordnung 2025 gilt im Modell vom 1. 1. 2025 bis 30. 6. 2026, die Verordnung
2026 vom 1. 7. 2026 bis 31. 7. 2027 (ihr § 2). Die Verordnung 2026 hebt die Verordnung 2025 nicht ausdrücklich auf (anders
als diese ihre Vorgängerin, BGBl. II Nr. 71/2024, in ihrem § 2 Abs 2); da sie
die Beträge nur feststellt und die Beträge aus dem Referenzbetrag des GehG folgen, der sich am 1. 7. 2026 änderte
(Anmerkung zu § 3 Abs 4 GehG, siehe `GehG/Gehaltsschema.lean`), ist das die Lesart. Vor 2025 und nach dem 31. 7. 2027 liefert
`feststellungAm` `none` (nicht modelliert, nicht „kein Betrag“). (3) § 54 Abs 2 wird je Leistung angewandt und das Ergebnis
nach Abs 3 gerundet; der „verhältnismäßige Teil“ für einen Kalendertag ist der Monatsbetrag geteilt durch die Zahl der
Kalendertage dieses Monats (der Wortlaut nennt den Teiler nicht; das ZDG rechnet in § 25a Abs 3 mit Dreißigsteln). (4) Die
Freiwilligenprämie für Monate vor dem Antritt gebührt nicht („während des Grundwehrdienstes“): gezählt wird ab dem späteren von
Antritts- und Meldemonat. (5) Ob § 54 Abs 2 auch für die Freiwilligen- und die Kaderausbildungsprämie gilt, ist offen: § 5
Abs 2 gibt sie „für jeden Kalendermonat bis zum Ende des Grundwehrdienstes“ und rechnet nur den Meldemonat ausdrücklich ein,
und § 11 Abs 1 nennt die Prämien nicht unter den am 15. auszuzahlenden Bezügen. `praemienMonate` zählt die berührten
Kalendermonate, Rumpfmonate am Anfang (Antrittsmonat, wenn die Meldung früher war) und am Ende voll; die anteilige Rechnung
steht daneben (`praemie_rumpfmonat_lesarten`, für den Jänner und den Juli). (6) § 26 Abs 2 ZDG rundet „bei der Berechnung nach
Abs. 1“, also bei der Feststellung durch Verordnung; dass diese Berechnung 17,76 vH des Referenzbetrags ist und das Ergebnis
auf volle 10 Cent aufrundet (`zivildienstGrundverguetung`), ist eine Lesart, die beide gelesenen Verordnungen trifft
(`zivildienst_verordnungen`). (7) Wo der Monatsbezug beide Prämien enthält (`monatsbezug` mit `.freiwilligenUndKader`), ist
angenommen, dass der Monat in die vorbereitende Milizausbildung fällt; die Kaderausbildungsprämie gebührt nur „für jeden
Kalendermonat dieser Ausbildung“ (§ 5 Abs 3), nicht für jeden Monat der Freiwilligenprämie.

## Nicht modelliert

* Das Einsatzmonatsgeld (§ 3 Abs 2, nicht für Grundwehrdiener), die Anerkennungsprämie (§ 4a, Ermessen), die Besoldung
  länger dienender Soldaten (§ 6), Milizprämie und Milizausbildungsvergütung (§§ 9a, 9b), die Hundertsätze der
  Dienstgradzulage (sie stehen in einer eigenen Verordnung, die hier nicht gelesen wurde; nur ihre Eurobeträge aus der
  Feststellungsverordnung), Entschädigung (6. Hauptstück). Die Sachleistungen und Leistungen bei Erkrankung (3. und 4. Hauptstück) stehen in
  `HGG.Sachleistungen` und `HGG.Gesundheit`.
* Wann jemand „in Betracht kommt“ (§ 5 Abs 2 und 3): eine Wertung der Behörde, im Modell `Wertung`.
* Vorausgesetzt und nicht geprüft: der Anwendungsbereich (§ 1: Soldaten im Präsenz- oder Ausbildungsdienst) und § 2 Abs 1
  und 2 (Ansprüche nur für Zeiten, die in die Dienstzeit einzurechnen sind, mit Maßgaben etwa bei Desertion); die Beispiele
  rechnen mit einem Grundwehrdienst ohne Unterbrechung. Übergenuss (§ 55), Härteausgleich (§ 56), Verjährung in drei Jahren
  (§ 56a), In- und Außerkrafttreten (§ 60) und die Übergangsbestimmungen (§ 61, etwa Abs 18: kein rückwirkender Anspruch auf
  die Freiwilligenprämie nach § 5 Abs 2 in der Fassung ab 1. 1. 2023); alle Beispiele liegen nach dem 1. 1. 2023.
* Die Höhe der Fahrtkostenvergütung nach der Reisegebührenvorschrift (§ 7 Abs 1 letzter Satz), die Gebiete ohne
  Massenbeförderungsmittel (§ 7 Abs 1 Z 2, § 8 Abs 5), die Netzkarte (§ 8a), der Ersatz nach § 8 Abs 4.
* Vom Wehrdienstreformgesetz nur § 5 und § 61 Abs 21; §§ 3, 6 und 9b stehen in `HGG.Besoldung`, die Änderungen in §§ 24, 52
  und 56 sind nicht modelliert.
* Der Zivildienst selbst (Zuschläge nach § 25a Abs 2 Z 2 ZDG, Verpflegung, Wohnkosten): Verglichen wird nur die
  Grundvergütung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 5, 7, 8, 54 HGG 2001, Verordnungen BGBl. II Nr. 84/2025 und 220/2026, § 25a und § 26 ZDG | `verordnungen_nachgerechnet`, `zivildiener_hoechstens_zehn_cent_mehr`, `praemie_spaeter_nie_mehr`, `anteil_voller_monat`

namespace AustrianLawLean.HGG.Bezuege

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)

/-! ## Hundertsätze des Gesetzes und die Rechnung in Cent

Hundertsätze werden in Hundertstel-Prozent geführt: 8,46 vH ist `846`, 100 vH ist `10000`. -/

/-- § 3 Abs 1: Monatsgeld, 8,46 vH des Bezugsansatzes. -/
def satzMonatsgeld : Nat := 846
/-- § 5 Abs 1 Z 1: Grundvergütung, 9,3 vH. -/
def satzGrundverguetung : Nat := 930
/-- § 5 Abs 1 Z 2: erhöhte Grundvergütung im Einsatz, 20,31 vH. -/
def satzErhoehteGrundverguetung : Nat := 2031
/-- § 5 Abs 2: Freiwilligenprämie, 14,86 vH. -/
def satzFreiwilligenpraemie : Nat := 1486
/-- § 5 Abs 3: Kaderausbildungsprämie, 7,43 vH. -/
def satzKaderausbildungspraemie : Nat := 743
/-- § 29 Abs 1: Mindestbemessungsgrundlage für Familien- und Partnerunterhalt, 48 vH. -/
def satzMindestbemessungsgrundlage : Nat := 4800
/-- § 29 Abs 1: Höchstbemessungsgrundlage, 218 vH. -/
def satzHoechstbemessungsgrundlage : Nat := 21800
/-- § 31 Abs 3 Z 4: Grundgebührenpauschbetrag, 0,7 vH pro Kalendermonat. -/
def satzGrundgebuehrenpauschbetrag : Nat := 70

/-- Ein Betrag in Cent: `satz` (Hundertstel-Prozent) vom Bezugsansatz (Cent), kaufmännisch auf ganze Cent gerundet
    (§ 54 Abs 3). -/
def betrag (satz bezugsansatz : Nat) : Nat := rundeKaufm (satz * bezugsansatz) 10000

/-- Dieselbe Rechnung mit Abrunden statt kaufmännischem Runden (nur zum Vergleich, nicht das Gesetz). -/
def betragAbgerundet (satz bezugsansatz : Nat) : Nat := satz * bezugsansatz / 10000

/-! ## Die festgestellten Beträge der Verordnungen -/

/-- Die Beträge, die eine Verordnung nach dem HGG 2001 „feststellt“ (in Cent), soweit dieses Modell sie braucht. -/
structure Feststellung where
  /-- § 1 Z 1: Referenzbetrag (Bezugsansatz, § 2 Abs 3). -/
  bezugsansatz : Nat
  /-- § 1 Z 2 lit. a: Monatsgeld nach § 3 Abs 1. -/
  monatsgeld : Nat
  /-- § 1 Z 4 lit. a: Grundvergütung nach § 5 Abs 1 Z 1. -/
  grundverguetung : Nat
  /-- § 1 Z 4 lit. b: erhöhte Grundvergütung nach § 5 Abs 1 Z 2. -/
  erhoehteGrundverguetung : Nat
  /-- § 1 Z 4 lit. c: Freiwilligenprämie nach § 5 Abs 2. -/
  freiwilligenpraemie : Nat
  /-- § 1 Z 4 lit. d: Kaderausbildungsprämie nach § 5 Abs 3. -/
  kaderausbildungspraemie : Nat
  /-- § 1 Z 12 lit. a: Mindestbemessungsgrundlage nach § 29 Abs 1. -/
  mindestbemessungsgrundlage : Nat
  /-- § 1 Z 12 lit. b: Höchstbemessungsgrundlage nach § 29 Abs 1. -/
  hoechstbemessungsgrundlage : Nat
  /-- § 1 Z 13: Grundgebührenpauschbetrag nach § 31 Abs 3 Z 4. -/
  grundgebuehrenpauschbetrag : Nat
  deriving DecidableEq, Repr

/-- Verordnung BGBl. II Nr. 84/2025, § 1 (Beträge ab 1. Jänner 2025). -/
def feststellung2025 : Feststellung where
  bezugsansatz := 340983
  monatsgeld := 28847
  grundverguetung := 31711
  erhoehteGrundverguetung := 69254
  freiwilligenpraemie := 50670
  kaderausbildungspraemie := 25335
  mindestbemessungsgrundlage := 163672
  hoechstbemessungsgrundlage := 743343
  grundgebuehrenpauschbetrag := 2387

/-- Verordnung BGBl. II Nr. 220/2026, § 1 (Beträge ab 1. Juli 2026). -/
def feststellung2026 : Feststellung where
  bezugsansatz := 352235
  monatsgeld := 29799
  grundverguetung := 32758
  erhoehteGrundverguetung := 71539
  freiwilligenpraemie := 52342
  kaderausbildungspraemie := 26171
  mindestbemessungsgrundlage := 169073
  hoechstbemessungsgrundlage := 767872
  grundgebuehrenpauschbetrag := 2466

/-- Was das Gesetz (§§ 3, 5, 29, 31 mit § 54 Abs 3) aus einem Bezugsansatz `r` (Cent) ergibt. -/
def ausGesetz (r : Nat) : Feststellung where
  bezugsansatz := r
  monatsgeld := betrag satzMonatsgeld r
  grundverguetung := betrag satzGrundverguetung r
  erhoehteGrundverguetung := betrag satzErhoehteGrundverguetung r
  freiwilligenpraemie := betrag satzFreiwilligenpraemie r
  kaderausbildungspraemie := betrag satzKaderausbildungspraemie r
  mindestbemessungsgrundlage := betrag satzMindestbemessungsgrundlage r
  hoechstbemessungsgrundlage := betrag satzHoechstbemessungsgrundlage r
  grundgebuehrenpauschbetrag := betrag satzGrundgebuehrenpauschbetrag r

/-- Dieselbe Rechnung mit Abrunden (Vergleich). -/
def ausGesetzAbgerundet (r : Nat) : Feststellung where
  bezugsansatz := r
  monatsgeld := betragAbgerundet satzMonatsgeld r
  grundverguetung := betragAbgerundet satzGrundverguetung r
  erhoehteGrundverguetung := betragAbgerundet satzErhoehteGrundverguetung r
  freiwilligenpraemie := betragAbgerundet satzFreiwilligenpraemie r
  kaderausbildungspraemie := betragAbgerundet satzKaderausbildungspraemie r
  mindestbemessungsgrundlage := betragAbgerundet satzMindestbemessungsgrundlage r
  hoechstbemessungsgrundlage := betragAbgerundet satzHoechstbemessungsgrundlage r
  grundgebuehrenpauschbetrag := betragAbgerundet satzGrundgebuehrenpauschbetrag r

/-- **Befund (Äquivalenz Gesetz und Verordnung):** Beide Verordnungen stellen genau die Beträge fest, die die Hundertsätze
    des Gesetzes vom jeweiligen Referenzbetrag ergeben, kaufmännisch auf Cent gerundet (§ 54 Abs 3). -/
theorem verordnungen_nachgerechnet :
    ausGesetz 352235 = feststellung2026 ∧ ausGesetz 340983 = feststellung2025 := by decide

/-- Die Rundung ist nicht gleichgültig: Mit Abrunden wäre die Grundvergütung 2026 327,57 € statt der festgestellten
    327,58 €, die Verordnung 2026 also nicht nachgerechnet. -/
theorem abrunden_traefe_nicht :
    (ausGesetzAbgerundet 352235).grundverguetung = 32757 ∧ feststellung2026.grundverguetung = 32758 ∧
    ausGesetzAbgerundet 352235 ≠ feststellung2026 := by decide

/-- § 2 Abs 3 mit § 3 Abs 4 GehG: Der Bezugsansatz ab 1. 7. 2026 ist der Referenzbetrag, der aus dem Gehalt von A 2 in der
    Gehaltsstufe 8 folgt (`GehG.Gehaltsschema.referenzbetrag`); der der Verordnung 2025 ist der niedrigere Wert bis
    30. 6. 2026. -/
theorem bezugsansatz_2026_aus_gehaltstabelle :
    GehG.Gehaltsschema.referenzbetrag 335270 = feststellung2026.bezugsansatz ∧
    GehG.Gehaltsschema.gehalt .a2 8 = some 335270 ∧
    feststellung2025.bezugsansatz < feststellung2026.bezugsansatz := by decide

/-! ## Stichtag der Beträge -/

/-- Welche festgestellten Beträge an einem Tag gelten (Lesart (2) im Kopf): Verordnung 2025 vom 1. 1. 2025 bis 30. 6. 2026,
    Verordnung 2026 vom 1. 7. 2026 bis 31. 7. 2027 (§ 2 der Verordnung 2026); sonst `none` (nicht modelliert). -/
def feststellungAm (d : Datum) : Option Feststellung :=
  if le ⟨2026, 7, 1⟩ d && le d ⟨2027, 7, 31⟩ then some feststellung2026
  else if le ⟨2025, 1, 1⟩ d && lt d ⟨2026, 7, 1⟩ then some feststellung2025
  else none

/-- Stichtag an allen vier Rändern: der 30. 6. 2026 rechnet mit 2025, der 1. 7. 2026 mit 2026; der 31. 12. 2024 und der
    1. 8. 2027 liegen außerhalb des Modells, der 1. 1. 2025 und der 31. 7. 2027 gerade noch darin. -/
theorem stichtag_feststellung :
    feststellungAm ⟨2026, 6, 30⟩ = some feststellung2025 ∧ feststellungAm ⟨2026, 7, 1⟩ = some feststellung2026 ∧
    feststellungAm ⟨2024, 12, 31⟩ = none ∧ feststellungAm ⟨2025, 1, 1⟩ = some feststellung2025 ∧
    feststellungAm ⟨2027, 7, 31⟩ = some feststellung2026 ∧ feststellungAm ⟨2027, 8, 1⟩ = none := by decide

/-! ## Grundwehrdiener und Zivildiener -/

/-- § 3 Abs 1 und § 5 Abs 1 Z 1 HGG 2001 gegen § 25a Abs 2 Z 1 ZDG: 8,46 vH und 9,3 vH sind zusammen 17,76 vH, der
    Hundertsatz der Grundvergütung des Zivildieners. *Ausgewiesen:* reine Rechnung mit den Zahlen der beiden Gesetze. -/
theorem gleicher_hundertsatz_wie_zivildienst : satzMonatsgeld + satzGrundverguetung = 1776 := by decide

/-- **Befund:** Für jeden Bezugsansatz weicht die Summe der beiden einzeln gerundeten Beträge (Monatsgeld und Grundvergütung)
    höchstens um einen Cent von 17,76 vH ab, gemeinsam gerundet. -/
theorem getrennt_gerundet_hoechstens_ein_cent (r : Nat) :
    betrag satzMonatsgeld r + betrag satzGrundverguetung r ≤ betrag 1776 r + 1 ∧
    betrag 1776 r ≤ betrag satzMonatsgeld r + betrag satzGrundverguetung r + 1 := by
  simp only [betrag, rundeKaufm, satzMonatsgeld, satzGrundverguetung]
  omega

/-- Die Abweichung kommt vor: 2025 ergaben Monatsgeld und Grundvergütung 605,58 €, 17,76 vH gemeinsam gerundet 605,59 €;
    2026 sind beide 625,57 €. -/
theorem getrennt_gerundet_weicht_ab :
    feststellung2025.monatsgeld + feststellung2025.grundverguetung = 60558 ∧ betrag 1776 340983 = 60559 ∧
    feststellung2026.monatsgeld + feststellung2026.grundverguetung = 62557 ∧ betrag 1776 352235 = 62557 := by decide

/-- § 25a Abs 2 Z 1 mit § 26 Abs 2 ZDG: Grundvergütung des Zivildieners in Cent, 17,76 vH des Referenzbetrags `r`, auf
    den nächsten vollen 10-Cent-Betrag aufgerundet. -/
def zivildienstGrundverguetung (r : Nat) : Nat := (1776 * r + 99999) / 100000 * 10

/-- Die Rechnung trifft die Verordnungen zum ZDG: 625,60 € ab 1. 7. 2026 (BGBl. II Nr. 112/2026) und 605,60 € ab
    1. 1. 2025 (BGBl. II Nr. 418/2024). Der Zivildiener bekommt damit 2026 drei Cent, 2025 zwei Cent mehr als der
    Grundwehrdiener an Monatsgeld und Grundvergütung. -/
theorem zivildienst_verordnungen :
    zivildienstGrundverguetung 352235 = 62560 ∧ zivildienstGrundverguetung 340983 = 60560 ∧
    zivildienstGrundverguetung 352235 - (feststellung2026.monatsgeld + feststellung2026.grundverguetung) = 3 ∧
    zivildienstGrundverguetung 340983 - (feststellung2025.monatsgeld + feststellung2025.grundverguetung) = 2 := by
  decide

/-- **Befund:** Für jeden Referenzbetrag liegt die Grundvergütung des Zivildieners zwischen einem Cent unter und zehn Cent
    über Monatsgeld und Grundvergütung des Grundwehrdieners (gleicher Hundertsatz, aber Aufrunden auf 10 Cent gegen
    kaufmännisches Runden jedes Teils auf Cent). -/
theorem zivildiener_hoechstens_zehn_cent_mehr (r : Nat) :
    betrag satzMonatsgeld r + betrag satzGrundverguetung r ≤ zivildienstGrundverguetung r + 1 ∧
    zivildienstGrundverguetung r ≤ betrag satzMonatsgeld r + betrag satzGrundverguetung r + 10 := by
  simp only [betrag, rundeKaufm, satzMonatsgeld, satzGrundverguetung, zivildienstGrundverguetung]
  omega

/-- Beide Schranken sind scharf: Bei einem Referenzbetrag von 2 000,01 € bekäme der Zivildiener 355,30 €, der
    Grundwehrdiener 355,20 € (zehn Cent mehr); bei 125,00 € (ein Rechenbeispiel ohne praktische Bedeutung) 22,20 € gegen
    22,21 € (ein Cent weniger). -/
theorem zivildiener_schranken_scharf :
    zivildienstGrundverguetung 200001 = 35530 ∧ betrag satzMonatsgeld 200001 + betrag satzGrundverguetung 200001 = 35520 ∧
    zivildienstGrundverguetung 12500 = 2220 ∧ betrag satzMonatsgeld 12500 + betrag satzGrundverguetung 12500 = 2221 := by
  decide

/-! ## Der Monatsbezug eines Grundwehrdieners (§ 3 Abs 1, § 5) -/

/-- Die Prämien nach § 5 Abs 2 und 3, wie sie im Monat zustehen. Die Kaderausbildungsprämie setzt den Anspruch auf die
    Freiwilligenprämie voraus („mit Anspruch auf eine Freiwilligenprämie nach Abs. 2“), daher gibt es sie nur zusammen. -/
inductive Praemien where
  /-- Keine Prämie. -/
  | keine
  /-- Freiwilligenprämie (§ 5 Abs 2). -/
  | freiwilligen
  /-- Freiwilligen- und Kaderausbildungsprämie (§ 5 Abs 2 und 3). -/
  | freiwilligenUndKader
  deriving DecidableEq, Repr

/-- Der Monatsbezug eines Grundwehrdieners für einen vollen Kalendermonat (Cent): Monatsgeld (§ 3 Abs 1), Grundvergütung
    oder im Einsatz die erhöhte Grundvergütung (§ 5 Abs 1 Z 1 und 2), dazu die Prämien (§ 5 Abs 2 und 3; mit
    `.freiwilligenUndKader` ein Monat der vorbereitenden Milizausbildung, Lesart (7)). Ohne Dienstgradzulage (§ 4). `none`: ab 2027
    erstmals tauglich (§ 61 Abs 21), dann gilt `monatsbezugNach`. -/
def monatsbezug (erstmalsTauglich : Datum) (f : Feststellung) (einsatz : Bool) (p : Praemien) : Option Nat :=
  if WG.Grundwehrdienst.altesRecht erstmalsTauglich then
    some (f.monatsgeld + (if einsatz then f.erhoehteGrundverguetung else f.grundverguetung) +
      (match p with
       | .keine => 0
       | .freiwilligen => f.freiwilligenpraemie
       | .freiwilligenUndKader => f.freiwilligenpraemie + f.kaderausbildungspraemie))
  else none

/-- Beträge ab 1. 7. 2026: 625,57 € ohne Prämien, 1 410,70 € mit beiden Prämien, 1 013,38 € im Einsatz; sechs volle Monate
    ohne Prämien 3 753,42 €. -/
theorem monatsbezug_2026 :
    monatsbezug ⟨2026, 3, 2⟩ feststellung2026 false .keine = some 62557 ∧
    monatsbezug ⟨2026, 3, 2⟩ feststellung2026 false .freiwilligen = some 114899 ∧
    monatsbezug ⟨2026, 3, 2⟩ feststellung2026 false .freiwilligenUndKader = some 141070 ∧
    monatsbezug ⟨2026, 3, 2⟩ feststellung2026 true .keine = some 101338 ∧
    monatsbezug ⟨2027, 1, 1⟩ feststellung2026 false .keine = none ∧
    monatsbezug ⟨2026, 12, 31⟩ feststellung2026 false .keine = some 62557 := by decide +kernel

/-- Nach dem Gesetz bringt der Einsatz für jeden Bezugsansatz nie weniger, weil 20,31 vH mehr ist als 9,3 vH (für die
    Beträge der Verordnungen folgt das mit `verordnungen_nachgerechnet`, siehe das Beispiel unten). -/
theorem einsatz_nie_weniger (t : Datum) (r : Nat) (p : Praemien) (h : WG.Grundwehrdienst.altesRecht t = true) :
    ∃ a b, monatsbezug t (ausGesetz r) false p = some a ∧ monatsbezug t (ausGesetz r) true p = some b ∧ a ≤ b := by
  simp only [monatsbezug, h, ↓reduceIte, Option.some.injEq, exists_and_left, exists_eq_left', ausGesetz, betrag, rundeKaufm,
    satzGrundverguetung, satzErhoehteGrundverguetung, Bool.false_eq_true]
  omega

/-! ## Freiwilligen- und Kaderausbildungsprämie: Anspruch und Monate (§ 5 Abs 2 und 3) -/

/-- § 5 Abs 2: Ob die Freiwilligenprämie zusteht. Die freiwillige Meldung ist eine Tatsache; ob Wehrpflichtige „auf Grund
    ihrer Eignung und des voraussichtlichen militärischen Bedarfes“ für die Heranbildung „in Betracht kommen“, eine Wertung. Ohne Meldung
    steht „nein“ fest, gleich wie die Wertung ausfällt. Wer ab 2027 erstmals tauglich ist, hat nach § 61 Abs 21 den neuen § 5, der
    keine Freiwilligenprämie kennt (§ 5 Abs 2 neu gibt die Kaderfunktionsprämie, `kaderfunktionspraemie`). -/
def freiwilligenpraemie (erstmalsTauglich : Datum) (gemeldet : Bool) (inBetracht : Wertung) : Wertung :=
  if WG.Grundwehrdienst.altesRecht erstmalsTauglich && gemeldet then inBetracht else .nein

/-- § 5 Abs 3: Die Kaderausbildungsprämie setzt den Anspruch auf die Freiwilligenprämie und die Einteilung zur
    vorbereitenden Milizausbildung (Tatsache) voraus. -/
def kaderausbildungspraemie (freiwilligen : Wertung) (eingeteilt : Bool) : Wertung :=
  if eingeteilt then freiwilligen else .nein

/-- Ohne Meldung steht fest: keine Freiwilligenprämie, und damit keine Kaderausbildungsprämie, für jede Wertung. -/
theorem ohne_meldung_keine_praemie (t : Datum) (w : Wertung) (e : Bool) :
    freiwilligenpraemie t false w = .nein ∧ kaderausbildungspraemie (freiwilligenpraemie t false w) e = .nein := by
  cases e <;> simp [freiwilligenpraemie, kaderausbildungspraemie]

/-- Die Kaderausbildungsprämie steht nur zu, wenn die Freiwilligenprämie zusteht. -/
theorem kader_nur_mit_freiwilligen (w : Wertung) (e : Bool) (h : kaderausbildungspraemie w e = .ja) : w = .ja := by
  cases e <;> simp_all [kaderausbildungspraemie]

/-- Alle Ausgänge: gemeldet und in Betracht `ja`; gemeldet und offen `offen`; gemeldet und nicht in Betracht `nein`. -/
example : freiwilligenpraemie ⟨2026, 3, 2⟩ true .ja = .ja ∧ freiwilligenpraemie ⟨2026, 3, 2⟩ true .offen = .offen ∧
    freiwilligenpraemie ⟨2026, 3, 2⟩ true .nein = .nein ∧ kaderausbildungspraemie .ja true = .ja ∧
    kaderausbildungspraemie .ja false = .nein ∧ freiwilligenpraemie ⟨2026, 12, 31⟩ true .ja = .ja ∧
    freiwilligenpraemie ⟨2027, 1, 1⟩ true .ja = .nein := by decide +kernel

/-- Laufende Nummer des Kalendermonats eines Datums (Jänner 2000 und Februar 2000 folgen aufeinander). -/
def monatsNr (d : Datum) : Nat := d.jahr * 12 + d.monat

/-- § 5 Abs 2 Satz 1 und 2: Zahl der Kalendermonate, die die Freiwilligenprämie berührt, Grundwehrdienst von `antritt` bis
    `ende`, Meldung am Tag `meldung`. Gezählt wird ab dem späteren von Antritts- und Meldemonat (der Monat der Meldung zählt
    mit, § 5 Abs 2 Satz 2; Monate vor dem Antritt nicht, Lesart (4)) bis zum Monat des Endes. Ob ein Rumpfmonat voll zählt,
    ist offen (Lesart (5)). -/
def praemienMonate (antritt ende meldung : Datum) : Nat :=
  monatsNr ende + 1 - max (monatsNr antritt) (monatsNr meldung)

/-- **Befund:** Grundwehrdienst vom 6. 7. 2026 bis 5. 1. 2027. Meldung am 31. 10. 2026: vier berührte Monate (Oktober bis
    Jänner); Meldung am 1. 11. 2026: drei. Meldung vor dem Antritt: sieben berührte Monate (Juli bis Jänner; Juli und Jänner
    nur zum Teil, beide voll gezählt, Lesart (5)). -/
theorem praemie_meldung_monatsende :
    praemienMonate ⟨2026, 7, 6⟩ ⟨2027, 1, 5⟩ ⟨2026, 10, 31⟩ = 4 ∧
    praemienMonate ⟨2026, 7, 6⟩ ⟨2027, 1, 5⟩ ⟨2026, 11, 1⟩ = 3 ∧
    praemienMonate ⟨2026, 7, 6⟩ ⟨2027, 1, 5⟩ ⟨2026, 5, 2⟩ = 7 := by decide

/-- Eine spätere Meldung bringt nie mehr Prämienmonate (für jeden Grundwehrdienst und jedes Paar von Meldetagen in
    zeitlicher Ordnung). -/
theorem praemie_spaeter_nie_mehr (antritt ende m1 m2 : Datum) (h : monatsNr m1 ≤ monatsNr m2) :
    praemienMonate antritt ende m2 ≤ praemienMonate antritt ende m1 := by
  unfold praemienMonate
  omega

/-! ## Dienstgradzulage (§ 4) -/

/-- Verordnung 2026, § 1 Z 3: Dienstgradzulagen in Cent, vom Gefreiten bis zum General (20 Dienstgrade). -/
def dienstgradzulagen2026 : List Nat :=
  [8031, 10039, 12011, 16485, 18457, 20465, 22437, 24445, 26418, 29447, 31419, 33357, 37372, 41846, 45791, 49806,
    54279, 55759, 57238, 58753]

/-- Verordnung 2025, § 1 Z 3: Dienstgradzulagen in Cent, vom Gefreiten bis zum General. -/
def dienstgradzulagen2025 : List Nat :=
  [7774, 9718, 11628, 15958, 17868, 19811, 21721, 23664, 25574, 28506, 30416, 32291, 36178, 40509, 44328, 48215,
    52545, 53978, 55410, 56876]

/-- § 4 Satz 3: Die Zulage des niedrigsten Dienstgrades beträgt mindestens 2 vH, die des höchsten höchstens 17 vH des
    Bezugsansatzes `r`. -/
def imRahmen (r : Nat) (zulagen : List Nat) : Bool :=
  match zulagen.head?, zulagen.getLast? with
  | some n, some h => decide (200 * r ≤ 10000 * n) && decide (10000 * h ≤ 1700 * r)
  | _, _ => false

/-- Streng steigend: jeder höhere Dienstgrad hat eine höhere Zulage. -/
def steigend : List Nat → Bool
  | a :: b :: rest => decide (a < b) && steigend (b :: rest)
  | _ => true

/-- **Befund:** Beide Verordnungen halten den Rahmen des § 4 ein (Gefreiter 80,31 € ≥ 70,45 €, General 587,53 € ≤ 17 vH = 598,7995 € im
    Jahr 2026), und die Zulagen steigen mit dem Dienstgrad (das verlangt § 4 nicht ausdrücklich). -/
theorem dienstgradzulage_im_rahmen :
    imRahmen 352235 dienstgradzulagen2026 = true ∧ imRahmen 340983 dienstgradzulagen2025 = true ∧
    steigend dienstgradzulagen2026 = true ∧ steigend dienstgradzulagen2025 = true := by decide

/-- Gegenprobe an beiden Grenzen: Läge die Zulage des Gefreiten 2026 einen Cent unter 2 vH (70,44 €), wäre der Rahmen
    verletzt, mit 70,45 € nicht; läge die des Generals bei 598,80 € (über 17 vH = 598,7995 €), wäre er verletzt, mit
    598,79 € nicht. -/
example : imRahmen 352235 (7044 :: dienstgradzulagen2026.tail) = false ∧
    imRahmen 352235 (7045 :: dienstgradzulagen2026.tail) = true ∧
    imRahmen 352235 (dienstgradzulagen2026.dropLast ++ [59880]) = false ∧
    imRahmen 352235 (dienstgradzulagen2026.dropLast ++ [59879]) = true := by decide

/-! ## Rumpfmonate (§ 54 Abs 2 und 3) -/

/-- § 54 Abs 2 und 3: Für `tage` Kalendertage eines Monats mit `monatstage` Tagen gebührt der verhältnismäßige Teil des
    Monatsbetrags, kaufmännisch auf Cent gerundet. -/
def anteil (monatsbetrag tage monatstage : Nat) : Nat := rundeKaufm (monatsbetrag * tage) monatstage

/-- Für alle Tage des Monats gebührt genau der Monatsbetrag. -/
theorem anteil_voller_monat (b n : Nat) (hn : 0 < n) : anteil b n n = b := by
  unfold anteil rundeKaufm
  have h : (2 * (b * n) + n) = (2 * b + 1) * n := by rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  rw [h, show 2 * n = n * 2 by omega, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ hn]
  omega

/-- Mehr Tage geben nie weniger. -/
theorem anteil_monoton (b t1 t2 n : Nat) (h : t1 ≤ t2) : anteil b t1 n ≤ anteil b t2 n := by
  unfold anteil rundeKaufm
  apply Nat.div_le_div_right
  have := Nat.mul_le_mul_left b h
  omega

/-- **Beispiel:** Einrücken am 6. 7. 2026: 26 von 31 Julitagen. Monatsgeld 249,93 €, Grundvergütung 274,74 €; ein Tag
    früher (27 Tage) gäbe 259,54 € Monatsgeld. -/
theorem juli_2026_ab_sechstem :
    anteil feststellung2026.monatsgeld 26 31 = 24993 ∧ anteil feststellung2026.grundverguetung 26 31 = 27474 ∧
    anteil feststellung2026.monatsgeld 27 31 = 25954 := by decide

/-- Lesart (5) in Zahlen (2026): Meldung am 31. 10. 2026, Ende am 5. 1. 2027. Zählt der Jänner voll, sind es viermal 523,42 €
    = 2 093,68 €; zählt er nach § 54 Abs 2 mit 5 von 31 Tagen, sind es dreimal 523,42 € und 84,42 €, zusammen 1 654,68 €.
    Ebenso der Antrittsmonat bei einer Meldung vor dem Antritt am 6. 7. 2026: voll 523,42 €, anteilig (26 von 31 Tagen)
    439,00 €. -/
theorem praemie_rumpfmonat_lesarten :
    praemienMonate ⟨2026, 7, 6⟩ ⟨2027, 1, 5⟩ ⟨2026, 10, 31⟩ * feststellung2026.freiwilligenpraemie = 209368 ∧
    anteil feststellung2026.freiwilligenpraemie 5 31 = 8442 ∧
    3 * feststellung2026.freiwilligenpraemie + anteil feststellung2026.freiwilligenpraemie 5 31 = 165468 ∧
    anteil feststellung2026.freiwilligenpraemie 26 31 = 43900 := by decide

/-! ## Fahrtkosten und Freifahrt (§ 7 Abs 3, § 8 Abs 1 und 2) -/

/-- § 7 Abs 3: Der Anspruch auf Fahrtkostenvergütung ist rechtzeitig geltend gemacht, wenn das am 28. Tag nach dem Ende der
    Fahrt oder früher geschieht (Lesart (1)). -/
def fahrtkostenRechtzeitig (fahrtEnde geltend : Datum) : Bool := le geltend (plusTage fahrtEnde 28)

/-- Grenze beidseitig: Fahrt beendet am 5. 7. 2026 (Sonntag); am 2. 8. 2026 noch rechtzeitig, am 3. 8. 2026 erloschen. -/
theorem fahrtkosten_frist_grenze :
    fahrtkostenRechtzeitig ⟨2026, 7, 5⟩ ⟨2026, 8, 2⟩ = true ∧
    fahrtkostenRechtzeitig ⟨2026, 7, 5⟩ ⟨2026, 8, 3⟩ = false := by decide

/-- § 8 Abs 1 Satz 2: Freifahrt nur bei einer Wegstrecke (in Metern) von mehr als zwei Kilometern. -/
def freifahrtStrecke (meter : Nat) : Bool := decide (2000 < meter)

/-- Grenze beidseitig: 2 000 m keine Freifahrt, 2 001 m Freifahrt. -/
theorem freifahrt_grenze : freifahrtStrecke 2000 = false ∧ freifahrtStrecke 2001 = true := by decide

/-- § 8 Abs 2: Vergütet werden Fahrtkosten für höchstens 320 Kilometer im Monat. -/
def vergueteteKilometer (km : Nat) : Nat := min km 320

/-- Grenze beidseitig: 320 km voll, der 321. km nicht mehr. -/
theorem vergueteteKilometer_grenze : vergueteteKilometer 320 = 320 ∧ vergueteteKilometer 321 = 320 ∧
    vergueteteKilometer 319 = 319 := by decide

/-! ## Die allgemeinen Sätze an konkreten Zahlen -/

/-- `einsatz_nie_weniger` mit dem Bezugsansatz 2026: Mit `verordnungen_nachgerechnet` gilt es auch für die Beträge der
    Verordnung (625,57 € ohne, 1 013,38 € mit Einsatz). -/
example : ∃ a b, monatsbezug ⟨2026, 3, 2⟩ feststellung2026 false .keine = some a ∧
    monatsbezug ⟨2026, 3, 2⟩ feststellung2026 true .keine = some b ∧ a ≤ b := by
  rw [← (verordnungen_nachgerechnet).1]
  exact einsatz_nie_weniger _ 352235 .keine (by decide +kernel)

/-- `getrennt_gerundet_hoechstens_ein_cent` in beide Richtungen: 2025 ein Cent weniger (`getrennt_gerundet_weicht_ab`); ein
    Cent mehr etwa bei einem Bezugsansatz von 6 Cent (Rechenbeispiel ohne praktische Bedeutung: 1 + 1 gegen 1 Cent). -/
example : betrag satzMonatsgeld 6 + betrag satzGrundverguetung 6 = betrag 1776 6 + 1 ∧
    betrag satzMonatsgeld 340983 + betrag satzGrundverguetung 340983 + 1 = betrag 1776 340983 :=
  ⟨by decide, by decide⟩

/-- `ohne_meldung_keine_praemie` und `kader_nur_mit_freiwilligen` an einem Grundwehrdiener, der sich nicht meldet, und an einem,
    dessen Eignung offen ist. -/
example : freiwilligenpraemie ⟨2026, 3, 2⟩ false .ja = .nein ∧
    kaderausbildungspraemie (freiwilligenpraemie ⟨2026, 3, 2⟩ false .ja) true = .nein ∧
    kaderausbildungspraemie (freiwilligenpraemie ⟨2026, 3, 2⟩ true .offen) true ≠ .ja :=
  ⟨(ohne_meldung_keine_praemie _ .ja true).1, (ohne_meldung_keine_praemie _ .ja true).2, by decide +kernel⟩

/-- `praemie_spaeter_nie_mehr` am Grundwehrdienst vom 6. 7. 2026 bis 5. 1. 2027: Meldung am 31. 10. gegen 1. 11. 2026. -/
example : praemienMonate ⟨2026, 7, 6⟩ ⟨2027, 1, 5⟩ ⟨2026, 11, 1⟩ ≤ praemienMonate ⟨2026, 7, 6⟩ ⟨2027, 1, 5⟩ ⟨2026, 10, 31⟩ :=
  praemie_spaeter_nie_mehr _ _ _ _ (by decide)

/-- `anteil_voller_monat` und `anteil_monoton` mit dem Monatsgeld 2026 im Juli: 31 von 31 Tagen sind 297,99 €, 26 Tage nie
    mehr als 27. -/
example : anteil feststellung2026.monatsgeld 31 31 = 29799 ∧
    anteil feststellung2026.monatsgeld 26 31 ≤ anteil feststellung2026.monatsgeld 27 31 :=
  ⟨anteil_voller_monat _ _ (by decide), anteil_monoton _ _ _ _ (by decide)⟩

/-! ## Wehrdienstreformgesetz: § 5 ab 2027 -/

/-- § 5 Abs 1 Z 1 ab 2027: Grundvergütung, 19,94 vH. -/
def satzGrundverguetungNeu : Nat := 1994
/-- § 5 Abs 1 Z 2 ab 2027: erhöhte Grundvergütung im Einsatz, 30,95 vH. -/
def satzErhoehteGrundverguetungNeu : Nat := 3095
/-- § 5 Abs 2 ab 2027: Kaderfunktionsprämie, 7,1 vH. -/
def satzKaderfunktionspraemie : Nat := 710

/-- § 5 Abs 2 ab 2027: Gebührt die Kaderfunktionsprämie? `inBetracht`: für eine Offiziers- oder Unteroffiziersfunktion (Wertung);
    `gemeldetMiliz`: freiwillige Meldung zu Milizübungen; `mitteilungZeitsoldat`: Mitteilung nach § 23 Abs 2 Z 1 WG 2001. -/
def kaderfunktionspraemie (inBetracht : Wertung) (gemeldetMiliz mitteilungZeitsoldat : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (gemeldetMiliz || mitteilungZeitsoldat)) inBetracht

/-- Der Monatsbezug eines Grundwehrdieners oder Zeitsoldaten (Cent) nach der Fassung, die für ihn gilt: bei erster Tauglichkeit vor 2027
    Monatsgeld und Grundvergütung der alten Fassung, sonst mit 19,94 bzw. 30,95 vH; `kader`: Kaderfunktionsprämie (nur neues Recht). -/
def monatsbezugNach (erstmalsTauglich : Datum) (bezugsansatz : Nat) (einsatz kader : Bool) : Nat :=
  if WG.Grundwehrdienst.altesRecht erstmalsTauglich then
    betrag satzMonatsgeld bezugsansatz +
      betrag (if einsatz then satzErhoehteGrundverguetung else satzGrundverguetung) bezugsansatz
  else
    betrag satzMonatsgeld bezugsansatz +
      betrag (if einsatz then satzErhoehteGrundverguetungNeu else satzGrundverguetungNeu) bezugsansatz +
      (if kader then betrag satzKaderfunktionspraemie bezugsansatz else 0)

/-- **Befund:** Beim Referenzbetrag der Verordnung 2026: ab 2027 erstmals tauglich 1 000,35 € statt 625,57 €, mit Kaderfunktionsprämie
    1 250,44 €, im Einsatz 1 388,16 €. -/
theorem monatsbezug_neu_2027 :
    monatsbezugNach ⟨2027, 1, 1⟩ 352235 false false = 100035 ∧ monatsbezugNach ⟨2026, 12, 31⟩ 352235 false false = 62557 ∧
    monatsbezugNach ⟨2027, 1, 1⟩ 352235 false true = 125044 ∧ monatsbezugNach ⟨2027, 1, 1⟩ 352235 true false = 138816 := by
  decide +kernel

example : kaderfunktionspraemie .ja false true = .ja ∧ kaderfunktionspraemie .ja false false = .nein ∧
    kaderfunktionspraemie .offen true false = .offen := by decide

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : monatsbezugNach ⟨2026, 12, 31⟩ 352235 true false = betrag satzMonatsgeld 352235 + betrag satzErhoehteGrundverguetung 352235 ∧
    monatsbezugNach ⟨2026, 12, 31⟩ 100050 false false = betrag satzMonatsgeld 100050 + betrag satzGrundverguetung 100050 := by decide +kernel

end AustrianLawLean.HGG.Bezuege
