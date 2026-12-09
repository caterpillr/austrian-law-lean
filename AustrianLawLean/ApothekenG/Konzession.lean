/-!
# Apothekengesetz: Konzession und Bedarfsprüfung (§§ 9, 10 ApoG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (die Fassung für 2027 und 2028 ist für diese Paragraphen gleich), CC BY 4.0. Apothekengesetz (ApoG, Gesetzesnummer 10010169): § 9 (`NOR40260751`), § 10 (`NOR40260752`).

Zitate:
* **§ 9 Abs 1 ApoG:** „Der Betrieb einer öffentlichen Apotheke ist nur auf Grund einer Bewilligung (Konzession) zulässig.“
* **§ 10 Abs 1 ApoG:** „Die Konzession für eine neu zu errichtende öffentliche Apotheke ist zu erteilen, wenn 1. in der Gemeinde des Standortes der öffentlichen Apotheke ein Arzt seinen ständigen Berufssitz hat und 2. ein Bedarf an einer
  neu zu errichtenden öffentlichen Apotheke besteht.“
* **§ 10 Abs 2 ApoG:** „Ein Bedarf besteht nicht, wenn 1. zum Zeitpunkt der Antragstellung in der Gemeinde der in Aussicht genommenen Betriebsstätte eine ärztliche Hausapotheke von einem Arzt für Allgemeinmedizin in einem § 342 Abs. 1 ASVG
  entsprechenden Vertragsverhältnis betrieben wird und im Stellenplan gemäß § 342 Abs. 1 ASVG weniger als zwei Vertragsstellen nach § 342 Abs. 1 ASVG (volle Planstellen) für Ärzte für Allgemeinmedizin enthalten sind, oder 2. die Entfernung zwischen
  der in Aussicht genommenen Betriebsstätte der neu zu errichtenden öffentlichen Apotheke und der Betriebsstätte der nächstgelegenen bestehenden öffentlichen Apotheke weniger als 500 m beträgt oder 3. die Zahl der von der Betriebsstätte einer der
  umliegenden bestehenden öffentlichen Apotheken aus weiterhin zu versorgenden Personen sich in Folge der Neuerrichtung verringert und weniger als 5 500 betragen wird.“
* **§ 10 Abs 3 ApoG:** „Ein Bedarf gemäß Abs. 2 Z 1 besteht auch dann nicht, wenn sich zum Zeitpunkt der Antragstellung in der Gemeinde der in Aussicht genommenen Betriebsstätte der öffentlichen Apotheke 1. eine von einem Arzt für Allgemeinmedizin
  in einem § 342 Abs. 1 ASVG entsprechenden Vertragsverhältnis betriebene ärztliche Hausapotheke und 2. eine Vertragsgruppenpraxis befindet, die versorgungswirksam höchstens eineinhalb besetzten Vertragsstellen nach Abs. 2 Z 1 entspricht und in der
  Gemeinde keine weitere Vertragsstelle nach § 342 Abs. 1 ASVG von einem Arzt für Allgemeinmedizin besetzt ist.“
* **§ 10 Abs 3a ApoG:** „In einem Zeitraum, während dessen ein Gesamtvertrag gemäß § 341 ASVG nicht besteht, besteht ein Bedarf gemäß Abs. 2 Z 1 dann nicht, wenn in der Gemeinde der in Aussicht genommenen Betriebsstätte der neu zu errichtenden
  öffentlichen Apotheke weniger als zwei Ärzte für Allgemeinmedizin zum Zeitpunkt der Antragstellung ihren ständigen Berufssitz haben und sich dort eine ärztliche Hausapotheke befindet.“
* **§ 10 Abs 3b ApoG:** „Bei der Prüfung gemäß Abs. 2 Z 1 sind bloß vorübergehende Vertragsstellen, die einmalig und auf höchstens 3 Jahre befristet sind, nicht zu berücksichtigen.“
* **§ 10 Abs 4 und 5 ApoG:** „Zu versorgende Personen gemäß Abs. 2 Z 3 sind die ständigen Einwohner aus einem Umkreis von vier Straßenkilometern von der Betriebsstätte der bestehenden öffentlichen Apotheke, die auf Grund der örtlichen Verhältnisse
  aus dieser bestehenden öffentlichen Apotheke weiterhin zu versorgen sein werden.“ „Beträgt die Zahl der ständigen Einwohner im Sinne des Abs. 4 weniger als 5 500, so sind die auf Grund der Beschäftigung, der Inanspruchnahme von Einrichtungen und
  des Verkehrs in diesem Gebiet zu versorgenden Personen bei der Bedarfsfeststellung zu berücksichtigen.“
* **§ 10 Abs 6 ApoG:** „Die Entfernung gemäß Abs. 2 Z 2 darf ausnahmsweise unterschritten werden, wenn es besondere örtliche Verhältnisse im Interesse einer ordnungsgemäßen Arzneimittelversorgung der Bevölkerung dringend gebieten.“
* **§ 10 Abs 6a ApoG:** „Die Zahl der von der Betriebsstätte einer oder mehrerer der umliegenden bestehenden öffentlichen Apotheken aus weiterhin zu versorgenden Personen gemäß Abs. 2 Z 3 ist zu unterschreiten, wenn es auf Grund besonderer örtlicher
  Verhältnisse im Interesse einer ordnungsgemäßen Arzneimittelversorgung der Bevölkerung unter Berücksichtigung des Versorgungsangebots durch bestehende Apotheken einschließlich Filialapotheken und ärztlichen Hausapotheken geboten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ApG §10" --gericht Vwgh` (im RIS heißt das Gesetz „ApG 1907“), 9. Dezember 2026.
* **VwGH, Ra 2024/10/0145** (22. April 2026), ECLI:AT:VWGH:2026:RA2024100145.L01 (Stammrechtssatz, GRS wie 2005/10/0049), zu § 10 Abs 2 Z 3, Abs 4 und 5: „Die Behörde hat somit festzustellen, wie viele der ständigen Einwohner im Umkreis von 4 km um die Betriebsstätte der bestehenden öffentlichen Apotheke(n) nach Errichtung der geplanten Apotheke ihren
  Arzneimittelbedarf auf Grund der örtlichen Verhältnisse voraussichtlich weiterhin aus der (den) bestehenden öffentlichen Apotheke(n) decken werden.“ Das Modul nimmt die so ermittelten Zahlen als Eingabe (`Umliegende`); die prognostische Zuordnung selbst ist nicht modelliert.

## Annahmen (Lesart)

* **Ergebnis:** `sachlichErfuellt` heißt nur, dass die sachlichen Voraussetzungen des § 10 Abs 1 erfüllt sind. Die weiteren Voraussetzungen (persönliche Eignung des Bewerbers, Gutachten nach Abs 7, Verfahren) sind nicht geprüft.
* **Reihenfolge der Gründe:** Treffen mehrere Gründe zu, nennt das Ergebnis den ersten in der Reihenfolge Abs 1 Z 1, Abs 2 Z 1 (mit Abs 3, 3a), Abs 2 Z 2, Abs 2 Z 3. Das Gesetz ordnet keine Reihenfolge an; alle Gründe führen zum selben Ergebnis „kein Bedarf“ bzw. „keine Konzession“.
* **Planstellen:** „volle Planstellen“ und „eineinhalb“ sind in halben Stellen gezählt (`planstellenHalbe`, `gruppenpraxisHalbe`): „weniger als zwei“ heißt weniger als 4 halbe Stellen, „höchstens eineinhalb“ höchstens 3 halbe Stellen. Vorübergehende Stellen nach Abs 3b sind vom Anwender nicht mitzuzählen.
* **Entfernung:** in Metern, die Entfernung nach Abs 2 Z 2 ist die kürzere der Strecken; das Gesetz sagt nicht, wie sie gemessen wird (Luftlinie oder Straße); hier ein Zahlenwert.
* **Umkreis:** „aus einem Umkreis von vier Straßenkilometern“ wird als höchstens 4 000 m Straßenstrecke gelesen (`imUmkreis`).
* **Mehrere umliegende Apotheken:** Der Grund Abs 2 Z 3 trifft zu, wenn er für mindestens eine der umliegenden Apotheken zutrifft („einer der umliegenden“); Zählung „vorher“ und „nachher“ nach Abs 4 und 5.
* **Ausnahmen (Abs 6, 6a):** Der Anwender gibt getrennt an, ob „besondere örtliche Verhältnisse“ die Unterschreitung der 500 m dringend gebieten (`ausnahmeEntfernung`, Abs 6) und ob sie die Unterschreitung der 5 500 Personen gebieten (`ausnahmeZahl`, Abs 6a); die Voraussetzungen der beiden Absätze sind verschieden („dringend gebieten“ gegenüber „geboten ist“ unter Berücksichtigung des Versorgungsangebots) und können nur für den einen Grund vorliegen. Das Gesetz lässt der Behörde dabei eine Wertung, die nicht modelliert wird. Abs 6a sagt „ist zu unterschreiten“ (zwingend), Abs 6 „darf … unterschritten werden“; beide wirken im Modell als Ausnahme, wenn ihr Feld gesetzt ist.

## Befunde

Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`ohne_arzt_keine_konzession`, `hausapotheke_trotz_verhaeltnissen`, `ausnahme_ueberwindet_zahlen`); die übrigen Sätze und die Beispiele zeigen mehr.

* **Hausapotheken-Gründe sind nicht ausnahmefähig (`hausapotheke_trotz_verhaeltnissen`):** Die Ausnahmen der Abs 6 und 6a betreffen nur die 500 m (Z 2) und die 5 500 Personen (Z 3), nicht den Grund Abs 2 Z 1.
* **Genau 500 m genügen (`fuenfhundert_meter_genuegen`):** Der Grund Abs 2 Z 2 verlangt „weniger als 500 m“; 500 m sind kein Grund.
* **Genau 5 500 Personen genügen (`fuenftausendfuenfhundert_genuegen`):** Der Grund Abs 2 Z 3 verlangt „weniger als 5 500“.
* **Kein Arzt, keine Konzession (`ohne_arzt_keine_konzession`):** Ohne ständigen ärztlichen Berufssitz in der Gemeinde ist die Voraussetzung Abs 1 Z 1 nicht erfüllt, unabhängig vom Bedarf.

## Nicht modelliert

* Die persönlichen Voraussetzungen (§§ 3 bis 8 ApoG), Gutachten der Apothekerkammer und der Ärztekammer (Abs 7), das Verfahren, Parteien und Rechtsmittel, Abs 5a (Filialapotheken), Abs 8 (nach der Kundmachung BGBl. I Nr. 53/1998 erteilte Konzessionen gelten als bestehend), die Berechnung der zu versorgenden Personen
  im Einzelnen (nur die Schwelle), Konzession für Übernahmen und Filialen, Standortbestimmung nach Abs 2 des § 9 (nur das Konzessionserfordernis des Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ApothekenG.Konzession

/-- § 10 Abs 2 Z 2: Mindestentfernung zur nächsten bestehenden öffentlichen Apotheke, in Metern. -/
def mindestEntfernungMeter : Nat := 500

/-- § 10 Abs 2 Z 3: Mindestzahl der weiterhin zu versorgenden Personen. -/
def mindestPersonen : Nat := 5500

/-- § 10 Abs 4: Umkreis der ständigen Einwohner in Straßenmetern. -/
def umkreisMeter : Nat := 4000

/-- § 10 Abs 4: Liegt ein Ort im Umkreis von vier Straßenkilometern von der bestehenden Apotheke (höchstens 4 000 m; Lesart)? -/
def imUmkreis (strassenMeter : Nat) : Bool := strassenMeter ≤ umkreisMeter

/-- § 10 Abs 4 und 5: Die zu versorgenden Personen einer Apotheke. Sind es weniger als 5 500 ständige Einwohner, kommen die Personen aus Beschäftigung, Einrichtungen und Verkehr (`weitere`) dazu; sonst zählen nur die Einwohner. -/
def zuVersorgende (einwohner weitere : Nat) : Nat :=
  if einwohner < mindestPersonen then einwohner + weitere else einwohner

/-- Eine umliegende bestehende öffentliche Apotheke mit den Zahlen vor und nach der Neuerrichtung (§ 10 Abs 4 und 5). -/
structure Umliegende where
  /-- Ständige Einwohner im Umkreis vor der Neuerrichtung. -/
  einwohnerVorher : Nat
  /-- Personen aus Beschäftigung, Einrichtungen und Verkehr vor der Neuerrichtung. -/
  weitereVorher : Nat
  /-- Ständige Einwohner, die nach der Neuerrichtung weiterhin von ihr zu versorgen sind. -/
  einwohnerNachher : Nat
  /-- Personen aus Beschäftigung, Einrichtungen und Verkehr nach der Neuerrichtung. -/
  weitereNachher : Nat
  deriving DecidableEq, Repr

/-- § 10 Abs 2 Z 3: Trifft der Grund für diese umliegende Apotheke zu? Die Zahl verringert sich und beträgt weniger als 5 500. -/
def grundPersonen (u : Umliegende) : Bool :=
  zuVersorgende u.einwohnerNachher u.weitereNachher < zuVersorgende u.einwohnerVorher u.weitereVorher &&
  zuVersorgende u.einwohnerNachher u.weitereNachher < mindestPersonen

/-- Sachverhalt der Bedarfsprüfung nach § 10 ApoG. -/
structure Sachverhalt where
  /-- § 10 Abs 1 Z 1: Ein Arzt hat in der Gemeinde des Standortes seinen ständigen Berufssitz. -/
  arztImOrt : Bool
  /-- § 10 Abs 2 Z 1: In der Gemeinde wird zur Zeit der Antragstellung eine Hausapotheke eines Arztes für Allgemeinmedizin im Vertragsverhältnis nach § 342 Abs 1 ASVG betrieben. -/
  hausapothekeVertragsarzt : Bool
  /-- § 10 Abs 2 Z 1: Stellenplan nach § 342 Abs 1 ASVG, volle Planstellen für Ärzte für Allgemeinmedizin, in halben Stellen (ohne vorübergehende Stellen nach Abs 3b). -/
  planstellenHalbe : Nat
  /-- § 10 Abs 3 Z 2: Vertragsgruppenpraxis in der Gemeinde mit der Zahl versorgungswirksam besetzter Vertragsstellen in halben Stellen; `none` wenn es keine gibt. -/
  gruppenpraxisHalbe : Option Nat
  /-- § 10 Abs 3 Z 2 am Ende: In der Gemeinde ist eine weitere Vertragsstelle nach § 342 Abs 1 ASVG von einem Arzt für Allgemeinmedizin besetzt. -/
  weitereVertragsstelle : Bool
  /-- § 10 Abs 3a: Ein Gesamtvertrag nach § 341 ASVG besteht. -/
  gesamtvertragBesteht : Bool
  /-- § 10 Abs 3a: Zahl der Ärzte für Allgemeinmedizin mit ständigem Berufssitz in der Gemeinde. -/
  aerzteAllgemeinmedizin : Nat
  /-- § 10 Abs 3a: In der Gemeinde befindet sich eine ärztliche Hausapotheke (irgendeine). -/
  hausapothekeIrgendeine : Bool
  /-- § 10 Abs 2 Z 2: Entfernung zur nächsten bestehenden öffentlichen Apotheke in Metern; `none` wenn es keine gibt. -/
  entfernungMeter : Option Nat
  /-- § 10 Abs 2 Z 3: Die umliegenden bestehenden öffentlichen Apotheken. -/
  umliegende : List Umliegende
  /-- § 10 Abs 6: Besondere örtliche Verhältnisse gebieten die Unterschreitung der 500 m dringend. -/
  ausnahmeEntfernung : Bool
  /-- § 10 Abs 6a: Besondere örtliche Verhältnisse gebieten die Unterschreitung der Zahl von 5 500 Personen. -/
  ausnahmeZahl : Bool
  deriving Repr

/-- § 10 Abs 2 Z 1, Abs 3, Abs 3a: Besteht wegen einer ärztlichen Hausapotheke kein Bedarf? -/
def grundHausapotheke (s : Sachverhalt) : Bool :=
  (s.hausapothekeVertragsarzt && s.planstellenHalbe < 4) ||
  (s.hausapothekeVertragsarzt &&
    (match s.gruppenpraxisHalbe with | some h => h ≤ 3 | none => false) && !s.weitereVertragsstelle) ||
  (!s.gesamtvertragBesteht && s.aerzteAllgemeinmedizin < 2 && s.hausapothekeIrgendeine)

/-- § 10 Abs 2 Z 2: Die Entfernung beträgt weniger als 500 m. Ohne bestehende Apotheke trifft der Grund nicht zu. -/
def grundEntfernung (s : Sachverhalt) : Bool :=
  match s.entfernungMeter with
  | some m => m < mindestEntfernungMeter
  | none => false

/-- § 10 Abs 2 Z 3: Für mindestens eine umliegende Apotheke trifft der Personengrund zu. -/
def grundZahl (s : Sachverhalt) : Bool := s.umliegende.any grundPersonen

/-- Ergebnis der Prüfung der sachlichen Voraussetzungen (§ 10 Abs 1). -/
inductive Ergebnis where
  /-- Die sachlichen Voraussetzungen des § 10 Abs 1 sind erfüllt (die persönlichen sind nicht geprüft). -/
  | sachlichErfuellt
  /-- Abs 1 Z 1: In der Gemeinde hat kein Arzt seinen ständigen Berufssitz. -/
  | keinArzt
  /-- Abs 2 Z 1, Abs 3, Abs 3a: Kein Bedarf wegen einer ärztlichen Hausapotheke; nicht ausnahmefähig. -/
  | keinBedarfHausapotheke
  /-- Abs 2 Z 2: Kein Bedarf, weniger als 500 m (ohne Ausnahme nach Abs 6). -/
  | keinBedarfEntfernung
  /-- Abs 2 Z 3: Kein Bedarf, die zu versorgenden Personen sinken unter 5 500 (ohne Ausnahme nach Abs 6a). -/
  | keinBedarfPersonen
  deriving DecidableEq, Repr

/-- § 10 Abs 1 bis 6a: Prüfung der sachlichen Voraussetzungen der Konzessionserteilung. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if !s.arztImOrt then .keinArzt
  else if grundHausapotheke s then .keinBedarfHausapotheke
  else if grundEntfernung s && !s.ausnahmeEntfernung then .keinBedarfEntfernung
  else if grundZahl s && !s.ausnahmeZahl then .keinBedarfPersonen
  else .sachlichErfuellt

/-- Ein Standardfall ohne Hindernisse: Arzt im Ort, keine Hausapotheke, nächste Apotheke 1 200 m entfernt, eine Umliegende verliert nichts. -/
def grundfall : Sachverhalt where
  arztImOrt := true
  hausapothekeVertragsarzt := false
  planstellenHalbe := 4
  gruppenpraxisHalbe := none
  weitereVertragsstelle := false
  gesamtvertragBesteht := true
  aerzteAllgemeinmedizin := 3
  hausapothekeIrgendeine := false
  entfernungMeter := some 1200
  umliegende := [⟨6000, 0, 5800, 0⟩]
  ausnahmeEntfernung := false
  ausnahmeZahl := false

/-- Befund: Ohne ständigen ärztlichen Berufssitz in der Gemeinde (Abs 1 Z 1) gibt es keine Konzession, was auch sonst gilt. (ausgewiesen: entfaltet die Definition) -/
theorem ohne_arzt_keine_konzession (s : Sachverhalt) (h : s.arztImOrt = false) : pruefe s = .keinArzt := by
  simp [pruefe, h]

/-- Befund: Besondere örtliche Verhältnisse überwinden den Hausapotheken-Grund (Abs 2 Z 1) nicht: Liegt er vor, gibt es keinen Bedarf, ob die Verhältnisse gesetzt sind oder nicht. (ausgewiesen: entfaltet die Definition) -/
theorem hausapotheke_trotz_verhaeltnissen (s : Sachverhalt) (h : s.arztImOrt = true) (g : grundHausapotheke s = true) :
    pruefe s = .keinBedarfHausapotheke := by
  simp [pruefe, h, g]

/-- Befund: Mit besonderen örtlichen Verhältnissen für beide Gründe (Abs 6 und 6a) fällt der Grund der Entfernung und der Personenzahl weg: Gibt es keinen Hausapotheken-Grund, sind die sachlichen Voraussetzungen erfüllt. (ausgewiesen: entfaltet die Definition) -/
theorem ausnahme_ueberwindet_zahlen (s : Sachverhalt) (h : s.arztImOrt = true) (g : grundHausapotheke s = false)
    (b1 : s.ausnahmeEntfernung = true) (b2 : s.ausnahmeZahl = true) : pruefe s = .sachlichErfuellt := by
  simp [pruefe, h, g, b1, b2]

/-- Befund: Genau 500 m sind kein Grund nach Abs 2 Z 2. -/
theorem fuenfhundert_meter_genuegen : grundEntfernung { grundfall with entfernungMeter := some 500 } = false ∧
    grundEntfernung { grundfall with entfernungMeter := some 499 } = true := by
  decide

/-- Befund: Genau 5 500 weiterhin zu versorgende Personen sind kein Grund nach Abs 2 Z 3. -/
theorem fuenftausendfuenfhundert_genuegen :
    grundPersonen ⟨6000, 0, 5500, 0⟩ = false ∧ grundPersonen ⟨6000, 0, 5499, 0⟩ = true := by
  decide

/-- Beispiele (fiktive Zahlen), jeder Ausgang einmal: Grundfall erfüllt; kein Arzt; Hausapotheke mit weniger als zwei vollen Planstellen; 400 m ohne und mit der Ausnahme des Abs 6 (die Ausnahme des Abs 6a hilft dort nicht); Personenzahl 5 400 ohne und mit der Ausnahme des Abs 6a (die des Abs 6 hilft dort nicht); Gruppenpraxis mit 1,5 Stellen; Abs 3a ohne Gesamtvertrag. -/
theorem pruefe_beispiele :
    pruefe grundfall = .sachlichErfuellt ∧
    pruefe { grundfall with arztImOrt := false } = .keinArzt ∧
    pruefe { grundfall with hausapothekeVertragsarzt := true, planstellenHalbe := 3 } = .keinBedarfHausapotheke ∧
    pruefe { grundfall with hausapothekeVertragsarzt := true, planstellenHalbe := 4 } = .sachlichErfuellt ∧
    pruefe { grundfall with entfernungMeter := some 400 } = .keinBedarfEntfernung ∧
    pruefe { grundfall with entfernungMeter := some 400, ausnahmeEntfernung := true } = .sachlichErfuellt ∧
    pruefe { grundfall with umliegende := [⟨6000, 0, 5400, 0⟩] } = .keinBedarfPersonen ∧
    pruefe { grundfall with umliegende := [⟨6000, 0, 5400, 0⟩], ausnahmeZahl := true } = .sachlichErfuellt ∧
    pruefe { grundfall with entfernungMeter := some 400, ausnahmeZahl := true } = .keinBedarfEntfernung ∧
    pruefe { grundfall with umliegende := [⟨6000, 0, 5400, 0⟩], ausnahmeEntfernung := true } = .keinBedarfPersonen ∧
    pruefe { grundfall with hausapothekeVertragsarzt := true, gruppenpraxisHalbe := some 3 } = .keinBedarfHausapotheke ∧
    pruefe { grundfall with hausapothekeVertragsarzt := true, gruppenpraxisHalbe := some 3, weitereVertragsstelle := true } = .sachlichErfuellt ∧
    pruefe { grundfall with gesamtvertragBesteht := false, aerzteAllgemeinmedizin := 1, hausapothekeIrgendeine := true } = .keinBedarfHausapotheke ∧
    pruefe { grundfall with gesamtvertragBesteht := true, aerzteAllgemeinmedizin := 1, hausapothekeIrgendeine := true } = .sachlichErfuellt := by
  decide

/-- Beispiele zu Abs 4 und 5: Bei 5 800 Einwohnern zählen nur diese; bei 4 000 Einwohnern kommen 1 000 Beschäftigte und Pendler dazu (5 000); Umkreis 4 000 m ja, 4 001 m nein. -/
theorem zuVersorgende_beispiele :
    zuVersorgende 5800 900 = 5800 ∧ zuVersorgende 4000 1000 = 5000 ∧ zuVersorgende 5500 100 = 5500 ∧
    imUmkreis 4000 = true ∧ imUmkreis 4001 = false := by
  decide

end AustrianLawLean.ApothekenG.Konzession
