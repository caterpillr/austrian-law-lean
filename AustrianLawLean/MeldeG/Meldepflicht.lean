/-!
# Meldegesetz 1991: Wohnung, Hauptwohnsitz, An- und Abmeldung (§§ 1, 3, 4, 11, 22 MeldeG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. MeldeG § 1 (`NOR40247577`), § 3
(`NOR40257117`), § 4 (`NOR40257118`), § 11 (`NOR40257120`), § 22 (`NOR40257125`).

Zitate:
* **§ 1 Abs 3 Satz 1 MeldeG:** „Beherbergungsbetriebe sind Unterkunftsstätten, die unter der Leitung
  oder Aufsicht des Unterkunftgebers oder eines von diesem Beauftragten stehen und zur
  entgeltlichen oder unentgeltlichen Unterbringung von Gästen zu vorübergehendem Aufenthalt bestimmt
  sind.“
* **§ 1 Abs 4 MeldeG:** „Wohnungen sind Unterkünfte, soweit es sich nicht um Beherbergungsbetriebe
  handelt. Fahrzeuge und Zelte gelten dann als Wohnung, wenn sie im Gebiet derselben Gemeinde länger
  als drei Tage als Unterkunft dienen.“
* **§ 1 Abs 7 MeldeG:** „Der Hauptwohnsitz eines Menschen ist an jener Unterkunft begründet, an der
  er sich in der erweislichen oder aus den Umständen hervorgehenden Absicht niedergelassen hat,
  diese zum Mittelpunkt seiner Lebensbeziehungen zu machen; trifft diese sachliche Voraussetzung bei
  einer Gesamtbetrachtung der beruflichen, wirtschaftlichen und gesellschaftlichen
  Lebensbeziehungen eines Menschen auf mehrere Wohnsitze zu, so hat er jenen als Hauptwohnsitz zu
  bezeichnen, zu dem er das überwiegende Naheverhältnis hat.“
* **§ 1 Abs 8 MeldeG:** „Für den Mittelpunkt der Lebensbeziehungen eines Menschen sind
  insbesondere folgende Kriterien maßgeblich: Aufenthaltsdauer, Lage des Arbeitsplatzes oder der
  Ausbildungsstätte, Ausgangspunkt des Weges zum Arbeitsplatz oder zur Ausbildungsstätte, Wohnsitz
  der übrigen, insbesondere der minderjährigen Familienangehörigen und der Ort, an dem sie ihrer
  Erwerbstätigkeit nachgehen, ausgebildet werden oder die Schule oder den Kindergarten besuchen,
  Funktionen in öffentlichen und privaten Körperschaften.“
* **§ 3 Abs 1 MeldeG:** „Wer in einer Wohnung Unterkunft nimmt, ist innerhalb von drei Tagen danach
  bei der Meldebehörde anzumelden.“
* **§ 3 Abs 3 Satz 2 MeldeG:** „Erfolgt die Anmeldung mit Hauptwohnsitz und ist der zu Meldende
  bereits im Bundesgebiet mit Hauptwohnsitz angemeldet, so ist die Abmeldung oder Ummeldung (§ 11
  Abs. 4) für diese Unterkunft gleichzeitig bei der nunmehr für den Hauptwohnsitz zuständigen
  Meldebehörde vorzunehmen.“
* **§ 4 Abs 1 MeldeG:** „Wer seine Unterkunft in einer Wohnung aufgibt, ist innerhalb von drei
  Tagen davor oder danach bei der Meldebehörde abzumelden.“
* **§ 11 Abs 4 MeldeG:** „Eine Ummeldung hat innerhalb eines Monates zu erfolgen, wenn sich ohne
  Zusammenhang mit einem Reklamationsverfahren (§ 17) die Wohnsitzqualität eines bestehenden
  Wohnsitzes ändert, indem der Hauptwohnsitz zu einem weiteren Wohnsitz oder ein weiterer Wohnsitz
  zu einem Hauptwohnsitz geändert wird.“
* **§ 22 Abs 1 MeldeG** (Auszug): „Wer 1. die ihn treffende Meldepflicht nach den §§ 3, 4, 5 oder 6
  nicht erfüllt oder […] begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 726 Euro,
  im Wiederholungsfall mit Geldstrafe bis zu 2 180 Euro, zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "MeldeG §1" --gericht Vwgh`.
* **VwGH Ra 2023/10/0399** (ECLI:AT:VWGH:2025:RA2023100399.L01, MeldeG § 1 Abs 7, Stammrechtssatz GRS
  wie 2009/03/0039), im Wortlaut: „Die Aufrechterhaltung eines Hauptwohnsitzes bei (vorübergehender)
  Ortsabwesenheit hängt davon ab, ob der Lebensmittelpunkt am (behaupteten) Hauptwohnsitz auch
  während dieser Zeit erhalten bleibt“. Ob das der Fall ist, lässt sich nach demselben Rechtssatz
  „nur aus einer kombinierten Betrachtung von objektiven und subjektiven Kriterien“ beurteilen. Das
  Modell nimmt den Mittelpunkt der Lebensbeziehungen deshalb als Parameter.
* **VwGH Ro 2024/02/0001** (ECLI:AT:VWGH:2024:RO2024020001.J02, MeldeG § 1 Abs 7 und 8): Für den
  Mittelpunkt der Lebensinteressen nach § 45 Abs 4 StVO bleibt „für die Differenzierung zwischen den
  Lebensinteressen nach § 45 Abs. 4 StVO 1960 und den Lebensbeziehungen nach § 1 Abs. 7 und 8 MeldeG
  1991 kein Raum“ (Anwendung des Begriffs in einem anderen Gesetz, nicht modelliert).

## Befunde

* **Drei Tage, nicht mehr (`anmeldung_hoechstens_drei_tage_nach_einzug`):** Wer erst am vierten Tag
  nach dem Einzug anmeldet, ist verspätet und begeht eine Verwaltungsübertretung nach § 22 Abs 1 Z 1
  (bis 726 Euro, bei Wiederholung bis 2 180 Euro). Verschulden und Strafbemessung sind nicht
  modelliert.
* **Umzug mit Hauptwohnsitz (`ummeldung_abmeldung_mit_anmeldung`):** Wer mit Hauptwohnsitz umzieht,
  meldet die alte Wohnung nicht eigenständig innerhalb der Abmeldefrist ab, sondern gleichzeitig mit
  der Anmeldung (§ 3 Abs 3). Damit ist auch die Abmeldung spätestens drei Tage nach dem Einzug fällig.
* **Zelt und Fahrzeug erst ab dem vierten Tag (`wohnwagen_vier_tage`):** Ein Wohnwagen in derselben
  Gemeinde ist erst nach mehr als drei Tagen eine Wohnung (und damit meldepflichtig); ein Hotelzimmer
  nie (Beherbergungsbetrieb: keine Wohnung, aber eine Anmeldung als Gast nach § 5 MeldeG binnen
  24 Stunden und das Gästeverzeichnis nach § 10 bestehen; sie sind nicht modelliert).
* **Hauptwohnsitz bei Gleichstand (`gleichstand_keine_eindeutige_antwort`):** Gibt es mehrere
  Wohnsitze mit Mittelpunkt der Lebensbeziehungen und gleichem Naheverhältnis, liefert das Gesetz
  keine eindeutige Antwort; das Modell gibt dann `gleichstand` zurück, nicht irgendeinen Wohnsitz.

**Annahmen:** (1) Zeitpunkte sind ganze Tage seit einem beliebigen Bezugstag; „innerhalb von drei
Tagen danach“ heißt „höchstens 3 Tage nach dem Tag der Unterkunftnahme“, die Fristberechnung nach dem
AVG (Beginn am Folgetag) ist nicht modelliert. (2) „Mittelpunkt der Lebensbeziehungen“ und
„überwiegendes Naheverhältnis“ (Gesamtbetrachtung nach Abs 8) sind Parameter; das Naheverhältnis ist
eine natürliche Zahl, bei der eine größere Zahl ein überwiegendes Naheverhältnis bedeutet.

## Nicht modelliert

* Meldung vor der Unterkunftnahme (das Gesetz sagt „danach“; das Modell gibt `vorUnterkunftnahme`
  zurück, keine Bewertung), Meldung bei Beherbergungsbetrieben (§ 5, Gästeverzeichnis § 10), Meldung
  Obdachloser (§ 6), Unterkunftgeberbestätigung, Meldezettel und Urkunden (§ 3 Abs 2, 3 Satz 1),
  E-ID-Meldung, Minderjährige (§ 3 Abs 1b, § 7).
* Die Ausnahmen von der Meldepflicht nach § 2 Abs 2 bis 4 (etwa Menschen, denen in einer Wohnung nicht
  länger als drei Tage Unterkunft gewährt wird, ausländische Staatsoberhäupter, Angehaltene, bereits
  anderswo Gemeldete bei unentgeltlicher Unterkunft bis zu zwei Monaten, Pfleglinge, Minderjährige in
  Heimen, Gemeinschaftsunterkünfte von Bundesheer und Polizei, Schutzeinrichtungen). Das Modell
  nimmt für jede Unterkunftnahme in einer Wohnung die Meldepflicht an.
* Die Strafausschließungsgründe des § 22: Abs 3 (Tat fällt in die Zuständigkeit der Gerichte), Abs 4
  (Mitteilung des Unterkunftgebers bei nahen Angehörigen) und Abs 5 (Richtigstellung binnen eines
  Monats nach Auskunft im Zusammenhang mit einer Wohnsitzerklärung). `hoechststrafeCent` sagt nur,
  was bei einer Strafbarkeit der Höchstrahmen ist.
* Weitere Strafbestimmungen (§ 22 Abs 2 und 2a), Reklamationsverfahren (§ 17), Datenänderungen
  (§ 11 Abs 1 bis 3), Verschulden, Verjährung und Anonymverfügung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MeldeG.Meldepflicht

/-! ## § 1: Wohnung und Hauptwohnsitz -/

/-- Art der Unterkunft (§ 1 Abs 3 und 4 MeldeG). -/
inductive Unterkunft where
  /-- Eine Unterkunft, die kein Beherbergungsbetrieb, Fahrzeug oder Zelt ist (Wohnung, Zimmer). -/
  | raum
  /-- Beherbergungsbetrieb (§ 1 Abs 3): Hotel, Pension, Schutzhütte, beaufsichtigter Campingplatz. -/
  | beherbergungsbetrieb
  /-- Fahrzeug oder Zelt (§ 1 Abs 4 Satz 2), etwa ein Wohnwagen. -/
  | fahrzeugOderZelt
  deriving DecidableEq, Repr

/-- § 1 Abs 4: Wohnungen sind Unterkünfte, soweit es sich nicht um Beherbergungsbetriebe handelt;
    Fahrzeuge und Zelte gelten als Wohnung, wenn sie im Gebiet derselben Gemeinde länger als drei
    Tage als Unterkunft dienen (`tageInGemeinde` Tage). -/
def istWohnung (u : Unterkunft) (tageInGemeinde : Nat) : Bool :=
  match u with
  | .raum => true
  | .beherbergungsbetrieb => false
  | .fahrzeugOderZelt => 3 < tageInGemeinde

/-- Ein Wohnsitz (§ 1 Abs 6) einer Person, mit den Parametern zu § 1 Abs 7. -/
structure Wohnsitz where
  /-- Kennung des Wohnsitzes. -/
  id : Nat
  /-- Parameter: Die sachliche Voraussetzung des Abs 7 (Absicht, die Unterkunft zum Mittelpunkt der
      Lebensbeziehungen zu machen) trifft zu. -/
  mittelpunkt : Bool
  /-- Parameter: Naheverhältnis bei der Gesamtbetrachtung nach Abs 7 und 8 (Aufenthaltsdauer,
      Arbeitsplatz, Familie usw.); größer heißt überwiegend. -/
  naheverhaeltnis : Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Bestimmung des Hauptwohnsitzes. -/
inductive Hauptwohnsitz where
  /-- Kein Wohnsitz erfüllt die Voraussetzung des Abs 7 (kein Hauptwohnsitz im Inland feststellbar). -/
  | keiner
  /-- Der Wohnsitz mit der angegebenen Kennung ist der Hauptwohnsitz. -/
  | eindeutig (id : Nat)
  /-- Mehrere Wohnsitze haben das gleiche, höchste Naheverhältnis; Abs 7 entscheidet das nicht. -/
  | gleichstand
  deriving DecidableEq, Repr

/-- § 1 Abs 7: Unter den Wohnsitzen, an denen der Mittelpunkt der Lebensbeziehungen liegt, ist der
    mit dem überwiegenden Naheverhältnis der Hauptwohnsitz. -/
def hauptwohnsitz (ws : List Wohnsitz) : Hauptwohnsitz :=
  let kandidaten := ws.filter (·.mittelpunkt)
  let hoechstes := kandidaten.foldl (fun m w => max m w.naheverhaeltnis) 0
  match kandidaten.filter (·.naheverhaeltnis == hoechstes) with
  | [] => .keiner
  | [w] => .eindeutig w.id
  | _ => .gleichstand

/-- Befund: Ohne einen Wohnsitz mit Mittelpunkt der Lebensbeziehungen gibt es keinen Hauptwohnsitz. -/
theorem kein_mittelpunkt_kein_hauptwohnsitz :
    hauptwohnsitz [{ id := 1, mittelpunkt := false, naheverhaeltnis := 9 },
                   { id := 2, mittelpunkt := false, naheverhaeltnis := 5 }] = .keiner := by
  decide

/-- Befund: Bei Gleichstand ist der Hauptwohnsitz nicht eindeutig bestimmt. -/
theorem gleichstand_keine_eindeutige_antwort :
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 7 },
                   { id := 2, mittelpunkt := true, naheverhaeltnis := 7 }] = .gleichstand := by
  decide

/-- Beispiele (jeder Ausgang): Wohnung in Wien (Arbeitsplatz, Partnerin) gegen Ferienhaus im
    Burgenland; ein Wohnsitz ohne Mittelpunkt wird nie Hauptwohnsitz, auch mit höherem Wert. -/
example :
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 8 },
                   { id := 2, mittelpunkt := true, naheverhaeltnis := 3 }] = .eindeutig 1 ∧
    hauptwohnsitz [{ id := 1, mittelpunkt := false, naheverhaeltnis := 8 },
                   { id := 2, mittelpunkt := true, naheverhaeltnis := 3 }] = .eindeutig 2 ∧
    hauptwohnsitz [] = .keiner := by
  decide

/-- Befund: Ein Wohnwagen ist in derselben Gemeinde erst nach mehr als drei Tagen eine Wohnung, ein
    Beherbergungsbetrieb nie, ein Zimmer sofort. -/
theorem wohnwagen_vier_tage :
    istWohnung .fahrzeugOderZelt 3 = false ∧ istWohnung .fahrzeugOderZelt 4 = true ∧
    istWohnung .beherbergungsbetrieb 100 = false ∧ istWohnung .raum 0 = true := by
  decide

/-! ## §§ 3, 4: Anmeldung und Abmeldung -/

/-- Lage einer Anmeldung zur Frist des § 3 Abs 1 MeldeG. -/
inductive Anmeldung where
  /-- Die Anmeldung erfolgt höchstens drei Tage nach der Unterkunftnahme. -/
  | rechtzeitig
  /-- Die Anmeldung erfolgt mehr als drei Tage nach der Unterkunftnahme. -/
  | verspaetet
  /-- Die Anmeldung erfolgt vor der Unterkunftnahme. Das Gesetz sagt „danach“; das Modell trifft
      dazu keine Aussage. -/
  | vorUnterkunftnahme
  deriving DecidableEq, Repr

/-- § 3 Abs 1 MeldeG: Wer in einer Wohnung Unterkunft nimmt (Tag `nahme`), ist innerhalb von drei
    Tagen danach anzumelden (Tag `meldung`). -/
def anmeldung (nahme meldung : Nat) : Anmeldung :=
  if meldung < nahme then .vorUnterkunftnahme
  else if meldung ≤ nahme + 3 then .rechtzeitig
  else .verspaetet

/-- § 4 Abs 1 MeldeG: Wer die Unterkunft in einer Wohnung aufgibt (Tag `aufgabe`), ist innerhalb
    von drei Tagen davor oder danach abzumelden (Tag `meldung`). -/
def abmeldungRechtzeitig (aufgabe meldung : Nat) : Bool :=
  aufgabe ≤ meldung + 3 && meldung ≤ aufgabe + 3

/-- Befund: Eine rechtzeitige Anmeldung liegt nie mehr als drei Tage nach der Unterkunftnahme. -/
theorem anmeldung_hoechstens_drei_tage_nach_einzug (n m : Nat)
    (h : anmeldung n m = .rechtzeitig) : m ≤ n + 3 := by
  unfold anmeldung at h
  by_cases h1 : m < n
  · simp [h1] at h
  · by_cases h2 : m ≤ n + 3
    · exact h2
    · simp [h1, h2] at h

/-- Beispiele (jeder Ausgang): Einzug an Tag 10: Anmeldung an Tag 13 rechtzeitig, an Tag 14
    verspätet, an Tag 9 vor der Unterkunftnahme; Auszug an Tag 10: Abmeldung zwischen Tag 7 und Tag 13
    rechtzeitig, Tag 6 und Tag 14 nicht. -/
example :
    anmeldung 10 13 = .rechtzeitig ∧ anmeldung 10 14 = .verspaetet ∧
    anmeldung 10 9 = .vorUnterkunftnahme ∧
    abmeldungRechtzeitig 10 7 = true ∧ abmeldungRechtzeitig 10 13 = true ∧
    abmeldungRechtzeitig 10 6 = false ∧ abmeldungRechtzeitig 10 14 = false := by
  decide

/-- Ein Umzug in eine neue Wohnung (Tage seit einem Bezugstag). -/
structure Umzug where
  /-- Tag der Unterkunftnahme in der neuen Wohnung. -/
  einzug : Nat
  /-- Tag der Aufgabe der alten Wohnung. -/
  auszug : Nat
  /-- Tag der Anmeldung der neuen Wohnung. -/
  anmeldungTag : Nat
  /-- Tag der Abmeldung der alten Wohnung (bei Ummeldung gleichzeitig mit der Anmeldung). -/
  abmeldungTag : Nat
  deriving DecidableEq, Repr

/-- Hat der Umzug die Meldepflichten erfüllt? Die neue Wohnung ist innerhalb von drei Tagen nach
    dem Einzug anzumelden (§ 3 Abs 1). Die alte Wohnung ist innerhalb von drei Tagen davor oder
    danach abzumelden (§ 4 Abs 1); erfolgt die Anmeldung mit Hauptwohnsitz und war die Person
    bereits mit Hauptwohnsitz im Bundesgebiet angemeldet (`ummeldung`), ist die Abmeldung oder
    Ummeldung gleichzeitig mit der Anmeldung vorzunehmen (§ 3 Abs 3 Satz 2). -/
def umzugErfuellt (ummeldung : Bool) (u : Umzug) : Bool :=
  anmeldung u.einzug u.anmeldungTag == .rechtzeitig
    && (if ummeldung then u.abmeldungTag == u.anmeldungTag
        else abmeldungRechtzeitig u.auszug u.abmeldungTag)

/-- Befund: Bei einem Umzug mit Hauptwohnsitz (Ummeldung) liegt auch die Abmeldung der alten Wohnung
    höchstens drei Tage nach dem Einzug in die neue, und sie liegt am selben Tag wie die Anmeldung. -/
theorem ummeldung_abmeldung_mit_anmeldung (u : Umzug) (h : umzugErfuellt true u = true) :
    u.abmeldungTag = u.anmeldungTag ∧ u.abmeldungTag ≤ u.einzug + 3 := by
  simp only [umzugErfuellt, ↓reduceIte, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨h1, h2⟩ := h
  exact ⟨h2, h2 ▸ anmeldung_hoechstens_drei_tage_nach_einzug _ _ h1⟩

/-- Beispiele (jeder Ausgang): Einzug an Tag 10, Auszug an Tag 9. Ummeldung am Tag 12 für beide
    Wohnungen erfüllt die Pflichten; Abmeldung der alten Wohnung erst an Tag 20 nicht. Ohne
    Ummeldung gilt § 4 Abs 1 für die Abmeldung: sie liegt höchstens drei Tage vor oder nach dem
    Auszug (Tag 11 ja, Tag 20 nein), und die Anmeldung an Tag 14 ist verspätet. Bei Ummeldung kommt es
    auf den Auszugstag nicht an (§ 3 Abs 3 Satz 2 verlangt nur Gleichzeitigkeit mit der Anmeldung):
    Auszug an Tag 1, Einzug an Tag 100, gemeinsame Meldung an Tag 102 genügt. -/
example :
    umzugErfuellt true { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 12 } = true ∧
    umzugErfuellt true { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 20 } = false ∧
    umzugErfuellt true { einzug := 100, auszug := 1, anmeldungTag := 102, abmeldungTag := 102 }
      = true ∧
    umzugErfuellt false { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 11 } = true ∧
    umzugErfuellt false { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 20 }
      = false ∧
    umzugErfuellt false { einzug := 10, auszug := 9, anmeldungTag := 14, abmeldungTag := 11 }
      = false := by
  decide

/-! ## § 11 Abs 4 und § 22: Ummeldung bei geänderter Wohnsitzqualität, Strafe -/

/-- § 11 Abs 4 MeldeG: Ändert sich die Wohnsitzqualität (Hauptwohnsitz wird weiterer Wohnsitz oder
    umgekehrt), hat die Ummeldung innerhalb eines Monats zu erfolgen (`monate` seit der Änderung). -/
def ummeldungQualitaetRechtzeitig (monate : Nat) : Bool := monate ≤ 1

/-- § 22 Abs 1 MeldeG: Höchstbetrag der Geldstrafe in Cent bei Nichterfüllung der Meldepflicht nach
    §§ 3, 4, 5 oder 6: 726 Euro, im Wiederholungsfall 2 180 Euro. -/
def hoechststrafeCent (wiederholung : Bool) : Nat :=
  if wiederholung then 218000 else 72600

/-- Befund: Die Höchststrafe im Wiederholungsfall ist nie niedriger als beim ersten Mal. -/
theorem wiederholung_nie_milder : hoechststrafeCent false ≤ hoechststrafeCent true := by
  decide

/-- Beispiele (beide Ausgänge): Die Ummeldung wegen geänderter Wohnsitzqualität ist nach einem Monat
    noch, nach zwei Monaten nicht mehr rechtzeitig; die Strafobergrenze ist 726 bzw. 2 180 Euro. -/
example :
    ummeldungQualitaetRechtzeitig 1 = true ∧ ummeldungQualitaetRechtzeitig 2 = false ∧
    hoechststrafeCent false = 72600 ∧ hoechststrafeCent true = 218000 := by
  decide

end AustrianLawLean.MeldeG.Meldepflicht
