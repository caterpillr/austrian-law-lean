import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Geltung, Übergangsrecht, Notbestellung der Bewohnervertreter und Vollziehung (§§ 20 bis 23, 25 HeimAufG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer `20003231`): § 20 (`NOR40050334`), § 21 (`NOR40050335`), § 22 (`NOR40254169`), § 23 (`NOR40050337`), § 25 (`NOR40050339`). §§ 20, 21, 23 und 25 lauten seit dem
Inkrafttreten am 1. Juli 2005 gleich (geprüft: `--datum 2005-07-01`). Die Frage, welche Fassung für welchen Tag gilt, beantwortet in den Modulen HeimAufG allein dieses Modul.

Zitate:
* **§ 20 HeimAufG:** „Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 21 HeimAufG:** „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **§ 22 Abs 1 HeimAufG:** „Dieses Bundesgesetz tritt mit 1. Juli 2005 in Kraft.“ **Abs 2 Satz 1:** „Die §§ 4, 5, 7, 8, 9, 12, 13, 14, 15, 16, 17, 17a, 19 und 19a in der Fassung des Bundesgesetzes BGBl. I Nr. 18/2010 treten mit 1. Juli 2010 in Kraft.“
  **Abs 2 Satz 3:** „Die §§ 17 Abs. 3 und 17a zweiter Fall in der Fassung des Bundesgesetzes BGBl. I Nr. 18/2010 sind anzuwenden, wenn das Gericht den Beschluss, die Freiheitsbeschränkung für unzulässig zu erklären, nach dem 30. Juni 2010 fasst.“
  **Abs 3 Satz 1 und 2:** „Die §§ 2, 3, 5, 8, 9 und 11 in der Fassung des 2. Erwachsenenschutz-Gesetzes, BGBl. I Nr. 59/2017 (2. ErwSchG), treten mit 1. Juli 2018 in Kraft. Die §§ 2, 3, 5, 8 und 9 in der Fassung des 2. ErwSchG sind auf Freiheitsbeschränkungen anzuwenden, die nach dem 30. Juni 2018 vorgenommen werden oder am 1. Juli 2018 noch andauern; diese Bestimmungen sind nicht auf Freiheitsbeschränkungen anzuwenden, die bereits davor vorgenommen und beendet wurden.“
  **Abs 4:** „Die § 12 Abs. 3, § 14 Abs. 4, § 17 Abs. 2 und § 19a Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2023 treten mit 14. Juli 2023 in Kraft.“
* **§ 23 Abs 1 HeimAufG:** „Die Bestimmungen dieses Bundesgesetzes sind auch auf Freiheitsbeschränkungen anzuwenden, die vor seinem In-Kraft-Treten vorgenommen worden sind und weiterhin andauern.“
  **Abs 2:** „Sofern ein Verein keinen Bewohnervertreter namhaft macht, hat der Vorsteher des Bezirksgerichts für die in seinem Sprengel gelegenen Einrichtungen geeignete und dazu bereite Personen zu Bewohnervertretern zu bestellen. Diesen Personen kommen die Rechte und Pflichten des Vereins und des Bewohnervertreters zu. Der Vorsteher des Bezirksgerichts hat die Namen und Adressen dieser Personen in der Ediktsdatei kundzumachen.“
  **Abs 3:** „Ein nach Abs. 2 bestellter Bewohnervertreter hat Anspruch auf Ersatz der Reise- und Aufenthaltskosten sowie der notwendigen Barauslagen und auf Abgeltung des Zeitaufwands in der in § 18 Abs. 1 des Gebührenanspruchsgesetzes 1975, BGBl. Nr. 136, angeführten Höhe. Über den Gebührenanspruch entscheidet der Vorsteher des Bezirksgerichts. Die Beträge sind am Ende jedes Kalendervierteljahres auszuzahlen.“
* **§ 25 HeimAufG:** „Mit der Vollziehung dieses Bundesgesetzes sind hinsichtlich der §§ 1 bis 7 und des § 23 Abs. 1, soweit diese Bestimmung sich auf die §§ 1 bis 7 bezieht, der Bundesminister für Gesundheit und Frauen, hinsichtlich der übrigen Bestimmungen der Bundesminister für Justiz betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `HeimAufG` (Justiz, nur Rechtssätze) am 24. Dezember 2026: 61 Treffer, keiner mit § 20, § 21, § 22, § 23 oder § 25 in der Normzeile. Volltext der Entscheidungen: Suche nach der Wortfolge § 23 HeimAufG ohne Treffer. VwGH und VfGH (Rechtssätze zur Norm): je 0 Treffer.

## Befunde

* **Ein Gesetz, fünf Stichtage (`heimaufg_nach23_grenzen`, `heimaufg_fassung2018_grenzen`):** 1. Juli 2005 (Inkrafttreten), 1. Juli 2010, 26. April 2017 (§ 24 Abs 2 Satz 2), 1. Juli 2018 und 14. Juli 2023. Sie knüpfen an Verschiedenes an: an das Andauern der Beschränkung (§ 23 Abs 1, § 22 Abs 3), an den Tag, an dem sie vorgenommen wird (§ 22 Abs 2 Satz 2), an den Tag des Beschlusses (§ 22 Abs 2 Satz 3), an den Tag, an dem das Verfahren bei Gericht anhängig wird (§ 22 Abs 3 Satz 3), oder an den Tag der Handlung (§ 22 Abs 4).
* **§ 24 gilt in der heutigen Fassung seit dem 26. April 2017, nicht erst seit dem 1. Juli 2018:** Das RIS nennt für `NOR40192841` (§ 24 in der Fassung BGBl. I Nr. 59/2017) dieses Inkrafttreten; § 22 Abs 3 nennt § 24 nicht.

**Annahmen und Lesarten:** „weiterhin andauern“ wird so gelesen, dass die Beschränkung am Tag des Inkrafttretens noch besteht (endet sie an diesem Tag, ist sie erfasst). Für § 22 Abs 4 (Videoverhandlung) nennt das Gesetz keine Übergangsregel: das Modell stellt auf den Tag der Verhandlung ab (Lesart, weil es Verfahrenshandlungen regelt).
Für die §§ 12, 13, 15, 16, 19 und 19a in der Fassung 2010 ordnet § 22 Abs 2 außer dem Inkrafttreten nichts an.

## Nicht modelliert

* @nicht-modelliert 20003231/p20/t1: dynamische Verweisung auf die jeweils geltende Fassung; keine Rechtsfolge, die aus Eingaben zu berechnen wäre
* @nicht-modelliert 20003231/p21/t1: Sprachregel zu personenbezogenen Bezeichnungen
* @nicht-modelliert 20003231/p23/abs2/satz2: Gleichstellung der bestellten Personen mit Verein und Bewohnervertreter; ihre Befugnisse und Pflichten sind die der §§ 8 bis 10 (`HeimAufG.Vertretung`)
* @nicht-modelliert 20003231/p23/abs2/satz3: Kundmachungspflicht des Vorstehers ohne Voraussetzung über die Bestellung hinaus
* @nicht-modelliert 20003231/p23/abs3/satz2: Zuständigkeitsregel (der Vorsteher entscheidet über den Anspruch)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20 bis 23 und 25 HeimAufG (Übergangsrecht, Notbestellung und Gebühren der Bewohnervertreter, Vollziehung) | `heimaufg_nach23_grenzen`, `heimaufg_fassung2018_grenzen`, `heimaufg_quartalsende_grenzen`

namespace AustrianLawLean.HeimAufG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten des HeimAufG (§ 22 Abs 1). -/
def inkrafttreten : Datum := ⟨2005, 7, 1⟩

/-- Inkrafttreten der Fassung BGBl. I Nr. 18/2010 (§ 22 Abs 2). -/
def novelle2010 : Datum := ⟨2010, 7, 1⟩

/-- Seit diesem Tag lautet § 24 wie heute (Organisationsverschulden, BGBl. I Nr. 59/2017; RIS-Inkrafttreten von `NOR40192841`). -/
def paragraf24Neu : Datum := ⟨2017, 4, 26⟩

/-- Inkrafttreten der §§ 2, 3, 5, 8, 9 und 11 in der Fassung des 2. ErwSchG (§ 22 Abs 3). -/
def novelle2018 : Datum := ⟨2018, 7, 1⟩

/-- Inkrafttreten der Fassung BGBl. I Nr. 77/2023 (§ 22 Abs 4). -/
def novelle2023 : Datum := ⟨2023, 7, 14⟩

/-- Die Antwort nach § 23 Abs 1. -/
inductive Anwendbar where
  /-- Die Bestimmungen sind anzuwenden. -/
  | anwendbar
  /-- Die Beschränkung war vor dem Inkrafttreten beendet: § 23 Abs 1 erfasst sie nicht. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- **§ 23 Abs 1, § 22 Abs 1:** Ist das Gesetz auf die Beschränkung anzuwenden? `beendet = none` heißt: sie dauert noch an. Ab dem Inkrafttreten vorgenommene fallen unter § 22 Abs 1, frühere nur, wenn sie noch andauern.
    * @key 20003231/p23/abs1
    * @key 20003231/p22/abs1/satz1 -/
def nach23 (vorgenommen : Datum) (beendet : Option Datum) : Anwendbar :=
  if vorgenommen.lt inkrafttreten then
    match beendet with
    | none => .anwendbar
    | some e => if e.lt inkrafttreten then .nichtAnwendbar else .anwendbar
  else .anwendbar

/-- **§ 22 Abs 3 Satz 2:** Gelten die §§ 2, 3, 5, 8 und 9 in der Fassung des 2. ErwSchG für diese Beschränkung? Ja, wenn sie nach dem 30. Juni 2018 vorgenommen wird oder am 1. Juli 2018 noch andauert.
    * @key 20003231/p22/abs3/satz1
    * @key 20003231/p22/abs3/satz2 -/
def fassung2018 (vorgenommen : Datum) (beendet : Option Datum) : Bool :=
  if vorgenommen.lt novelle2018 then
    match beendet with
    | none => true
    | some e => !e.lt novelle2018
  else true

/-- **§ 22 Abs 2 Satz 3:** Gelten § 17 Abs 3 und § 17a zweiter Fall in der Fassung 2010? Maßgebend ist der Tag, an dem das Gericht die Freiheitsbeschränkung für unzulässig erklärt (nach dem 30. Juni 2010).
    * @key 20003231/p22/abs2/satz3 -/
def neuerUnzulaessigBeschluss (beschluss : Datum) : Bool := !beschluss.lt novelle2010

/-- **§ 22 Abs 2 Satz 2:** Gelten § 5 Abs 1 und 2 in der Fassung 2010 für eine Beschränkung, die am Tag `vorgenommen` vorgenommen wurde? Nur für nach dem 30. Juni 2010 vorgenommene; frühere, auch noch andauernde, nicht.
    * @key 20003231/p22/abs2/satz2 -/
def anordnungsregel2010 (vorgenommen : Datum) : Bool := !vorgenommen.lt novelle2010

/-- **§ 22 Abs 3 Satz 3:** Gilt § 11 in der Fassung des 2. ErwSchG? Wenn das Verfahren nach dem 30. Juni 2018 bei Gericht anhängig wird (maßgebend ist der Tag, an dem es anhängig wird, nicht der Beginn der Beschränkung).
    * @key 20003231/p22/abs3/satz3 -/
def paragraf11Neu (anhaengigAm : Datum) : Bool := !anhaengigAm.lt novelle2018

/-- **§ 22 Abs 2 Satz 1:** Gilt am Tag die Fassung 2010 der in Satz 1 genannten Paragraphen?
    * @key 20003231/p22/abs2/satz1 -/
def ab2010 (tag : Datum) : Bool := !tag.lt novelle2010

/-- **§ 22 Abs 4:** Gilt am Tag die Fassung 2023 (§ 12 Abs 3, § 14 Abs 4, § 17 Abs 2, § 19a Abs 2)?
    * @key 20003231/p22/abs4 -/
def ab2023 (tag : Datum) : Bool := !tag.lt novelle2023

/-- Grenztage des § 23 Abs 1: Eine am 30. Juni 2005 vorgenommene, noch andauernde Beschränkung ist erfasst, ebenso eine, die am 1. Juli 2005 endet; endet sie am 30. Juni 2005, nicht. -/
theorem heimaufg_nach23_grenzen :
    nach23 ⟨2005, 6, 30⟩ none = .anwendbar ∧ nach23 ⟨2005, 6, 30⟩ (some ⟨2005, 7, 1⟩) = .anwendbar ∧
    nach23 ⟨2005, 6, 30⟩ (some ⟨2005, 6, 30⟩) = .nichtAnwendbar ∧ nach23 ⟨1998, 3, 2⟩ (some ⟨2004, 1, 5⟩) = .nichtAnwendbar ∧
    nach23 ⟨2005, 7, 1⟩ (some ⟨2005, 7, 1⟩) = .anwendbar := by decide

/-- Grenztage des § 22 Abs 3: Vorgenommen am 30. Juni 2018 und beendet am selben Tag: alte Fassung; am 1. Juli 2018 noch andauernd oder ab 1. Juli vorgenommen: neue. -/
theorem heimaufg_fassung2018_grenzen :
    fassung2018 ⟨2018, 6, 30⟩ (some ⟨2018, 6, 30⟩) = false ∧ fassung2018 ⟨2018, 6, 30⟩ (some ⟨2018, 7, 1⟩) = true ∧
    fassung2018 ⟨2018, 6, 30⟩ none = true ∧ fassung2018 ⟨2018, 7, 1⟩ (some ⟨2018, 7, 1⟩) = true := by decide

/-- Grenztage der Novellen 2010 (Beschlusstag) und 2023 (Tag der Verhandlung), beidseitig. -/
theorem heimaufg_novellen_grenzen :
    neuerUnzulaessigBeschluss ⟨2010, 6, 30⟩ = false ∧ neuerUnzulaessigBeschluss ⟨2010, 7, 1⟩ = true ∧
    ab2010 ⟨2010, 6, 30⟩ = false ∧ ab2010 ⟨2010, 7, 1⟩ = true ∧
    anordnungsregel2010 ⟨2010, 6, 30⟩ = false ∧ anordnungsregel2010 ⟨2010, 7, 1⟩ = true ∧
    paragraf11Neu ⟨2018, 6, 30⟩ = false ∧ paragraf11Neu ⟨2018, 7, 1⟩ = true ∧
    ab2023 ⟨2023, 7, 13⟩ = false ∧ ab2023 ⟨2023, 7, 14⟩ = true := by decide

/-- Der Stichtag des § 24 Abs 2 Satz 2 ist der 26. April 2017: der Vortag liegt davor, der Tag selbst nicht. -/
theorem heimaufg_paragraf24_stichtag :
    Datum.lt ⟨2017, 4, 25⟩ paragraf24Neu = true ∧ Datum.lt ⟨2017, 4, 26⟩ paragraf24Neu = false ∧
    Datum.lt paragraf24Neu ⟨2017, 4, 26⟩ = false := by decide

/-! ## Notbestellung und Gebühren (§ 23 Abs 2 und 3) -/

/-- Die Antwort zur Notbestellung. -/
inductive Notbestellung where
  /-- Der Vorsteher des Bezirksgerichts hat zu bestellen. -/
  | zuBestellen
  /-- Die Voraussetzungen fehlen: Der Verein macht namhaft, oder die Person ist nicht geeignet oder nicht bereit. -/
  | nicht
  /-- Die Eignung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 23 Abs 2 Satz 1:** Macht der Verein keinen Bewohnervertreter namhaft, hat der Vorsteher geeignete und dazu bereite Personen zu bestellen. `geeignet` ist eine Wertung.
    * @key 20003231/p23/abs2/satz1 -/
def notbestellung (vereinMachtNamhaft bereit : Bool) (geeignet : Wertung) : Notbestellung :=
  if vereinMachtNamhaft = true then .nicht
  else if bereit = false then .nicht
  else match geeignet with
    | .ja => .zuBestellen
    | .nein => .nicht
    | .offen => .offen

/-- Der Anspruch auf Ersatz und Abgeltung. -/
inductive Gebuehr where
  /-- Anspruch in Cent. -/
  | anspruch (cent : Nat)
  /-- Ob die Barauslagen notwendig waren, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 23 Abs 3 Satz 1:** Der Anspruch des nach Abs 2 bestellten Bewohnervertreters in Cent: Reise- und Aufenthaltskosten, die Barauslagen, soweit notwendig (Wertung), und der Zeitaufwand (in der Höhe des § 18 Abs 1 GebAG, die der Text nicht nennt). Ohne Bestellung nach Abs 2 gibt diese Bestimmung nichts (`none`).
    * @key 20003231/p23/abs3/satz1 -/
def gebuehr (bestelltNachAbs2 : Bool) (reiseUndAufenthalt barauslagen : Nat) (barauslagenNotwendig : Wertung) (zeitaufwand : Nat) : Option Gebuehr :=
  if bestelltNachAbs2 = false then none else
  some (match barauslagenNotwendig with
    | .ja => .anspruch (reiseUndAufenthalt + barauslagen + zeitaufwand)
    | .nein => .anspruch (reiseUndAufenthalt + zeitaufwand)
    | .offen => if barauslagen = 0 then .anspruch (reiseUndAufenthalt + zeitaufwand) else .offen)

/-- **§ 23 Abs 3 Satz 3:** Der letzte Tag des Kalendervierteljahres, an dessen Ende die Beträge auszuzahlen sind. Keine Verschiebung bei freiem Tag (Lesart: das Ende des Vierteljahres ist kein Fristende für eine Handlung des Berechtigten).
    * @key 20003231/p23/abs3/satz3 -/
def quartalsende (tag : Datum) : Datum :=
  if tag.monat ≤ 3 then ⟨tag.jahr, 3, 31⟩
  else if tag.monat ≤ 6 then ⟨tag.jahr, 6, 30⟩
  else if tag.monat ≤ 9 then ⟨tag.jahr, 9, 30⟩
  else ⟨tag.jahr, 12, 31⟩

/-- Die Notbestellung braucht alle drei Voraussetzungen (ausgewiesen: entfaltet `notbestellung`). -/
theorem heimaufg_notbestellung_beispiele :
    notbestellung false true .ja = .zuBestellen ∧ notbestellung true true .ja = .nicht ∧
    notbestellung false false .ja = .nicht ∧ notbestellung false true .nein = .nicht ∧
    notbestellung false true .offen = .offen ∧ notbestellung true false .offen = .nicht := by decide

/-- Gebühren: Barauslagen nur, soweit notwendig; ohne Bestellung nichts. -/
theorem heimaufg_gebuehr_beispiele :
    gebuehr true 1200 300 .ja 5000 = some (.anspruch 6500) ∧ gebuehr true 1200 300 .nein 5000 = some (.anspruch 6200) ∧
    gebuehr true 1200 300 .offen 5000 = some .offen ∧ gebuehr true 1200 0 .offen 5000 = some (.anspruch 6200) ∧
    gebuehr false 1200 300 .ja 5000 = none := by decide

/-- Vierteljahresgrenzen beidseitig. -/
theorem heimaufg_quartalsende_grenzen :
    quartalsende ⟨2026, 3, 31⟩ = ⟨2026, 3, 31⟩ ∧ quartalsende ⟨2026, 4, 1⟩ = ⟨2026, 6, 30⟩ ∧
    quartalsende ⟨2026, 6, 30⟩ = ⟨2026, 6, 30⟩ ∧ quartalsende ⟨2026, 7, 1⟩ = ⟨2026, 9, 30⟩ ∧
    quartalsende ⟨2026, 9, 30⟩ = ⟨2026, 9, 30⟩ ∧ quartalsende ⟨2026, 10, 1⟩ = ⟨2026, 12, 31⟩ := by decide

/-! ## Vollziehung (§ 25) -/

/-- Zuständiger Bundesminister nach § 25. -/
inductive Ressort where
  /-- Gesundheit und Frauen. -/
  | gesundheitUndFrauen
  /-- Justiz. -/
  | justiz
  deriving DecidableEq, Repr

/-- Die Bestimmung, deren Vollziehung gefragt ist. -/
inductive Bestimmung where
  /-- Ein Paragraph mit seiner Nummer. -/
  | paragraf (nummer : Nat)
  /-- § 23 Abs 1; `bezug1bis7`: soweit er sich auf die §§ 1 bis 7 bezieht. -/
  | p23abs1 (bezug1bis7 : Bool)
  deriving DecidableEq, Repr

/-- **§ 25:** Wer vollzieht? §§ 1 bis 7 und § 23 Abs 1, soweit er sich auf diese bezieht: Gesundheit und Frauen; alles Übrige: Justiz.
    * @key 20003231/p25/t1 -/
def vollziehung : Bestimmung → Ressort
  | .paragraf n => if 1 ≤ n ∧ n ≤ 7 then .gesundheitUndFrauen else .justiz
  | .p23abs1 b => if b then .gesundheitUndFrauen else .justiz

/-- Grenzen der Ressortverteilung (§§ 7 und 8, § 23 Abs 1 nach seinem Bezug). -/
theorem heimaufg_vollziehung_grenzen :
    vollziehung (.paragraf 0) = .justiz ∧ vollziehung (.paragraf 1) = .gesundheitUndFrauen ∧ vollziehung (.paragraf 7) = .gesundheitUndFrauen ∧
    vollziehung (.paragraf 8) = .justiz ∧ vollziehung (.p23abs1 true) = .gesundheitUndFrauen ∧ vollziehung (.p23abs1 false) = .justiz := by decide

end AustrianLawLean.HeimAufG.Geltung
