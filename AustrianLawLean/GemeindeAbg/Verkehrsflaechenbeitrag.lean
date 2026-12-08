import AustrianLawLean.GemeindeAbg.Aufschliessung

/-!
# Oberösterreichischer Verkehrsflächenbeitrag (§§ 19 bis 21 Oö. Bauordnung 1994)

Fassung: RIS, Landesrecht Oberösterreich in der geltenden Fassung am 7. Dezember 2026 (Abruf am 8. 12. 2026), CC BY 4.0. Oö. Bauordnung 1994 (Gesetzesnummer 10000411, LGBl. Nr. 66/1994):
§ 19 (`LOO40007171`), § 20 (`LOO40027090`, ab 1. 9. 2026), § 21 (`LOO40013664`), § 3 Abs 2 Z 5 (`LOO40022377`, nur als Verweis des § 21). Oö. Einheitssatz-Verordnung 2011 (Gesetzesnummer 20000619, LGBl. Nr. 81/2010):
§ 1 (`LOO40010775`), § 2 (`LOO40010776`); Kundmachungen LGBl. Nr. 41/2022 und 26/2023 (Landesgesetzblatt-Suche, ohne Dokumentnummer). Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) hat für §§ 19, 20 und 21 und die Einheitssatz-Verordnung dieselben Dokumente
und denselben Text: **keine Änderung zum 1. 1. 2027**. § 20 Abs 7 wurde mit LGBl. Nr. 62/2026 (Oö. Deregulierungsgesetz 2026, in Kraft 1. 9. 2026) nur redaktionell geändert (Bezeichnung der Bundesanstalt Statistik Österreich). Der Verkehrsflächenbeitrag ist eine Gemeindeabgabe
(Interessentenbeitrag, § 16 Abs 1 Z 15 FAG 2024); der **Aufschließungsbeitrag** nach dem Oö. Raumordnungsgesetz 1994 (`GemeindeAbg.Aufschliessung`, `ooeVerkehrsflaeche`) ist ein anderer Beitrag, der an dieselbe Berechnung anknüpft (VwGH 29. 6. 2022, Ro 2020/16/0014).

Zitate (Wortlaut RIS):
* **§ 19 Abs 1 und 4 (`LOO40007171`):** „Anläßlich der Erteilung einer Baubewilligung für den Neu-, Zu- oder Umbau von Gebäuden, die durch eine öffentliche Verkehrsfläche der Gemeinde oder des Landes (§ 8 Oö. Straßengesetz 1991) aufgeschlossen sind, hat die Gemeinde dem Eigentümer des Bauplatzes oder des Grundstücks, auf dem das Gebäude errichtet werden soll oder schon besteht, mit Bescheid einen Beitrag zu den Kosten der Herstellung dieser öffentlichen Verkehrsfläche (Verkehrsflächenbeitrag) vorzuschreiben. Ausgenommen sind Radfahr-, Fußgänger- und Wanderwege.“ „Abgabepflichtig ist derjenige, der im Zeitpunkt der Vorschreibung Eigentümer des Grundstücks ist.“
  Abs 2: „Wird ein Gebäude oder der Bauplatz (das Grundstück), auf dem ein Gebäude errichtet werden soll oder schon besteht, durch mehrere öffentliche Verkehrsflächen aufgeschlossen, gilt hinsichtlich der Beitragspflicht Folgendes: 1. Der Beitrag darf nur für eine dieser Verkehrsflächen vorgeschrieben werden. 2. Ergibt die Beitragsberechnung unterschiedlich hohe Beträge, ist der Beitrag für jene Verkehrsfläche vorzuschreiben, hinsichtlich welcher sich der niedrigste Beitrag ergibt. 3. Ergibt die Beitragsberechnung gemäß Z 2 gleich hohe Beträge für (eine) Verkehrsfläche(n) des Landes und der Gemeinde, ist der Beitrag hinsichtlich letzterer vorzuschreiben.“
* **§ 20 Abs 2 bis 4 (`LOO40027090`):** „Die Höhe des Beitrags ist gleich dem Produkt aus der anrechenbaren Breite der öffentlichen Verkehrsfläche, der anrechenbaren Frontlänge und dem Einheitssatz.“ „Die anrechenbare Breite der öffentlichen Verkehrsfläche beträgt unabhängig von ihrer tatsächlichen Breite drei Meter.“ „Anrechenbare Frontlänge ist die Seite eines mit dem Bauplatz oder dem zu bebauenden oder bereits bebauten Grundstück flächengleichen Quadrats. Abweichend davon beträgt die anrechenbare Frontlänge jedoch 1. bei land- und forstwirtschaftlich genutzten Grundstücken sowie bei Grundstücken, die gemäß § 22 Abs. 1a oder § 30 Abs. 2 bis 4 und 6 bis 10 Oö. Raumordnungsgesetz 1994 genutzt werden, höchstens 40 Meter, sofern letztere nicht unter Z 2 fallen, 2. bei betrieblich genutzten Grundstücken a) mit einer Fläche bis 2.500 m² höchstens 40 Meter, b) mit einer Fläche von mehr als 2.500 m² bis 5.000 m² höchstens 50 Meter, c) mit einer Fläche von mehr als 5.000 m² bis 10.000 m² höchstens 60 Meter, d) mit einer Fläche von mehr als 10.000 m² bis 20.000 m² höchstens 80 Meter; e) mit einer Fläche von mehr als 20.000 m² höchstens 120 Meter.“
  Abs 5: „Den Einheitssatz hat die Landesregierung durch Verordnung festzusetzen“; „Für öffentliche Verkehrsflächen der Gemeinde hat der Gemeinderat durch Verordnung einen niedrigeren oder höheren Einheitssatz pro Quadratmeter festzusetzen, wenn auf Grund der örtlichen Verhältnisse in der Gemeinde die durchschnittlichen Straßenerrichtungskosten niedriger oder höher sind als die von der Landesregierung der Festsetzung des Einheitssatzes zugrunde gelegten Durchschnittskosten.“
  Abs 6: „darf der Beitrag anlässlich der Erteilung der Baubewilligung oder der Tragkörperherstellung nur bis zu 50% vorgeschrieben werden; der ausständige Rest ist anlässlich der Fertigstellung vorzuschreiben.“
  Abs 7: „Sonstige oder frühere, insbesondere auch auf Grund privatrechtlicher Vereinbarungen oder anderer gesetzlicher Bestimmungen für die Herstellung der öffentlichen Verkehrsfläche geleistete Beiträge sind auf den Verkehrsflächenbeitrag anzurechnen, wobei die Beiträge, bezogen auf den von der Bundesanstalt Statistik Österreich kundgemachten Verbraucherpreisindex und den Monat ihrer vollständigen Entrichtung, um jenen Prozentsatz zu ändern sind, um den sich dieser Index geändert hat.“
* **§ 21 Abs 1 und 2 (`LOO40013664`):** „Der Verkehrsflächenbeitrag entfällt, wenn die Baubewilligung erteilt wird für 1. den Neu-, Zu- oder Umbau von Gebäuden im Sinn des § 3 Abs. 2 Z 5; 2. den Ausbau eines Dachraumes oder Dachgeschoßes; 3. den sonstigen Zu- oder Umbau von Gebäuden, durch den die Nutzfläche insgesamt höchstens um 100 m² vergrößert wird; 4. den Neu-, Zu- oder Umbau von Gebäuden im Hofbereich eines land- und forstwirtschaftlichen Betriebs sowie von sonstigen Gebäuden, wenn a) die Aufschließung durch eine öffentliche Verkehrsfläche erfolgt, deren Errichtung im Weg einer Beitrags- oder Interessentengemeinschaft finanziert wird oder wurde, und b) der Hofbereich oder das sonstige Gebäude mit einem entsprechenden Anteil in die Beitrags- oder Interessentengemeinschaft einbezogen war oder ist; 5. den Neu-, Zu- oder Umbau von Gebäuden der Gebietskörperschaften und Gemeindeverbände, wenn sie in Erfüllung öffentlich-rechtlicher Verpflichtungen oder zur Befriedigung öffentlichen (kommunalen) Bedarfs als Träger privater Rechte tätig werden.“
  „Der Verkehrsflächenbeitrag ermäßigt sich um 60%, wenn die Baubewilligung erteilt wird für den Neu-, Zu- oder Umbau von 1. Gebäuden, die nach wohnbauförderungsrechtlichen Bestimmungen gefördert werden oder wurden; 2. ausschließlich Wohnzwecken dienenden Gebäuden – auch in verdichteter Flachbauweise – mit höchstens drei Wohnungen; 3. Gebäuden, die gemeinnützigen oder öffentlichen Zwecken dienen; 4. Gebäuden von Klein- oder Mittelbetrieben sowie von land- und forstwirtschaftlichen Betrieben.“
* **§ 3 Abs 2 Z 5 (`LOO40022377`):** „Baubewilligungen für Gebäude, die nicht für Wohnzwecke bestimmt sind und baurechtlich nur untergeordnete Bedeutung haben (wie Garagen, kleine Kapellen, Garten- und Gerätehütten, Boots- und Badehütten, Gebäude für Umspann-, Umform- und Schaltanlagen und dgl. jeweils mit einer bebauten Fläche bis zu 70 m2), wenn Interessen an einer zweckmäßigen und geordneten Bebauung dadurch nicht verletzt werden.“
* **Einheitssatz-Verordnung 2011 § 1 und § 2 (`LOO40010775`, `LOO40010776`):** „Der Einheitssatz für die Berechnung des Beitrags zu den Kosten der Herstellung öffentlicher Verkehrsflächen des Landes und der Gemeinden wird nach den durchschnittlichen Straßenerrichtungskosten“ „mit 65 Euro pro Quadratmeter festgesetzt.“ „Der im § 1 festgelegte Einheitssatz ändert sich jeweils zum 1. Mai entsprechend den durchschnittlichen Änderungen des von der Bundesanstalt „Statistik Österreich“ für das vorangegangene Jahr verlautbarten Baukostenindex für den Straßenbau (Basisjahr 2005) oder eines an seine Stelle tretenden Index, soweit sich die Indexzahl um mehr als 10 % geändert hat.“ „Eine solchermaßen ermittelte Änderung des Einheitssatzes wird nur dann wirksam, wenn der geänderte Betrag von der Landesregierung vor dem Stichtag 1. Mai im Landesgesetzblatt für Oberösterreich kundgemacht wurde.“
* **Kundmachung LGBl. Nr. 26/2023 (28. 3. 2023):** „Der für die Berechnung des Verkehrsflächenbeitrags anzuwendende Einheitssatz (§ 1 Oö. Einheitssatz-Verordnung 2011) wird mit Wirksamkeit 1. Mai 2023 mit 95 Euro festgesetzt.“ **Kundmachung LGBl. Nr. 41/2022 (28. 4. 2022):** „Der für die Berechnung des Verkehrsflächenbeitrags anzuwendende Einheitssatz (§ 1 Oö. Einheitssatz-Verordnung 2011) wird mit 1. Mai 2022 mit 81 Euro festgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (8. 12. 2026): beim VwGH `ris.py judikatur "BauO OÖ 1994 §19"`, `"§20"` und `"§21"` (67, 50 und 13 Treffer, alle Rechtssätze).
* **Ermäßigung für Klein- und Mittelbetriebe (§ 21 Abs 2 Z 4):** VwGH 3. 6. 2020, Ro 2020/16/0003 (ECLI:AT:VWGH:2020:RO2020160003.J02, Stammrechtssatz VwGH 15. 12. 2016, 2013/17/0760): „Die beiden in dem Erkenntnis genannten Voraussetzungen müssen kumulativ vorliegen. Dass einem Klein- oder Mittelbetrieb eine Baubewilligung für ein Gebäude, das von dem Betrieb sodann vermietet wird, erteilt wird, fällt daher nicht unter den in Rede stehenden Ausnahmetatbestand.“
  Derselbe Rechtssatz (J02) fasst VwGH 18. 4. 2008, 2008/17/0055, so zusammen: Die Ermäßigung greife ein, „wenn eine betriebliche Tätigkeit in dem Gebäude durch den Klein- oder Mittelbetrieb entfaltet wird, dem die Baubewilligung erteilt wurde“. Im Rechtssatz zu 2008/17/0055 selbst (RIS JWR_2008170055_20080418X01) steht: „Schon nach dem Wortlaut des Gesetzes kommt es auf die Erteilung der Baubewilligung (und somit auf die betriebliche Nutzung des Gebäudes) im Zusammenhang mit Klein- oder Mittelbetrieben an.“ Das Modell folgt dem (`kmuBetriebImGebaeude`, **Anwendung** der Rechtsprechung auf § 21 Abs 2 Z 4 in der Fassung 1998; der Wortlaut ist in der geltenden Fassung gleich).
* **Dachausbau (§ 21 Abs 1 Z 2):** VwGH 31. 1. 2024, Ra 2021/13/0043 (ECLI:AT:VWGH:2024:RA2021130043.L01): Der „Ausbau“ eines Dachraumes oder Dachgeschoßes kann „grundsätzlich auch ein die Beitragspflicht auslösender ‚Zubau‘ oder ‚Umbau‘ eines Gebäudes“ sein; die Ausnahme in Z 2 nimmt ihn von der Beitragspflicht aus.
* **Verkehrsfläche (§ 19 Abs 1):** VwGH 20. 9. 2023, Ra 2022/13/0013 (ECLI:AT:VWGH:2023:RA2022130013.L01): Ein Gehsteig ist Bestandteil einer Straße und „stellt damit jedenfalls eine Verkehrsfläche im Sinne des § 19 OÖ BauO 1994 dar“. **Anrechnung (§ 20 Abs 7):** L03 desselben Erkenntnisses: § 20 Abs 7 „sieht ausdrücklich auch die Anrechnung von Sachleistungen vor“.
* **Keine Rechtsprechung mit Zahlen im veröffentlichten Sachverhalt** (die Rechtssätze nennen Beträge nicht; Entscheidungstexte sind in der OGD-Schnittstelle nicht abrufbar): **kein Praxisfall.**

## Befunde

* **Der Beitrag für ein Grundstück mit 800 m² ist 3 mal 28,28 Meter mal 95 Euro je Quadratmeter, also 8 059,80 Euro, und mit der Ermäßigung für Wohngebäude 3 223,92 Euro (`beitrag_efh`).** Die Frontlänge ist die Seite des flächengleichen Quadrats (Wurzel aus der Fläche, hier 28,28 Meter), die anrechenbare Breite ist immer drei Meter, gleichgültig wie breit die Straße ist.
* **Der Einheitssatz steht nicht im Gesetz, sondern in einer Verordnung mit Indexanpassung; geltend 95 Euro seit 1. Mai 2023.** Der Grundbetrag der Verordnung ist 65 Euro (seit 1. 1. 2011), die Kundmachungen setzen 81 Euro ab 1. 5. 2022 und 95 Euro ab 1. 5. 2023 fest (`einheitssatz_stufen`). Eine Anpassung wirkt nur, wenn sie vor dem 1. Mai kundgemacht wurde: Für 2024, 2025 und 2026 wurde keine gefunden, daher gilt der Satz von 95 Euro 2026 und in der Fassung ab 1. 1. 2027 weiter.
  Für den **1. Mai 2027** ist eine Anpassung möglich und bis 7. 12. 2026 nicht kundgemacht: Das Modell sagt `nichtGelesen`, nicht „95 Euro“ (`einheitssatz_2027_mai`). Für den Zeitraum 2011 bis April 2022 steht nur der Grundbetrag (65 Euro) und die Kundmachung LGBl. Nr. 39/2013 (Betrag nicht gelesen, in der Landesgesetzblatt-Suche nicht gefunden): ebenfalls `nichtGelesen`.
* **Wohnhaus bis drei Wohnungen, wohnbaugefördertes Gebäude, gemeinnütziges oder öffentliches Gebäude und Gebäude von Klein- oder Mittelbetrieben zahlen nur 40 vH** (Ermäßigung um 60 %, `ermaessigung_vierzig`); der Entfall (Dachausbau, Zubau bis 100 m² Nutzfläche, untergeordnete Gebäude) geht der Ermäßigung vor (`entfall_vor_ermaessigung`), die Ermäßigung wirkt nur einmal, auch wenn mehrere Ziffern zutreffen (`ermaessigung_nur_einmal`).
* **Frontlängen sind bei Land- und Forstwirtschaft auf 40 Meter, bei Betrieben je nach Fläche auf 40 bis 120 Meter gedeckelt** (`front_deckel`); für alle übrigen Grundstücke (etwa Wohnbauland) gibt es keinen Deckel: Eine Wohnbaufläche von 10 000 m² hat die volle Frontlänge von 100 Metern (`front_wohnen_ohne_deckel`).
* **Bei mehreren Verkehrsflächen wird nur eine, und zwar die mit dem niedrigsten Beitrag, vorgeschrieben (§ 19 Abs 2, `waehle2_niedrigster`);** bei Gleichheit gilt die Gemeinde (`waehle2_gleich`).

**Annahmen:** (1) Beträge in Cent, Flächen in ganzen m², Frontlänge in Zentimetern (Seite des flächengleichen Quadrats auf Zentimeter abgerundet mit `GemeindeAbg.Aufschliessung.seitenlaengeCm`; der Wortlaut regelt keine Rundung); der Beitrag wird auf ganze Cent abgerundet. (2) Der Einheitssatz ist der Satz zur Zeit der Vorschreibung (der Wortlaut sagt es nur für die Teilvorschreibung in § 20 Abs 6). (3) Der Einheitssatz der Gemeinde für ihre Verkehrsflächen (Gemeinderatsverordnung nach Abs 5 zweiter Satz) ist Eingabe; die einzelnen Gemeinden wurden nicht abgefragt, deshalb gilt ohne Eingabe der Satz der Landesregierung (Lesart: Der Gemeinderat „hat“ einen anderen Satz festzusetzen, „wenn“ die Kosten abweichen; ohne Verordnung der Gemeinde gilt der Satz des Landes).
(4) Die Voraussetzungen der Entfalls- und Ermäßigungsziffern sind **Eingaben ohne Voreinstellung** (`Bool` und Nutzfläche in m²); die Feststellung etwa des Gebäudes nach § 3 Abs 2 Z 5 (nicht für Wohnzwecke, untergeordnete Bedeutung, bebaute Fläche bis 70 m², keine Verletzung der Interessen an einer zweckmäßigen und geordneten Bebauung) ist nicht modelliert. (5) Die Ermäßigung für Klein- oder Mittelbetriebe setzt nach der Rechtsprechung betriebliche Tätigkeit im Gebäude durch den begünstigten Betrieb selbst voraus (Eingabe `kmuBetriebImGebaeude`); „Klein- oder Mittelbetrieb“ ist nicht definiert.

## Nicht modelliert

* Die Bauplatz- und Grundstücksgrenzen (§ 20 Abs 4a: Baufläche und angrenzendes Grundstück, wirtschaftliche Einheit), die erneute Vorschreibung bei Veränderung des Bauplatzes (Abs 4b), die Einmaligkeit je Grundstücksfläche (Abs 1), die Neuberechnung bei Wegfall der Ermäßigung (§ 21 Abs 3), die Vorschreibung bei Errichtung der Verkehrsfläche nach der Baubewilligung (§ 19 Abs 3), die Aufschließung durch Radfahr-, Fußgänger- und Wanderwege (nach § 19 Abs 1 zweiter Satz ausgenommen), die Einheitssätze einzelner Gemeinden (Verordnungen der Gemeinderäte).
* Die Anrechnung früherer Beiträge (Abs 7) ist nur als Rechenschritt `angerechnet` modelliert (Indexveränderung als Eingaben); Sach- und Dienstleistungen und der Nachweis (glaubhaft machen) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.Verkehrsflaechenbeitrag

open Aufschliessung (seitenlaengeCm)

/-- Die Nutzung des Grundstücks für die Höchstlänge der anrechenbaren Frontlänge (§ 20 Abs 4). -/
inductive Nutzung where
  /-- Alle übrigen Grundstücke (etwa Wohnbauland): kein Deckel. -/
  | allgemein
  /-- Land- und forstwirtschaftlich genutzte Grundstücke und Grundstücke nach § 22 Abs 1a oder § 30 Oö. Raumordnungsgesetz, soweit nicht betrieblich (Z 1): höchstens 40 Meter. -/
  | landForst
  /-- Betrieblich genutzte Grundstücke (Z 2): Deckel je nach Fläche. -/
  | betrieblich
  deriving DecidableEq, Repr

/-- § 20 Abs 4: Die Höchstlänge der anrechenbaren Frontlänge in Zentimetern; `none`, wenn es keinen Deckel gibt. Betrieblich: bis 2 500 m² 40 m, bis 5 000 m² 50 m, bis 10 000 m² 60 m, bis 20 000 m² 80 m, darüber 120 m. -/
def hoechstFrontCm : Nutzung → Nat → Option Nat
  | .allgemein, _ => none
  | .landForst, _ => some 4000
  | .betrieblich, f => some (if f ≤ 2500 then 4000 else if f ≤ 5000 then 5000 else if f ≤ 10000 then 6000 else if f ≤ 20000 then 8000 else 12000)

/-- § 20 Abs 4: Die anrechenbare Frontlänge in Zentimetern: die Seite des flächengleichen Quadrats (Fläche in m²), begrenzt auf die Höchstlänge. -/
def frontlaengeCm (n : Nutzung) (flaecheM2 : Nat) : Nat :=
  match hoechstFrontCm n flaecheM2 with
  | none => seitenlaengeCm flaecheM2
  | some h => min (seitenlaengeCm flaecheM2) h

/-- § 20 Abs 3: Die anrechenbare Breite in Zentimetern (drei Meter, unabhängig von der tatsächlichen Breite). -/
def breiteCm : Nat := 300

/-- Der Träger der öffentlichen Verkehrsfläche (§ 19 Abs 1): Gemeinde oder Land. -/
inductive Traeger where
  /-- Verkehrsfläche der Gemeinde. -/
  | gemeinde
  /-- Verkehrsfläche des Landes. -/
  | land
  deriving DecidableEq, Repr

/-- Der Einheitssatz: ein Betrag in Cent je Quadratmeter oder nicht gelesen (kein Satz für diesen Zeitpunkt im RIS gelesen). -/
inductive Einheitssatz where
  /-- Der Einheitssatz in Cent je Quadratmeter. -/
  | cent (n : Nat)
  /-- Nicht gelesen: Der Wert für den Zeitpunkt ist im RIS nicht gelesen (nicht: null und nicht: der letzte Wert). -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- Oö. Einheitssatz-Verordnung 2011 § 1 und § 2 mit den Kundmachungen LGBl. Nr. 41/2022 und 26/2023: Der Einheitssatz der Landesregierung im Monat `monat` des Jahres `jahr` (Zeitpunkt der Vorschreibung): 95 Euro von 1. 5. 2023 bis 30. 4. 2027, 81 Euro von 1. 5. 2022 bis 30. 4. 2023. Davor (Grundbetrag 65 Euro seit 1. 1. 2011, Kundmachung LGBl. Nr. 39/2013 nicht gelesen) und ab dem 1. 5. 2027 (Anpassung möglich, bis 7. 12. 2026 nicht kundgemacht): `nichtGelesen`. -/
def landesEinheitssatz (jahr monat : Nat) : Einheitssatz :=
  let z := jahr * 100 + monat
  if 202705 ≤ z then .nichtGelesen
  else if 202305 ≤ z then .cent 9500
  else if 202205 ≤ z then .cent 8100
  else .nichtGelesen

/-- § 20 Abs 5: Für Verkehrsflächen des Landes gilt der Einheitssatz der Landesregierung; für Verkehrsflächen der Gemeinde der Einheitssatz, den der Gemeinderat durch Verordnung festgesetzt hat (Eingabe, Cent je m²), sonst der des Landes (Annahme 3). -/
def einheitssatz (t : Traeger) (gemeinde : Option Nat) (jahr monat : Nat) : Einheitssatz :=
  match t, gemeinde with
  | .gemeinde, some c => .cent c
  | _, _ => landesEinheitssatz jahr monat

/-- § 20 Abs 2: Der Beitrag vor Entfall und Ermäßigung in Cent: anrechenbare Breite mal anrechenbare Frontlänge mal Einheitssatz (Breite in cm mal Länge in cm durch 10 000 gibt m²), abgerundet; `none`, wenn der Einheitssatz nicht gelesen ist. -/
def beitragRoh (n : Nutzung) (flaecheM2 : Nat) (es : Einheitssatz) : Option Nat :=
  match es with
  | .cent c => some (breiteCm * frontlaengeCm n flaecheM2 * c / 10000)
  | .nichtGelesen => none

/-- Die Voraussetzungen der Entfalls- und Ermäßigungsziffern des § 21 (alle Eingaben, keine Voreinstellung). -/
structure Vorhaben where
  /-- Abs 1 Z 1: Gebäude im Sinn des § 3 Abs 2 Z 5 (nicht für Wohnzwecke, untergeordnete Bedeutung, bebaute Fläche bis 70 m², keine Verletzung der Interessen an einer geordneten Bebauung). -/
  gebaeudeNachBauO3Abs2Z5 : Bool
  /-- Abs 1 Z 2: Ausbau eines Dachraumes oder Dachgeschoßes. -/
  dachausbau : Bool
  /-- Abs 1 Z 3: sonstiger Zu- oder Umbau. -/
  sonstigerZuUmbau : Bool
  /-- Abs 1 Z 3: Um wie viele Quadratmeter die Nutzfläche insgesamt vergrößert wird. -/
  nutzflaechenZuwachsM2 : Nat
  /-- Abs 1 Z 4 lit a: Aufschließung durch eine Verkehrsfläche, die im Weg einer Beitrags- oder Interessentengemeinschaft finanziert wird oder wurde. -/
  aufschliessungDurchGemeinschaft : Bool
  /-- Abs 1 Z 4 lit b: Hofbereich oder Gebäude mit entsprechendem Anteil in die Gemeinschaft einbezogen. -/
  inGemeinschaftEinbezogen : Bool
  /-- Abs 1 Z 5: Gebäude der Gebietskörperschaften und Gemeindeverbände in Erfüllung öffentlich-rechtlicher Verpflichtungen oder zur Befriedigung öffentlichen Bedarfs als Träger privater Rechte. -/
  oeffentlichesGebaeude : Bool
  /-- Abs 2 Z 1: nach wohnbauförderungsrechtlichen Bestimmungen gefördert (oder gefördert worden). -/
  wohnbaugefoerdert : Bool
  /-- Abs 2 Z 2: ausschließlich Wohnzwecken dienendes Gebäude. -/
  ausschliesslichWohnzwecke : Bool
  /-- Abs 2 Z 2: Zahl der Wohnungen. -/
  wohnungen : Nat
  /-- Abs 2 Z 3: Gebäude für gemeinnützige oder öffentliche Zwecke. -/
  gemeinnuetzigOeffentlich : Bool
  /-- Abs 2 Z 4: Klein- oder Mittelbetrieb (oder land- und forstwirtschaftlicher Betrieb), der im Gebäude selbst betrieblich tätig ist (nicht vermietet; Rechtsprechung, Annahme 5). -/
  kmuBetriebImGebaeude : Bool
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Der Beitrag entfällt bei einer der fünf Ziffern (Z 3 nur bei einer Vergrößerung der Nutzfläche um höchstens 100 m², Z 4 nur mit beiden Voraussetzungen a und b). -/
def entfaellt (v : Vorhaben) : Bool :=
  v.gebaeudeNachBauO3Abs2Z5 || v.dachausbau || (v.sonstigerZuUmbau && decide (v.nutzflaechenZuwachsM2 ≤ 100)) ||
    (v.aufschliessungDurchGemeinschaft && v.inGemeinschaftEinbezogen) || v.oeffentlichesGebaeude

/-- § 21 Abs 2: Der Beitrag ermäßigt sich um 60 %, wenn eine der vier Ziffern zutrifft (Z 2: ausschließlich Wohnzwecke mit höchstens drei Wohnungen). -/
def ermaessigt (v : Vorhaben) : Bool :=
  v.wohnbaugefoerdert || (v.ausschliesslichWohnzwecke && decide (v.wohnungen ≤ 3)) || v.gemeinnuetzigOeffentlich || v.kmuBetriebImGebaeude

/-- Der Ausgang: Beitrag in Cent, Entfall (nicht: null Euro) oder Einheitssatz nicht gelesen. -/
inductive Ergebnis where
  /-- Der Beitrag in Cent. -/
  | beitrag (cent : Nat)
  /-- Der Beitrag entfällt (§ 21 Abs 1). -/
  | entfallen
  /-- Der Einheitssatz ist für den Zeitpunkt nicht gelesen: kein Betrag. -/
  | einheitssatzNichtGelesen
  deriving DecidableEq, Repr

/-- Der Verkehrsflächenbeitrag: Entfall (§ 21 Abs 1) vor Berechnung (§ 20 Abs 2), dann Ermäßigung um 60 % (§ 21 Abs 2: 40 vH bleiben, abgerundet). -/
def verkehrsflaechenbeitrag (v : Vorhaben) (n : Nutzung) (flaecheM2 : Nat) (es : Einheitssatz) : Ergebnis :=
  if entfaellt v then .entfallen
  else
    match beitragRoh n flaecheM2 es with
    | none => .einheitssatzNichtGelesen
    | some b => .beitrag (if ermaessigt v then b * 40 / 100 else b)

/-- § 19 Abs 2 Z 1 bis 3, für zwei Verkehrsflächen: nur eine, die mit dem niedrigsten Beitrag, bei gleich hohen Beträgen für Land und Gemeinde die der Gemeinde. -/
def waehle2 (a b : Traeger × Nat) : Traeger × Nat :=
  if a.2 < b.2 then a else if b.2 < a.2 then b else if a.1 = .gemeinde then a else b

/-- § 20 Abs 6: Wurde zunächst nur der Tragkörper hergestellt, darf der Beitrag nur bis zu 50 % vorgeschrieben werden; ist der Beitrag nicht berechenbar (kein Einheitssatz), `none`. -/
def teilvorschreibungImRahmen (gesamtbeitrag : Option Nat) (teil : Nat) : Option Bool := gesamtbeitrag.map (fun g => decide (2 * teil ≤ g))

/-- § 20 Abs 7: Ein früher geleisteter Beitrag, valorisiert mit der Veränderung des Verbraucherpreisindex (Indexzahl im Monat der Entrichtung und jetzt; abgerundet). -/
def valorisiert (frueher indexAlt indexNeu : Nat) : Nat := frueher * indexNeu / indexAlt

/-- § 20 Abs 7: Der Beitrag nach Anrechnung früherer Beiträge (nicht unter null). -/
def nachAnrechnung (beitrag angerechnet : Nat) : Nat := beitrag - angerechnet

/-! ## Beispiele und Sätze -/

/-- Ausgewiesen (Zahlenbeispiele zu Verordnung und Kundmachungen): Der Einheitssatz der Landesregierung: 81 Euro von 1. 5. 2022, 95 Euro von 1. 5. 2023, bis 30. 4. 2027; davor und ab 1. 5. 2027 nicht gelesen. -/
theorem einheitssatz_stufen :
    landesEinheitssatz 2022 4 = .nichtGelesen ∧ landesEinheitssatz 2022 5 = .cent 8100 ∧ landesEinheitssatz 2023 4 = .cent 8100 ∧
    landesEinheitssatz 2023 5 = .cent 9500 ∧ landesEinheitssatz 2026 12 = .cent 9500 ∧ landesEinheitssatz 2027 1 = .cent 9500 ∧
    landesEinheitssatz 2027 4 = .cent 9500 := by decide

/-- Befund: Am 1. Mai 2027 ist eine Anpassung des Einheitssatzes möglich (bis 7. 12. 2026 nicht kundgemacht): `nichtGelesen`, nicht 95 Euro. -/
theorem einheitssatz_2027_mai : landesEinheitssatz 2027 5 = .nichtGelesen ∧ landesEinheitssatz 2028 1 = .nichtGelesen := by decide

/-- Der Einheitssatz der Gemeinde (Verordnung des Gemeinderats) geht für Gemeindestraßen vor; für Landesstraßen gilt immer der des Landes; ohne Verordnung der Gemeinde gilt der des Landes. -/
theorem einheitssatz_gemeinde :
    einheitssatz .gemeinde (some 12000) 2026 12 = .cent 12000 ∧ einheitssatz .gemeinde none 2026 12 = .cent 9500 ∧
    einheitssatz .land (some 12000) 2026 12 = .cent 9500 := by decide

/-- Frontlänge: 900 m² ergeben 30 m (Wurzel), 800 m² 28,28 m; bei land- und forstwirtschaftlichen Grundstücken höchstens 40 m (10 000 m² ergeben 100 m, begrenzt auf 40 m); bei betrieblich genutzten Grundstücken je nach Fläche höchstens 40, 50, 60, 80 oder 120 m (der Deckel kürzt nur, wenn die Quadratseite größer ist: 2 500 m² haben 50 m, begrenzt auf 40 m). -/
theorem front_deckel :
    frontlaengeCm .allgemein 900 = 3000 ∧ frontlaengeCm .allgemein 800 = 2828 ∧
    frontlaengeCm .landForst 10000 = 4000 ∧ frontlaengeCm .landForst 900 = 3000 ∧
    frontlaengeCm .betrieblich 2500 = 4000 ∧ frontlaengeCm .betrieblich 2501 = 5000 ∧ frontlaengeCm .betrieblich 5000 = 5000 ∧
    frontlaengeCm .betrieblich 5001 = 6000 ∧ frontlaengeCm .betrieblich 10001 = 8000 ∧ frontlaengeCm .betrieblich 20000 = 8000 ∧
    frontlaengeCm .betrieblich 20001 = 12000 ∧ frontlaengeCm .betrieblich 40000 = 12000 := by decide

/-- Befund: Für Wohnbauland und andere allgemeine Grundstücke gibt es keinen Deckel: 10 000 m² haben die volle Frontlänge von 100 Metern. -/
theorem front_wohnen_ohne_deckel : frontlaengeCm .allgemein 10000 = 10000 ∧ hoechstFrontCm .allgemein 10000 = none := by decide

/-- Befund: Die anrechenbare Frontlänge ist nie größer als die Seite des flächengleichen Quadrats (der Deckel kann sie nur kürzen). -/
theorem front_hoechstens_seite (n : Nutzung) (f : Nat) : frontlaengeCm n f ≤ seitenlaengeCm f := by
  unfold frontlaengeCm
  cases hn : hoechstFrontCm n f with
  | none => exact Nat.le_refl _
  | some h => exact Nat.min_le_left _ _

/-- Hilfswert: ein Vorhaben ohne Entfall und Ermäßigung. -/
def vorhabenNormal : Vorhaben := ⟨false, false, false, 0, false, false, false, false, false, 0, false, false⟩

/-- Ein Einfamilienhaus (ausschließlich Wohnzwecke, eine Wohnung): Ermäßigung, kein Entfall. -/
def vorhabenEfh : Vorhaben := { vorhabenNormal with ausschliesslichWohnzwecke := true, wohnungen := 1 }

/-- Beispiel (erfundene Zahlen): Einfamilienhaus auf einem Grundstück von 800 m², Verkehrsfläche der Gemeinde, Einheitssatz 95 Euro (Dezember 2026): Seite des Quadrats 28,28 m, Breite 3 m, 84,84 m² mal 95 Euro: 8 059,80 Euro; mit der Ermäßigung um 60 % 3 223,92 Euro. -/
theorem beitrag_efh :
    beitragRoh .allgemein 800 (.cent 9500) = some 805980 ∧
    verkehrsflaechenbeitrag vorhabenNormal .allgemein 800 (.cent 9500) = .beitrag 805980 ∧
    verkehrsflaechenbeitrag vorhabenEfh .allgemein 800 (.cent 9500) = .beitrag 322392 := by decide

/-- Befund (Ermäßigung): Die Ermäßigung lässt 40 vH, also ein Vorhaben mit Ermäßigung zahlt nie mehr als den vollen Beitrag (für jede Fläche, jeden Einheitssatz). -/
theorem ermaessigung_vierzig (n : Nutzung) (f c : Nat) :
    ∃ b, verkehrsflaechenbeitrag vorhabenNormal n f (.cent c) = .beitrag b ∧
      ∃ e, verkehrsflaechenbeitrag vorhabenEfh n f (.cent c) = .beitrag e ∧ e ≤ b := by
  refine ⟨breiteCm * frontlaengeCm n f * c / 10000, ?_, breiteCm * frontlaengeCm n f * c / 10000 * 40 / 100, ?_, ?_⟩
  · simp [verkehrsflaechenbeitrag, entfaellt, vorhabenNormal, beitragRoh, ermaessigt]
  · simp [verkehrsflaechenbeitrag, entfaellt, vorhabenEfh, vorhabenNormal, beitragRoh, ermaessigt]
  · omega

/-- Befund: Der Entfall geht der Ermäßigung vor: Trifft eine Ziffer des Abs 1 zu, ist das Ergebnis `entfallen`, auch wenn eine Ermäßigungsziffer zugleich zutrifft und auch wenn der Einheitssatz nicht gelesen ist. -/
theorem entfall_vor_ermaessigung (n : Nutzung) (f : Nat) (es : Einheitssatz) :
    verkehrsflaechenbeitrag { vorhabenEfh with dachausbau := true } n f es = .entfallen := by
  simp [verkehrsflaechenbeitrag, entfaellt, vorhabenEfh, vorhabenNormal]

/-- Hilfswert: ein Vorhaben, bei dem alle vier Ermäßigungsziffern zutreffen. -/
def vorhabenAlleErmaessigungen : Vorhaben :=
  { vorhabenNormal with wohnbaugefoerdert := true, ausschliesslichWohnzwecke := true, wohnungen := 2, gemeinnuetzigOeffentlich := true, kmuBetriebImGebaeude := true }

/-- Befund: Die Ermäßigung wirkt nur einmal: Treffen alle vier Ermäßigungsziffern zu, bleiben dennoch 40 vH (nicht 40 vH hoch vier). -/
theorem ermaessigung_nur_einmal :
    verkehrsflaechenbeitrag vorhabenAlleErmaessigungen .allgemein 800 (.cent 9500) = .beitrag 322392 := by decide

/-- Alle Ausgänge (Nicht-Leerheit): Beitrag, Entfall (Dachausbau, Zubau bis 100 m², Gemeinschaft mit beiden Voraussetzungen, öffentliches Gebäude, Gebäude nach § 3 Abs 2 Z 5) und Einheitssatz nicht gelesen; Grenzfälle: 101 m² Zubau, nur eine Voraussetzung der Gemeinschaft, vier Wohnungen. -/
theorem ergebnis_alle_ausgaenge :
    verkehrsflaechenbeitrag { vorhabenNormal with dachausbau := true } .allgemein 800 (.cent 9500) = .entfallen ∧
    verkehrsflaechenbeitrag { vorhabenNormal with sonstigerZuUmbau := true, nutzflaechenZuwachsM2 := 100 } .allgemein 800 (.cent 9500) = .entfallen ∧
    verkehrsflaechenbeitrag { vorhabenNormal with sonstigerZuUmbau := true, nutzflaechenZuwachsM2 := 101 } .allgemein 800 (.cent 9500) = .beitrag 805980 ∧
    verkehrsflaechenbeitrag { vorhabenNormal with aufschliessungDurchGemeinschaft := true, inGemeinschaftEinbezogen := true } .allgemein 800 (.cent 9500) = .entfallen ∧
    verkehrsflaechenbeitrag { vorhabenNormal with aufschliessungDurchGemeinschaft := true } .allgemein 800 (.cent 9500) = .beitrag 805980 ∧
    verkehrsflaechenbeitrag { vorhabenNormal with oeffentlichesGebaeude := true } .allgemein 800 (.cent 9500) = .entfallen ∧
    verkehrsflaechenbeitrag { vorhabenNormal with gebaeudeNachBauO3Abs2Z5 := true } .allgemein 800 (.cent 9500) = .entfallen ∧
    verkehrsflaechenbeitrag { vorhabenNormal with ausschliesslichWohnzwecke := true, wohnungen := 3 } .allgemein 800 (.cent 9500) = .beitrag 322392 ∧
    verkehrsflaechenbeitrag { vorhabenNormal with ausschliesslichWohnzwecke := true, wohnungen := 4 } .allgemein 800 (.cent 9500) = .beitrag 805980 ∧
    verkehrsflaechenbeitrag vorhabenNormal .allgemein 800 (landesEinheitssatz 2027 5) = .einheitssatzNichtGelesen := by decide

/-- Befund: Der Beitrag wächst mit dem Einheitssatz (schwach monoton): Ein höherer Einheitssatz ergibt nie einen geringeren Beitrag vor Entfall und Ermäßigung. -/
theorem beitragRoh_monoton (n : Nutzung) (f : Nat) {c c' : Nat} (h : c ≤ c') :
    beitragRoh n f (.cent c) ≠ none ∧ ∀ x y, beitragRoh n f (.cent c) = some x → beitragRoh n f (.cent c') = some y → x ≤ y := by
  refine ⟨by simp [beitragRoh], ?_⟩
  intro x y hx hy
  simp only [beitragRoh, Option.some.injEq] at hx hy
  rw [← hx, ← hy]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Mehrere Verkehrsflächen (§ 19 Abs 2): 4 000 Euro (Land) und 3 000 Euro (Gemeinde): die Gemeinde; 3 000 Euro und 4 000 Euro: wieder die Gemeinde (der niedrigere); gleich hohe Beträge: die Gemeinde, egal in welcher Reihenfolge. -/
theorem waehle2_gleich :
    waehle2 (.land, 400000) (.gemeinde, 300000) = (.gemeinde, 300000) ∧ waehle2 (.gemeinde, 300000) (.land, 400000) = (.gemeinde, 300000) ∧
    waehle2 (.land, 300000) (.gemeinde, 300000) = (.gemeinde, 300000) ∧ waehle2 (.gemeinde, 300000) (.land, 300000) = (.gemeinde, 300000) ∧
    waehle2 (.land, 300000) (.land, 300000) = (.land, 300000) := by decide

/-- Befund: Bei zwei Verkehrsflächen ist der vorgeschriebene Beitrag nie höher als der einer der beiden (der niedrigste Beitrag wird vorgeschrieben). -/
theorem waehle2_niedrigster (a b : Traeger × Nat) : (waehle2 a b).2 ≤ a.2 ∧ (waehle2 a b).2 ≤ b.2 := by
  unfold waehle2
  split <;> (try split) <;> (try split) <;> omega

/-- Abs 6 und 7: Teilvorschreibung höchstens 50 %: bei 805 980 Cent Gesamtbeitrag höchstens 402 990; ohne Einheitssatz keine Aussage. Valorisierung: 1 000 Euro bei Index von 100 auf 120 sind 1 200 Euro, davon angerechnet bleiben 6 859,80 Euro zu zahlen. -/
theorem teil_und_anrechnung :
    teilvorschreibungImRahmen (some 805980) 402990 = some true ∧ teilvorschreibungImRahmen (some 805980) 402991 = some false ∧
    teilvorschreibungImRahmen none 1 = none ∧ valorisiert 100000 100 120 = 120000 ∧ nachAnrechnung 805980 120000 = 685980 ∧
    nachAnrechnung 100000 120000 = 0 := by decide

end AustrianLawLean.GemeindeAbg.Verkehrsflaechenbeitrag
