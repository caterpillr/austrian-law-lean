import AustrianLawLean.GemeindeAbg.Aufschliessung

/-!
# Salzburger Anliegerleistungen (Anliegerleistungsgesetz, §§ 1 bis 15)

Fassung: RIS, Landesrecht Salzburg in der geltenden Fassung am 7. Dezember 2026 (Abruf am 8. 12. 2026), CC BY 4.0. Salzburger Anliegerleistungsgesetz (Gesetzesnummer 10000256, LGBl. Nr. 77/1976, zuletzt geändert durch LGBl. Nr. 82/2017): alle 22 Bestimmungen gelesen, §§ 1 (`LSB40002236`), 3 (`LSB40002238`), 4 (`LSB12003076`), 6 (`LSB40002239`), 10 (`LSB40020021`), 11 (`LSB12003083`), 11a (`LSB40002241`), 12 (`LSB12003085`), 14 (`LSB40011217`) und 15 (`LSB12003088`) sind für das Modell maßgebend. Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) hat dieselben Dokumente und denselben Text: **keine Änderung zum 1. 1. 2027**.
Das Modul **ergänzt** `GemeindeAbg.Aufschliessung` (dort steht nur die Rechenregel `sbgAnliegerbeitrag` für Beleuchtung und Gehsteig): hier folgen die **Hauptkanäle** (Längenausdehnung des Bauplatzes mit Staffel, Zuschlag und 60-Prozent-Regel), der Anwendungsbereich (**Hauptkanäle nur in der Stadt Salzburg**), der Vorrang des Bauplatzes als Voraussetzung und die landwirtschaftliche Ausnahme.

Zitate (Wortlaut RIS):
* **§ 1 Abs 1, 2 und 4 (`LSB40002236`):** „Bei der Errichtung von Straßenbeleuchtungen, Gehsteigen und Hauptkanälen durch die Gemeinde haben Anrainer Beiträge nach Maßgabe der Bestimmungen dieses Gesetzes zu leisten.“ „Die Beiträge sind Gemeindeabgaben. Sie sind von der Gemeinde im eigenen Wirkungsbereich zu erheben. Mehrere Eigentümer eines Grundstückes sind für Beiträge nach diesem Gesetz Gesamtschuldner (Mitschuldner zur ungeteilten Hand, § 891 ABGB).“ „Für die Beitragsregelungen der §§ 3, 6, 11 und 12 sind zum Bauplatz erklärten Grundstücken solche gleichzuhalten, auf denen Bauten bestehen, für deren Errichtung nach dem Bebauungsgrundlagengesetz, eine Bauplatzerklärung erforderlich wäre.“ Abs 6: „Für die Zahlungsschulden haftet auf dem Grundstück ein gesetzliches Pfandrecht.“
* **§ 3 Abs 1 und 2 (`LSB40002238`), Straßenbeleuchtung:** „Die Eigentümer der an der Verkehrsfläche an beiden Seiten liegenden, zum Bauplatz erklärten Grundstücke haben bei der Errichtung der Straßenbeleuchtung einen Beitrag von je einem Viertel der Kosten zu leisten. Werden an der Verkehrsfläche liegende Grundstücke zu einem späteren Zeitpunkt zum Bauplatz erklärt, so gebührt der Gemeinde von ihren Eigentümern ein Beitrag in der Höhe von je einem Viertel der für die Herstellung der öffentlichen Straßenbeleuchtung zu diesem Zeitpunkt festgestellten Kosten.“ „Die Kosten sind in der Weise zu ermitteln, daß die Gemeindevertretung (der Gemeinderat) den Preis einer durchschnittlichen Straßenbeleuchtungsanlage im Gemeindegebiet per Längenmeter feststellt. Auf dieser Grundlage ist der Beitrag im Sinn des Abs. 1 für jedes an der Verkehrsfläche liegende Grundstück nach der Seitenlänge eines mit dem Grundstück flächengleichen Quadrates zu berechnen.“
* **§ 6 Abs 1 und 2 (`LSB40002239`), Gehsteige:** „Die Eigentümer der an den Gehsteigen liegenden, zum Bauplatz erklärten Grundstücke haben bei der Errichtung der Gehsteige einen Beitrag in der Höhe der Hälfte der Herstellungskosten (Abs.2), bei Gehsteigen gemäß § 4 Abs. 3 aber die Eigentümer der beiderseits an der Verkehrsfläche liegenden, zum Bauplatz erklärten Grundstücke einen Beitrag in der Höhe je eines Viertels der Herstellungskosten zu leisten.“ „Die Herstellungskosten sind in der Weise zu ermitteln, daß die Gemeindevertretung (der Gemeinderat) den Preis für die Herstellung eines durchschnittlichen Gehsteiges im Gemeindegebiet je Laufmeter feststellt. Auf dieser Grundlage ist der Beitrag im Sinn des Abs. 1 für jedes an der Verkehrsfläche liegende Grundstück nach der Seitenlänge eines mit dem Grundstück flächengleichen Quadrates zu berechnen.“
* **§ 11 Abs 1 (`LSB12003083`), Hauptkanal:** „Die Eigentümer der am Hauptkanal der Gemeinde liegenden, zum Bauplatz erklärten Grundstücke haben bei der Errichtung des Hauptkanales einen Beitrag von je einem Viertel der Kosten zu leisten, gleichgültig, ob die Grundstücke an die Hauptkanäle angeschlossen sind oder nicht.“
  Abs 3: „Die Kosten sind in der Weise zu ermitteln, daß der Gemeinderat den Durchschnittspreis aller Hauptkanäle im Gemeindegebiet per Längenmeter feststellt. Auf dieser Grundlage ist der Beitrag im Sinne des Abs. 1 für den Bauplatz nach dessen Längenausdehnung zu berechnen. Als Längenausdehnung gilt bei einem Bauplatz mit einer Fläche von 1200 m2 die Seite eines Quadrates mit diesem Flächeninhalt. Als Längenausdehnung kleinerer oder größerer Bauplätze gilt jener Teil bzw. jenes Vielfache dieser Strecke, der bzw. das dem Verhältnis der Fläche des jeweiligen Bauplatzes zur Fläche von 1200 m2 entspricht; für den Teil eines Bauplatzes, der eine Fläche von 2000 m2 übersteigt, gilt jedoch als Längenausdehnung, ausgehend von der Seite eines Quadrates mit einem Flächeninhalt von 3600 m2, jener Teil bzw. jenes Vielfache dieser Strecke, der bzw. das dem Verhältnis der Fläche des jeweiligen 2000 m2 übersteigenden Bauplatzteiles zur Fläche von 3600 m2 entspricht. Bei Bauplätzen, für die die höchstzulässige Höhe des obersten Gesimses oder der obersten Dachtraufe mehr als 7,5 m oder 11 m beträgt, kommt hiezu ein Zuschlag in der Höhe von 20 bzw. 30 v.H. Legt ein Bebauungsplan oder in Fällen des § 12 Abs. 2 und 3 des Bebauungsgrundlagengesetzes eine Bauplatzerklärung statt oder neben dieser zulässigen Höhe nur bzw. auch die Zahl der zulässigen Geschosse fest, gilt der Zuschlag von 20 v.H. bei drei Vollgeschossen und der von 30 v.H. bei vier und mehr Vollgeschossen. Lassen sich derartige Bebauungsgrundlagen bei bestehenden Bauten (§ 1 Abs. 4) nicht feststellen, so richtet sich ein allfälliger Zuschlag nach der tatsächlichen Zahl der Vollgeschosse. Ist ein Hauptkanal nicht zur Aufnahme von Niederschlagswässern bestimmt, sind der Beitragsermittlung 60 v.H. dieser Längenausdehnung zugrunde zu legen. Die Berechnung hat in Metern auf zwei Dezimalstellen abgerundet zu erfolgen.“
  Abs 4: „Für die Errichtung von Hauskanalanschlüssen gemäß § 10 Abs. 3 haben die Eigentümer der betreffenden Grundstücke einen Beitrag in der Höhe des vom Gemeinderat festzusetzenden Durchschnittspreises eines solchen Anschlusses zu leisten.“
* **§ 11a Abs 1 (`LSB40002241`):** „Für Bauplätze mit bestehenden, der landwirtschaftlichen Viehhaltung dienenden Bauten oder Teile von Bauten, aus denen die von der Viehhaltung stammenden Abwässer in Senkgruben gesammelt werden, hat bei der Beitragsermittlung gemäß § 11 Abs. 3 eine 1200 m2 übersteigende Fläche vorläufig außer Anschlag zu bleiben, wenn auf dem Bauplatz keine anderen als einem land- und forstwirtschaftlichen Betrieb dienende Bauten bestehen oder dies nur in geringfügigem Ausmaß der Fall ist. Wird nachfolgend die landwirtschaftliche Viehhaltung aufgegeben oder eine andere als einem land- und forstwirtschaftlichen Betrieb dienende Verwendung von Bauten oder Teilen von Bauten in mehr als geringfügigem Ausmaß aufgenommen, so ist der Beitrag für die ganze Bauplatzfläche neu zu ermitteln, wobei der bisher geleistete Beitrag entsprechend der ihm zugrundeliegenden Längenausdehnung anzurechnen ist.“
* **§ 12 Abs 1 (`LSB12003085`), Anschlußbeitrag:** „Die Eigentümer von zum Bauplatz erklärten Grundstücken, für welche nach den vorstehenden Bestimmungen keine Beitragspflicht besteht, haben anläßlich des Anschlusses ihrer Grundstücke an einen Hauptkanal, die Eigentümer nachträglich zum Bauplatz erklärter solcher Grundstücke aber mit dem Zeitpunkt der Bauplatzerklärung einen Beitrag zu entrichten. Der Beitrag ist in sinngemäßer Anwendung der §§ 11 und 11a auf der Grundlage der zu diesem Zeitpunkt festgestellten Kosten zu ermitteln.“
* **§ 14 Abs 2 (`LSB40011217`):** „Die Behörden haben die Bundesabgabenordnung (BAO) in der jeweils geltenden Fassung anzuwenden. Die Beiträge sind den Verpflichteten vom Bürgermeister mit Bescheid vorzuschreiben.“
* **§ 15 Abs 1 (`LSB12003088`):** „Die vorstehenden Bestimmungen über die Anliegerleistungen bei Hauptkanälen einschließlich jener über die Feststellung des Erfordernisses der Errichtung von Hauptkanälen durch Verordnung gelten nur für die Landeshauptstadt Salzburg.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (8. 12. 2026): beim VwGH die Volltextsuche nach dem Anliegerleistungsgesetz (13 Treffer, alle Rechtssätze), beim VfGH 2, bei den Landesverwaltungsgerichten 8.
* **Gehsteig auf einer Seite (§ 4 Abs 3, § 6 Abs 1):** VwGH 1. 7. 2005, 2005/17/0051 (ECLI:AT:VWGH:2005:2005170051.X01): „Grundsätzlich sind auch die Eigentümer jener Grundstücke zur Leistung eines Beitrages verpflichtet, die auf der Seite gelegen sind, die der Seite, auf der der Gehsteig errichtet ist, gegenüberliegt.“ „Weitere Voraussetzung der Abgabepflicht ist die Bauplatzeigenschaft des jeweiligen Grundstücks.“
* **Bemessungsgrundlage ist der gesamte Bauplatz (§ 3 Abs 2, § 6 Abs 2):** VwGH 20. 1. 2016, 2013/17/0190 (ECLI:AT:VWGH:2016:2013170190.X01): „Der Abgabenfestsetzung ist daher die Gesamtfläche des Bauplatzes, auch wenn dieser mehrere Grundstücke umfasst, von denen nicht alle unmittelbar am Gehsteig bzw an der Verkehrsfläche liegen, zu Grunde zu legen.“
* **Grünland (§ 11):** VwGH 28. 4. 2003, 2002/17/0218 (ECLI:AT:VWGH:2003:2002170218.X01): „Auch die im Grünland liegenden, zum Bauplatz erklärten Grundstücksflächen erfüllen den Abgabentatbestand und sind als Bemessungsgrundlage nach § 11 Anliegerleistungsgesetz heranzuziehen.“
* **Entstehen des Anspruchs beim Hauskanalanschluss (§ 11 Abs 4):** VwGH 11. 8. 2004, 2004/17/0094 (ECLI:AT:VWGH:2004:2004170094.X02): Die Behörde hat zu Recht „auf den Zeitpunkt der Herstellung des Anschlusses abgestellt“.
* **Keine Rechtsprechung mit Zahlen im veröffentlichten Sachverhalt** (die Rechtssätze nennen Beträge nicht; Entscheidungstexte sind in der OGD-Schnittstelle nicht abrufbar): **kein Praxisfall.**

## Befunde

* **Hauptkanalbeiträge gibt es nur in der Stadt Salzburg (§ 15 Abs 1); Beleuchtung und Gehsteig in allen Gemeinden des Landes** (`kanal_nur_stadt_salzburg`). Das Modell sagt für die anderen Gemeinden `KanalErgebnis.nichtStadtSalzburg`, nicht null Euro.
* **Die Längenausdehnung des Bauplatzes wächst bis 2 000 m² verhältnisgleich mit der Fläche (nicht mit deren Wurzel) und darüber langsamer** (`laenge_beispiele`): 1 200 m² haben 34,64 Meter, 600 m² 17,32 Meter (die Hälfte), 2 000 m² 57,73 Meter und 3 600 m² 84,40 Meter. Für jeden Quadratmeter über 2 000 m² kommt 5/3 Zentimeter hinzu (Formel in `laengeCm`, die Länge fällt dabei nie: `laenge_ueber_2000_monoton`), also weniger als bei der Verhältnisrechnung bis 2 000 m² (57,73 Meter für 2 000 m², das sind 2,89 Zentimeter je m²).
* **Zuschlag 20 oder 30 vH auf die Längenausdehnung bei Höhe über 7,5 m oder 11 m oder drei oder vier Vollgeschossen** (`zuschlag_stufen`); wer 11 m genau hat, zahlt 20, nicht 30 vH (die Schwelle ist „mehr als“); ein reiner Schmutzwasserkanal rechnet nur 60 vH der Länge (`kanal_ohne_niederschlag`).
* **Das Gesetz verlangt Bauplatzeigenschaft (oder einen Bestandsbau, der eine Bauplatzerklärung bräuchte, § 1 Abs 4)** (`kein_bauplatz`): Ohne sie ist das Ergebnis `keinBauplatz`, nicht null.
* **Land- und Forstwirtschaft mit Viehhaltung und Senkgrube: Die Fläche über 1 200 m² bleibt vorläufig außer Anschlag** (`vorlaeufig_landwirtschaft`); bei Wegfall wird der Beitrag auf die ganze Fläche neu ermittelt und der bisher geleistete Beitrag angerechnet (`nachtrag_beispiel`; **Lesart**: Anrechnung des bisher gezahlten Betrags, nicht des heutigen Preises für die bisherige Länge; der Wortlaut „entsprechend der ihm zugrundeliegenden Längenausdehnung“ sagt das nicht, bei gleichen Kosten kommt dasselbe heraus).
* **Beleuchtung: ein Viertel der Kosten, Gehsteig: die Hälfte; ist der Gehsteig nur einseitig, zahlen die Eigentümer beider Straßenseiten je ein Viertel** (`gehsteig_anteile`); der einzelne Eigentümer zahlt bei einseitigem Gehsteig höchstens die Hälfte des Beitrags, den er bei beidseitigem zahlen würde (`einseitig_hoechstens_haelfte`).

**Annahmen:** (1) Beträge in Cent, Kosten je Laufmeter in Cent, Flächen in ganzen m², Längen in Zentimetern. Die Gemeindevertretung stellt die Durchschnittspreise fest (Eingabe; die Beschlüsse der Gemeinden stehen nicht im RIS-Landesrecht, die Suche nach Durchschnittspreis und Längenmeter fand sie nicht). (2) **Rundung (Lesart):** Der Wortlaut sagt „in Metern auf zwei Dezimalstellen abgerundet“ (also auf ganze Zentimeter); das Modell rundet die Länge nach der Fläche (ohne Zuschlag) auf Zentimeter ab, wendet dann den Zuschlag und die 60-Prozent-Regel je mit erneuter Abrundung an; bei Zuschlag oder 60-Prozent-Regel kann das um bis zu 1 Zentimeter von einer einmaligen Abrundung am Schluss abweichen. Der Beitrag wird auf ganze Cent abgerundet. (3) Die Längenausdehnung bis 2 000 m² wird aus der Seite des Quadrats von 1 200 m² verhältnisgleich ermittelt (exakt: Länge in cm gleich der ganzzahligen Wurzel aus 25 mal Fläche zum Quadrat durch 3); für die Fläche über 2 000 m² ist die Länge der ersten 2 000 m² (57,735 Meter) um das Verhältnis des Rests zu 3 600 m² mal 60 Meter erhöht (Lesart: Die ersten 2 000 m² zählen nach dem Verhältnis zu 1 200 m², weil der Wortlaut nur den übersteigenden Teil anders behandelt).
(4) Sind Höhe und Geschosse beide festgelegt, gilt als **Lesart** der höhere der beiden Zuschläge (der Wortlaut „statt oder neben“ sagt es nicht). (5) Alle Voraussetzungen (Bauplatz, Landwirtschaft nach § 11a, Schmutzwasserkanal) sind **Eingaben ohne Voreinstellung**.

## Nicht modelliert

* Die Verordnungen der Gemeindevertretung über Erfordernis und Zeitpunkt (§§ 2, 4, 10 Abs 2), die Feststellung der Durchschnittspreise (Beschlüsse der Gemeinde), das Hauskanalanschluss-Beitragsmodell (§ 11 Abs 4: der Beitrag ist der festgesetzte Durchschnittspreis des Anschlusses, kein Rechenschritt), die Schuldner und Haftung (§ 1 Abs 2 Gesamtschuldner, Abs 5 Gesamtrechtsnachfolge, Abs 6 Pfandrecht), das Verfahren (§ 14: Bescheid des Bürgermeisters, BAO), Verjährung, die Übergangsbestimmungen (§§ 16 bis 19), schmale Grundstücke, Weg- und Bachparzellen (§ 1 Abs 4 zweiter Satz), die Duldungspflichten (§§ 2 Abs 3, 10 Abs 3, 13), die Beschädigung von Gehsteigen und die Überbrückung von Wasserrinnen (§§ 8, 9, Kostenersatz, keine Abgabe nach Beitragsregeln), die Anwendung auf Bestandsgehsteige (§ 7).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.Anliegerleistungen

open Aufschliessung (isqrt sbgAnliegerbeitrag)

/-- Die Gemeinde: Die Hauptkanalbestimmungen gelten nur für die Landeshauptstadt Salzburg (§ 15 Abs 1). -/
inductive Gemeinde where
  /-- Die Landeshauptstadt Salzburg. -/
  | stadtSalzburg
  /-- Jede andere Gemeinde des Landes. -/
  | andere
  deriving DecidableEq, Repr

/-! ## Straßenbeleuchtung und Gehsteig (§§ 3 und 6) -/

/-- Der Gehsteig: auf beiden Seiten oder nur einseitig errichtet (§ 4 Abs 3, § 6 Abs 1). -/
inductive Gehsteig where
  /-- Gehsteig an jeder Seite: Jeder Eigentümer zahlt die Hälfte der Kosten. -/
  | beiderseits
  /-- Nur einseitig (§ 4 Abs 3): Die Eigentümer beider Straßenseiten zahlen je ein Viertel. -/
  | einseitig
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Der Anteil des Eigentümers an den Herstellungskosten in Prozent: Gehsteig an beiden Seiten 50, einseitiger Gehsteig 25. -/
def gehsteigAnteil : Gehsteig → Nat
  | .beiderseits => 50
  | .einseitig => 25

/-- Der Ausgang bei Beleuchtung und Gehsteig: Beitrag in Cent, oder kein Beitrag wegen fehlender Bauplatzeigenschaft (nicht: null Euro). -/
inductive Ergebnis where
  /-- Der Beitrag in Cent. -/
  | beitrag (cent : Nat)
  /-- Das Grundstück ist kein (und kein gleichgehaltenes) Bauplatz (§ 1 Abs 4, § 3 Abs 1, § 6 Abs 1): kein Beitrag. -/
  | keinBauplatz
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: Der Beitrag für die Straßenbeleuchtung: ein Viertel der Kosten (Cent je Laufmeter, festgestellt von der Gemeindevertretung), nach der Seitenlänge des flächengleichen Quadrates; nur für Bauplätze. Der Rechenschritt ist `Aufschliessung.sbgAnliegerbeitrag`. -/
def beleuchtung (bauplatz : Bool) (kostenJeM flaecheM2 : Nat) : Ergebnis :=
  if bauplatz then .beitrag (sbgAnliegerbeitrag 25 kostenJeM flaecheM2) else .keinBauplatz

/-- § 6 Abs 1 und 2: Der Beitrag für den Gehsteig: die Hälfte oder bei einseitigem Gehsteig ein Viertel der Kosten (Cent je Laufmeter), nach der Seitenlänge des flächengleichen Quadrates; nur für Bauplätze. -/
def gehsteig (g : Gehsteig) (bauplatz : Bool) (kostenJeM flaecheM2 : Nat) : Ergebnis :=
  if bauplatz then .beitrag (sbgAnliegerbeitrag (gehsteigAnteil g) kostenJeM flaecheM2) else .keinBauplatz

/-! ## Hauptkanal (§§ 11, 11a, 12, 15) -/

/-- § 11 Abs 3: Die Längenausdehnung des Bauplatzes in Zentimetern (Fläche in m²): Bis 2 000 m² verhältnisgleich zur Seite des Quadrats von 1 200 m² (exakt: Wurzel aus 25 mal Fläche zum Quadrat durch 3, abgerundet); darüber die Länge der ersten 2 000 m² (5 773,50 cm) und für den Rest 6 000 cm mal Rest durch 3 600 (5/3 cm je m²), insgesamt auf Zentimeter abgerundet (`(17320 + 5 * (Fläche - 2000)) / 3`, wobei 17 320 die abgerundete Wurzel aus 300 000 000 ist). -/
def laengeCm (flaecheM2 : Nat) : Nat :=
  if flaecheM2 ≤ 2000 then isqrt (25 * flaecheM2 * flaecheM2 / 3)
  else (17320 + 5 * (flaecheM2 - 2000)) / 3

/-- § 11 Abs 3: Die Festlegungen des Bebauungsplans (oder bei Bestandsbauten die tatsächliche Zahl der Vollgeschosse) für den Zuschlag. -/
inductive Bebauung where
  /-- Keine Festlegung der höchstzulässigen Höhe und der Geschosse: kein Zuschlag. -/
  | keine
  /-- Höchstzulässige Höhe des obersten Gesimses oder der obersten Dachtraufe in Zentimetern: über 7,5 m 20 vH, über 11 m 30 vH. -/
  | hoehe (gesimsCm : Nat)
  /-- Nur die Zahl der zulässigen (oder bei Bestandsbauten tatsächlichen) Vollgeschosse: drei 20 vH, vier und mehr 30 vH. -/
  | geschosse (vollgeschosse : Nat)
  /-- Höhe und Geschosse festgelegt (Lesart: der höhere Zuschlag, Annahme 4). -/
  | beides (gesimsCm vollgeschosse : Nat)
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Der Zuschlag aus der Höhe in Prozent: über 750 cm 20, über 1 100 cm 30. -/
def zuschlagHoehe (gesimsCm : Nat) : Nat := if 1100 < gesimsCm then 30 else if 750 < gesimsCm then 20 else 0

/-- § 11 Abs 3: Der Zuschlag aus den Vollgeschossen in Prozent: ab vier 30, drei 20. -/
def zuschlagGeschosse (n : Nat) : Nat := if 4 ≤ n then 30 else if n = 3 then 20 else 0

/-- § 11 Abs 3: Der Zuschlag auf die Längenausdehnung in Prozent. -/
def zuschlag : Bebauung → Nat
  | .keine => 0
  | .hoehe h => zuschlagHoehe h
  | .geschosse n => zuschlagGeschosse n
  | .beides h n => max (zuschlagHoehe h) (zuschlagGeschosse n)

/-- § 11a Abs 1: Die Fläche für die Beitragsermittlung: bei bestehender landwirtschaftlicher Viehhaltung mit Senkgrube (alle Voraussetzungen des § 11a Abs 1 erster Satz erfüllt, Eingabe) bleibt die Fläche über 1 200 m² vorläufig außer Anschlag. -/
def beitragsflaeche (vorlaeufigAusgenommen : Bool) (flaecheM2 : Nat) : Nat :=
  if vorlaeufigAusgenommen then min flaecheM2 1200 else flaecheM2

/-- § 11 Abs 3: Die beitragsrelevante Länge in Zentimetern: Längenausdehnung, Zuschlag, bei reinem Schmutzwasserkanal 60 vH (Annahme 2: je abgerundet). -/
def kanalLaengeCm (vorlaeufigAusgenommen : Bool) (flaecheM2 : Nat) (b : Bebauung) (ohneNiederschlag : Bool) : Nat :=
  let l := laengeCm (beitragsflaeche vorlaeufigAusgenommen flaecheM2)
  let l1 := l * (100 + zuschlag b) / 100
  if ohneNiederschlag then l1 * 60 / 100 else l1

/-- Der Ausgang beim Hauptkanal: Beitrag in Cent, kein Beitrag mangels Bauplatz, oder die Bestimmungen gelten in dieser Gemeinde nicht. -/
inductive KanalErgebnis where
  /-- Der Beitrag in Cent. -/
  | beitrag (cent : Nat)
  /-- Kein Bauplatz (§ 1 Abs 4): kein Beitrag nach § 11. -/
  | keinBauplatz
  /-- Die Hauptkanalbestimmungen gelten nur für die Stadt Salzburg (§ 15 Abs 1). -/
  | nichtStadtSalzburg
  deriving DecidableEq, Repr

/-- § 11 Abs 1 und 3, § 12 Abs 1 (sinngemäß), § 15 Abs 1: Der Beitrag für den Hauptkanal: ein Viertel der Kosten (Durchschnittspreis je Längenmeter in Cent, Eingabe) mal Länge in Metern (Zentimeter durch 100), abgerundet auf ganze Cent; nur in der Stadt Salzburg und nur für Bauplätze. -/
def hauptkanal (gem : Gemeinde) (bauplatz : Bool) (vorlaeufigAusgenommen : Bool) (flaecheM2 kostenJeM : Nat) (b : Bebauung)
    (ohneNiederschlag : Bool) : KanalErgebnis :=
  match gem with
  | .andere => .nichtStadtSalzburg
  | .stadtSalzburg =>
    if bauplatz then .beitrag (kostenJeM * kanalLaengeCm vorlaeufigAusgenommen flaecheM2 b ohneNiederschlag / 400)
    else .keinBauplatz

/-- § 11a Abs 1 zweiter Satz: Der Nachtragsbeitrag nach Neuermittlung für die ganze Bauplatzfläche: neuer Beitrag abzüglich des bisher geleisteten (Lesart: nominell, nicht unter null). -/
def nachtrag (neuErmittelt bisherGeleistet : Nat) : Nat := neuErmittelt - bisherGeleistet

/-! ## Beispiele und Sätze -/

/-- Beispiel (Rechenschritt des Wortlauts, § 11 Abs 3): Die Längenausdehnung in cm: 1 200 m² haben 34,64 m, 600 m² 17,32 m, 2 000 m² 57,73 m, 2 001 m² 57,75 m, 3 600 m² 84,40 m. -/
theorem laenge_beispiele :
    laengeCm 1200 = 3464 ∧ laengeCm 600 = 1732 ∧ laengeCm 2000 = 5773 ∧ laengeCm 2001 = 5775 ∧ laengeCm 3600 = 8440 := by decide

/-- Befund: Über 2 000 m² nimmt die Längenausdehnung mit wachsender Fläche nie ab (schwach monoton; die Formel `laengeCm` fügt je Quadratmeter 5/3 Zentimeter hinzu). -/
theorem laenge_ueber_2000_monoton {f f' : Nat} (h2 : 2000 < f) (h : f ≤ f') : laengeCm f ≤ laengeCm f' := by
  unfold laengeCm
  split <;> split <;> omega

/-- Ausgewiesen (Zahlenbeispiel zu § 11 Abs 3): Zuschlag nach der Höhe: bis 7,5 m kein Zuschlag, über 7,5 m bis 11 m 20 vH, über 11 m 30 vH; nach den Vollgeschossen: 2 keiner, 3 20 vH, 4 und mehr 30 vH; beides festgelegt: der höhere. -/
theorem zuschlag_stufen :
    zuschlag (.hoehe 750) = 0 ∧ zuschlag (.hoehe 751) = 20 ∧ zuschlag (.hoehe 1100) = 20 ∧ zuschlag (.hoehe 1101) = 30 ∧
    zuschlag (.geschosse 2) = 0 ∧ zuschlag (.geschosse 3) = 20 ∧ zuschlag (.geschosse 4) = 30 ∧ zuschlag (.geschosse 7) = 30 ∧
    zuschlag (.beides 800 4) = 30 ∧ zuschlag (.beides 1200 3) = 30 ∧ zuschlag .keine = 0 := by decide

/-- Beispiel (erfundene Zahlen): Bauplatz von 1 200 m² in der Stadt Salzburg, Durchschnittspreis 1 000 Euro je Laufmeter (100 000 Cent): ein Viertel von 1 000 Euro mal 34,64 m: 8 660 Euro (Länge 34,64 m ohne Zuschlag). -/
theorem hauptkanal_stadt_salzburg :
    hauptkanal .stadtSalzburg true false 1200 100000 .keine false = .beitrag 866000 := by decide

/-- Befund: Die Hauptkanalbestimmungen gelten nur für die Stadt Salzburg: In jeder anderen Gemeinde ist das Ergebnis `nichtStadtSalzburg` (für jede Fläche, jeden Preis, jede Bebauung, jede Voraussetzung), auch wenn der Bauplatz sonst alle Voraussetzungen erfüllt. -/
theorem kanal_nur_stadt_salzburg (b v : Bool) (f k : Nat) (be : Bebauung) (o : Bool) :
    hauptkanal .andere b v f k be o = .nichtStadtSalzburg := rfl

/-- Befund: Ohne Bauplatzeigenschaft in der Stadt Salzburg: `keinBauplatz`, bei Beleuchtung und Gehsteig ebenso (nicht: null Euro). -/
theorem kein_bauplatz (v : Bool) (f k : Nat) (be : Bebauung) (o : Bool) (g : Gehsteig) :
    hauptkanal .stadtSalzburg false v f k be o = .keinBauplatz ∧ beleuchtung false k f = .keinBauplatz ∧ gehsteig g false k f = .keinBauplatz := by
  simp [hauptkanal, beleuchtung, gehsteig]

/-- Beispiel: Zuschlag 20 vH (Gesims 9 m) macht aus 34,64 m 41,56 m (3464 mal 120 durch 100, abgerundet); ein reiner Schmutzwasserkanal rechnet nur 60 vH der Länge (34,64 m ergeben 20,78 m). -/
theorem kanal_ohne_niederschlag :
    kanalLaengeCm false 1200 (.hoehe 900) false = 4156 ∧ kanalLaengeCm false 1200 .keine true = 2078 ∧
    kanalLaengeCm false 1200 (.hoehe 900) true = 2493 := by decide

/-- Beispiel (erfundene Zahlen, § 11a): Landwirtschaft mit Viehhaltung und Senkgrube, Bauplatz von 3 000 m²: vorläufig zählen nur 1 200 m² (34,64 m statt 74,40 m für die ganzen 3 000 m²: (17 320 + 5 000) durch 3 gleich 7 440 cm). -/
theorem vorlaeufig_landwirtschaft :
    kanalLaengeCm true 3000 .keine false = 3464 ∧ kanalLaengeCm false 3000 .keine false = 7440 ∧
    beitragsflaeche true 800 = 800 ∧ beitragsflaeche true 3000 = 1200 ∧ beitragsflaeche false 3000 = 3000 := by decide

/-- Beispiel (erfundene Zahlen, § 11a Abs 1 zweiter Satz): Wird die Viehhaltung aufgegeben, ist für die ganzen 3 000 m² neu zu ermitteln (bei gleichem Preis von 1 000 Euro je Laufmeter 18 600 Euro statt 8 660 Euro); angerechnet wird der bisher geleistete Beitrag: Nachtrag 9 940 Euro. -/
theorem nachtrag_beispiel :
    hauptkanal .stadtSalzburg true true 3000 100000 .keine false = .beitrag 866000 ∧
    hauptkanal .stadtSalzburg true false 3000 100000 .keine false = .beitrag 1860000 ∧
    nachtrag 1860000 866000 = 994000 ∧ nachtrag 866000 1860000 = 0 := by decide

/-- Befund: Der Beitrag für den Hauptkanal wächst mit dem Preis je Laufmeter (schwach monoton) bei gleichem Bauplatz. -/
theorem hauptkanal_preis_monoton (v : Bool) (f : Nat) (be : Bebauung) (o : Bool) {k k' : Nat} (h : k ≤ k') :
    ∀ x y, hauptkanal .stadtSalzburg true v f k be o = .beitrag x → hauptkanal .stadtSalzburg true v f k' be o = .beitrag y → x ≤ y := by
  intro x y hx hy
  simp only [hauptkanal, ite_true, KanalErgebnis.beitrag.injEq] at hx hy
  rw [← hx, ← hy]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Ausgewiesen (Zahlenbeispiel zu §§ 3 und 6): Beleuchtung ein Viertel, Gehsteig an beiden Seiten die Hälfte, einseitig ein Viertel: bei 50 Euro je Laufmeter (5 000 Cent) und 1 000 m² (Seite 31,62 m): Beleuchtung 395,25 Euro, Gehsteig beiderseits 790,50 Euro, einseitig 395,25 Euro. -/
theorem gehsteig_anteile :
    beleuchtung true 5000 1000 = .beitrag 39525 ∧ gehsteig .beiderseits true 5000 1000 = .beitrag 79050 ∧
    gehsteig .einseitig true 5000 1000 = .beitrag 39525 ∧ gehsteigAnteil .beiderseits = 50 ∧ gehsteigAnteil .einseitig = 25 := by decide

/-- Befund: Bei einseitigem Gehsteig zahlt der einzelne Eigentümer höchstens die Hälfte (abgerundet) dessen, was er bei beidseitigem Gehsteig zahlte. -/
theorem einseitig_hoechstens_haelfte (k f : Nat) :
    ∃ e b, gehsteig .einseitig true k f = .beitrag e ∧ gehsteig .beiderseits true k f = .beitrag b ∧ 2 * e ≤ b := by
  refine ⟨_, _, rfl, rfl, ?_⟩
  simp only [sbgAnliegerbeitrag, gehsteigAnteil, Nat.mul_assoc]
  omega

end AustrianLawLean.GemeindeAbg.Anliegerleistungen
