import AustrianLawLean.Ortsbild.Anzeige

/-!
# Salzburger Ortsbildschutzgesetz 1999: Ankündigungen, Ankündigungsanlagen, Antennenmasten, Schutzgebiet

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000004, abgerufen am 16. Dezember 2026. § 4 (`LSB40000186`), § 5
(`LSB40000187`), § 6 (`LSB40000188`), § 7 (`LSB40000189`), § 9 (`LSB40009891`), § 10 (`LSB40010705`), § 11
(`LSB40029691`), § 12 (`LSB40029692`), § 15 (`LSB40000197`).

Fassung: RIS, Landesrecht Salzburg, Ortsbildschutz-Befreiungsverordnung, LGBl Nr 11/2000, Gesetzesnummer 20000036, abgerufen am
23. Dezember 2026. § 1 (`LSB40000898`).

Zitate:
* **§ 4 Abs 1:** „Die Anbringung jeder Art von privaten, im Ortsbild in Erscheinung tretenden Ankündigungen zu Reklamezwecken
  sowie die nicht nur geringfügige Änderung solcher Ankündigungen ist der Behörde vorher anzuzeigen.“
* **§ 5 Abs 1:** „Die Anbringung der Ankündigung oder deren Änderung ist zu untersagen, wenn sie das Ortsbild stören oder
  verunstalten würde. Erfolgt eine solche Untersagung nicht innerhalb einer Frist von zwei Monaten nach Einlangen der
  vollständigen Anzeige bei der Behörde, ist der Einschreiter zur Anbringung der Ankündigung berechtigt. Das Gleiche gilt,
  wenn dem Vorhaben vor Ablauf der Frist von der Gemeinde ausdrücklich zugestimmt wird. Ortsübliche Ankündigungen von
  Veranstaltungen mit überwiegend örtlicher Bedeutung“ […] „dürfen bereits ab der Erstattung der Anzeige angebracht werden.“
* **§ 6 Abs 1 und 3:** „Die Errichtung und die nicht nur geringfügige Änderung von Anlagen, die für die Anbringung wechselnder
  Ankündigungen gemäß § 4 Abs. 1 bestimmt sind“ […] „bedarf einer Bewilligung.“ „Die Bewilligung ist zu erteilen, wenn
  durch die Ankündigungsanlage unter Berücksichtigung der darauf vorzunehmenden Ankündigungen das Ortsbild weder gestört noch
  verunstaltet wird.“
* **§ 7 Abs 1:** Die Berechtigung gilt für die begehrte Zeitdauer, „bei Ankündigung eines bestimmten Ereignisses (Veranstaltung
  udgl) aber bis zu diesem, höchstens jedoch für fünf Jahre ab dem Ablauf der Untersagungsfrist bzw der Erteilung der
  Bewilligung.“
* **Ortsbildschutz-Befreiungsverordnung § 1** (nach § 9 Abs 2): „Die Anzeigepflicht gemäß § 4 und die Bewilligungspflicht gemäß
  § 6 des Salzburger Ortsbildschutzgesetzes 1999 gelten nicht für: 1. ortsübliche Ankündigungen von Veranstaltungen mit
  überwiegend örtlicher Bedeutung“ […] „die an Objekten, in denen die Veranstaltungen stattfinden, angebracht werden; 2.
  Ankündigungen gemäß Z 1 auf frei stehenden Plakatständern mit einer Plakatierfläche bis zu 130 x 100 cm; 3. Anpreisungen
  eigener Waren im unmittelbaren Bereich der Geschäfts- und Betriebsstätte während der Öffnungszeit, die mit dem Bau in keine
  feste Verbindung gebracht werden und eine Größe von 80 x 60 cm nicht übersteigen, höchstens jedoch zwei je Geschäfts- oder
  Betriebsstätte.“
* **§ 10 Abs 1 lit a:** „im Bauland in den Widmungsarten Gewerbegebiete, Industriegebiete, Gebiete für Handelsgroßbetriebe oder
  Sonderflächen für solche Anlagen“ […] „außerhalb eines Abstandes von 50 m zu anderen als den vorstehend genannten
  Widmungsarten;“ **lit b:** „im Grünland“ […] „oder auf Verkehrsflächen“ […] „außerhalb eines Abstandes von 300 m zu anderen
  als den in lit. a genannten Widmungsarten.“ „Liegen die Voraussetzungen nach lit. a oder b nicht vor, ist eine
  Einzelbewilligung nach Abs. 2 erforderlich.“
* **§ 11 Abs 1:** „Sie gelten nicht im Gebiet der Stadt Salzburg.“
* **§ 12 Abs 2:** „Diese Bewilligung darf unbeschadet der sonstigen dafür geltenden Vorschriften nur erteilt werden, wenn die
  beabsichtigte Maßnahme dem charakteristischen Gepräge des geschützten Ortsbildes nicht abträglich und ihre vollständige
  Ausführung sichergestellt ist.“
* **§ 15 Abs 4:** „Die Anbringung sowie die nicht nur geringfügige Änderung von Ankündigungen gemäß § 4 im Ortsbildschutzgebiet
  bedarf einer behördlichen Bewilligung. Im Übrigen gelten dafür die Bestimmungen des 3. Abschnittes mit der Maßgabe
  sinngemäß“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* Ob die Ausnahmen des § 9 Abs 1 und der Befreiungsverordnung auch die Bewilligung nach § 15 Abs 4 im Ortsbildschutzgebiet entfallen lassen, sagt der Text
  nicht eindeutig (§ 9 nennt „die Anzeigepflicht gemäß § 4 bzw die Bewilligungspflicht gemäß § 6“); im Modell `offen`.
* „außerhalb eines Abstandes von 50 m“: mehr als 50 m genügt; genau 50 m ist offen.

## Rechtsprechung

Abgefragt am 22. 12. 2026 mit den RIS-Normbezeichnungen: `OrtsbildschutzG Slbg 1999` bei `Vwgh` 14, `Lvwg` 3, `Vfgh` 0 Treffer;
Vorgängergesetz `OrtsbildschutzG Slbg 1975` bei `Vwgh` 49 Treffer.

* VwGH 20. 12. 2021, Ra 2018/06/0055, ECLI:AT:VWGH:2021:RA2018060055.L01: Eine baurechtliche Bewilligung, die von einer nicht
  zuständigen Behörde erteilt wurde, obwohl keine Baubewilligungspflicht bestand, umgeht oder ersetzt die Anzeigepflicht nach
  § 4 nicht (zu § 9 Abs 1 Z 5; der Satz `erteilte_bewilligung_ohne_pflicht_ersetzt_nicht` folgt schon aus dem Wortlaut).
* VwGH 23. 12. 2020, Ra 2018/06/0254, ECLI:AT:VWGH:2020:RA2018060254.L01: § 4 Abs 1 erfasst jede Art von privaten
  Ankündigungen, die im Ortsbild in Erscheinung treten; zur Störung ist auf die konkrete Werbetafel im Gesamteindruck
  abzustellen (dieselbe Entscheidung).
* VwGH 31. 5. 2012, 2010/06/0203: Für die Ankündigungsanlage nach § 6 kommt es nicht auf Größe oder Ausgestaltung an, sondern
  darauf, dass sie für wechselnde Ankündigungen bestimmt ist.

## Befunde

* **Die Baubewilligung ersetzt die Anzeige nur, wenn sie nötig war** (ausgewiesen, `erteilte_bewilligung_ohne_pflicht_ersetzt_nicht`):
  § 9 Abs 1 Z 5 verlangt die Bewilligungspflicht; dass eine nicht zuständige Behörde dennoch bewilligt hat, hilft nach Ra
  2018/06/0055 nicht.
* **Höchstens fünf Jahre** (ausgewiesen, `berechtigung_hoechstens_fuenf_jahre`): Gleich, was begehrt wird und wann das Ereignis stattfindet.
* **Mehr Abstand schadet bei Antennenmasten nie (`mehr_abstand_schadet_nie`).**

## Nicht modelliert

* §§ 1 und 2 (Ziele und Begriffsbestimmungen): die Einordnung als Ankündigung oder Anlage ist eine Eingabe.
* § 3 (grobe Beeinträchtigungen), § 7 Abs 2 (Verlängerung), § 8 (Entfernung), § 10 Abs 2 und 3 (Einzelbewilligung,
  Kundmachung, drei Jahre Bauzeit), § 12 Abs 1 und 3 (Erhaltungspflicht), § 13, § 14, § 16 bis § 28 (Besichtigung, Kommission,
  Förderung), § 29 bis § 35 (Ensembleschutz in der Stadt Salzburg).
* § 9 Abs 2: Die Ausnahmen der Befreiungsverordnung sind eine Eingabe (`befreiungsverordnung`); ihre Merkmale (Ortsüblichkeit,
  Maße, Zahl) prüft der Aufrufer. § 39 Abs 8: § 9 alter Fassung galt nur bis zum Inkrafttreten einer solchen Verordnung.
* Die Eingaben Ortsbildschutzgebiet und Altstadt-Ausnahme zugleich sind unmöglich (§ 11 Abs 1) und werden nicht abgefangen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7, 9, 10, 11, 12, 15 Salzburger Ortsbildschutzgesetz 1999 | `berechtigung_hoechstens_fuenf_jahre`, `mehr_abstand_schadet_nie`

namespace AustrianLawLean.SbgOBG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Ortsbild.Anzeige

/-- Die Ankündigung oder Anlage: Tatsachen zu den Ausnahmen des § 9 Abs 1. -/
structure Sachverhalt where
  /-- Ankündigungsanlage für wechselnde Ankündigungen (§ 6) oder einzelne Ankündigung (§ 4). -/
  anlage : Bool
  /-- Änderung, die die Auswirkung auf das Ortsbild nicht ändert (§ 4 Abs 1 Satz 2). -/
  geringfuegigeAenderung : Bool
  /-- § 15 Abs 4: im Ortsbildschutzgebiet (das nie in der Stadt Salzburg liegt, § 11 Abs 1). -/
  imOrtsbildschutzgebiet : Bool
  /-- § 9 Abs 1 Z 1: auf bewilligter Ankündigungsanlage während der Berechtigungsdauer. -/
  aufBewilligterAnlage : Bool
  /-- § 9 Abs 1 Z 2: Bezeichnung der Geschäfts- oder Betriebsstätte am Standort. -/
  geschaeftsbezeichnung : Bool
  uebliches : Bool
  gebraeuchlicheForm : Bool
  steckschild : Bool
  /-- § 9 Abs 1 Z 3: übliche Werbung in Auslagen, Schaufenstern, Vitrinen. -/
  auslagenwerbung : Bool
  /-- § 9 Abs 1 Z 4: Wahlwerbung zu Wahlzeiten, Volksbegehren, Volksabstimmung, Volksbefragung. -/
  wahlOderDirekteDemokratie : Bool
  /-- § 9 Abs 1 Z 5: baubewilligungspflichtig. -/
  baubewilligungspflichtig : Bool
  /-- Ob eine baurechtliche Bewilligung tatsächlich erteilt wurde (unerheblich, Ra 2018/06/0055). -/
  baurechtlichBewilligt : Bool
  /-- § 9 Abs 1 Z 6: im Altstadt-Schutzgebiet nicht baubewilligungspflichtig. -/
  altstadtNichtBaupflichtig : Bool
  /-- § 9 Abs 2 mit § 1 der Ortsbildschutz-Befreiungsverordnung: eine der drei dort genannten Arten (ortsübliche
  Veranstaltungsankündigung am Veranstaltungsobjekt; eine solche auf freistehendem Plakatständer bis 130 x 100 cm; Anpreisung
  eigener Waren an der Geschäftsstätte während der Öffnungszeit, bis 80 x 60 cm, höchstens zwei). -/
  befreiungsverordnung : Bool
  deriving DecidableEq, Repr

/-- Verfahren. -/
inductive Verfahren where
  | anzeige
  | bewilligung
  /-- § 9 Abs 1 Z 5: die Belange werden im Bauverfahren wahrgenommen. -/
  | imBauverfahren
  | keines
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Z 2: die übliche Bezeichnung am Standort. -/
def uebliche_bezeichnung (s : Sachverhalt) : Bool :=
  s.geschaeftsbezeichnung && s.uebliches && s.gebraeuchlicheForm && !s.steckschild

/-- § 9 Abs 1: Ausnahme außer Z 5, und die Ausnahmen durch Verordnung (§ 9 Abs 2). Z 1 bis 4 und 6 betreffen Ankündigungen, nicht
Anlagen; die Verordnung befreit von der Anzeige- und von der Bewilligungspflicht. -/
def ausgenommen (s : Sachverhalt) : Bool :=
  s.befreiungsverordnung ||
  !s.anlage && (s.aufBewilligterAnlage || uebliche_bezeichnung s || s.auslagenwerbung || s.wahlOderDirekteDemokratie ||
    s.altstadtNichtBaupflichtig)

/-- §§ 4, 6, 9, 15 Abs 4: Welches Verfahren? -/
def verfahren (s : Sachverhalt) : Verfahren :=
  if s.geringfuegigeAenderung then .keines
  else if s.baubewilligungspflichtig then (if s.imOrtsbildschutzgebiet then .offen else .imBauverfahren)
  else if ausgenommen s then (if s.imOrtsbildschutzgebiet then .offen else .keines)
  else if s.anlage || s.imOrtsbildschutzgebiet then .bewilligung
  else .anzeige

/-- Ausgewiesen (folgt aus dem Wortlaut des § 9 Abs 1 Z 5; der Rechtssatz Ra 2018/06/0055 betrifft die Bewilligung einer nicht
zuständigen Behörde). Ob eine baurechtliche Bewilligung erteilt wurde, ändert das Ergebnis nicht; § 9 Abs 1 Z 5 verlangt die
Bewilligungs*pflicht*. -/
theorem erteilte_bewilligung_ohne_pflicht_ersetzt_nicht (s : Sachverhalt) (b : Bool) :
    verfahren { s with baurechtlichBewilligt := b } = verfahren s := rfl

/-- § 15 Abs 4: Bewilligung im Ortsbildschutzgebiet (auch für Ankündigungsanlagen): Nach der Maßgabe des Gesetzes „nur erteilt werden darf, wenn“ das
geschützte Ortsbild weder beeinträchtigt noch seine Wahrnehmbarkeit erheblich vermindert wird. Das ist eine notwendige
Bedingung: `nein`, wenn eine Beeinträchtigung feststeht, sonst `offen`. -/
def bewilligenImSchutzgebiet (beeintraechtigt wahrnehmbarkeitVermindert : Wertung) : Wertung :=
  if Wertung.oder beeintraechtigt wahrnehmbarkeitVermindert = .ja then .nein else .offen

/-- § 5 Abs 1 erster Satz: Untersagt wird, was das Ortsbild stören oder verunstalten würde; außer im Ensembleschutzgebiet der
Stadt Salzburg, wo § 34 Abs 2 einen strengeren Maßstab setzt (nicht modelliert). -/
def zuUntersagen (stoert verunstaltet : Wertung) : Wertung := Wertung.oder stoert verunstaltet

/-- § 6 Abs 3, außerhalb des Ortsbildschutzgebiets (dort `bewilligenImSchutzgebiet`) und außerhalb des Ensembleschutzgebiets (§ 34 Abs 2): Die Bewilligung einer Anlage ist zu
erteilen, wenn sie das Ortsbild weder stört noch verunstaltet. -/
def anlageBewilligen (stoert verunstaltet : Wertung) : Wertung := Wertung.nicht (zuUntersagen stoert verunstaltet)

/-- § 5 Abs 1: Darf eine anzeigepflichtige Ankündigung am Tag `heute` angebracht werden? `eingang`: Einlangen der vollständigen
Anzeige; zwei Monate (§ 32 Abs 2 AVG, Lesart zum Fristende in `Ortsbild.Anzeige`); `zugestimmtAm`: ausdrückliche Zustimmung der
Gemeinde vor Fristablauf. `imSchutzgebiet`: `none` außerhalb eines Ortsbildschutzgebiets; im Gebiet berechtigt das Schweigen
nicht (§ 15 Abs 4), und `some w` sagt, ob eine Bewilligung erteilt ist oder eine Ausnahme des § 9 greift (`offen`, wo
`verfahren` offen bleibt). Die Untersagungsgründe im Ensembleschutzgebiet (§ 34 Abs 2) sind nicht modelliert. Ortsübliche Veranstaltungsankündigungen dürfen
schon ab der Anzeige angebracht werden; wird eine solche untersagt, ist offen. -/
def darfAnbringen (imSchutzgebiet : Option Wertung) (eingang : Datum) (untersagtAm zugestimmtAm : Option Datum)
    (ortsueblicheVeranstaltung : Bool) (heute : Datum) : Wertung :=
  match imSchutzgebiet with
  | some w => w
  | none =>
    if ortsueblicheVeranstaltung then
      (if heute.toTag < eingang.toTag then .nein else
        match untersagtAm with
        | none => .ja
        | some _ => .offen)
    else darfBeginnen (Datum.plusMonate eingang 2) true untersagtAm zugestimmtAm heute

/-- § 7 Abs 1: Letzter Tag der Berechtigung: die begehrte Dauer, bei einem Ereignis bis zu diesem, höchstens fünf Jahre ab dem
Ablauf der Untersagungsfrist (oder der Bewilligung, `beginn`). -/
def berechtigungBis (begehrtBis : Datum) (ereignis : Option Datum) (beginn : Datum) : Nat :=
  let hoechstens := min begehrtBis.toTag (Datum.plusJahre beginn 5).toTag
  match ereignis with
  | none => hoechstens
  | some e => min hoechstens e.toTag

/-- Ausgewiesen (folgt aus der Definition). **Höchstens fünf Jahre.** -/
theorem berechtigung_hoechstens_fuenf_jahre (b beginn : Datum) (e : Option Datum) :
    berechtigungBis b e beginn ≤ (Datum.plusJahre beginn 5).toTag := by
  cases e <;> simp only [berechtigungBis] <;> omega

/-- Widmung des Standorts eines freistehenden Antennentragmasts. -/
inductive Standort where
  /-- Gewerbe-, Industrie-, Handelsgroßbetriebsgebiete oder Sonderflächen für solche Anlagen (lit a, 50 m). -/
  | gewerbeAehnlich
  /-- Grünland oder Verkehrsfläche (lit b, 300 m). -/
  | gruenlandOderVerkehr
  | sonstiges
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Braucht der freistehende Antennentragmast eine Einzelbewilligung? `abstandCm`: Abstand zu anderen als den
genannten Widmungsarten; `bahnLuftFunkAutobahn`: Teil einer Eisenbahn- oder Luftverkehrsanlage, eines im öffentlichen Interesse betriebenen Funknetzes
oder auf Autobahnen. -/
def einzelbewilligungNoetig (ort : Standort) (abstandCm : Nat) (bahnLuftFunkAutobahn : Bool) : Wertung :=
  if bahnLuftFunkAutobahn then .nein
  else match ort with
    | .sonstiges => .ja
    | .gewerbeAehnlich => if 5000 < abstandCm then .nein else if abstandCm = 5000 then .offen else .ja
    | .gruenlandOderVerkehr => if 30000 < abstandCm then .nein else if abstandCm = 30000 then .offen else .ja

/-- **Mehr Abstand schadet nie:** Was bei einem Abstand ohne Einzelbewilligung geht, geht auch bei einem größeren. -/
theorem mehr_abstand_schadet_nie (ort : Standort) (a b : Nat) (x : Bool) (hab : a ≤ b)
    (h : einzelbewilligungNoetig ort a x = .nein) : einzelbewilligungNoetig ort b x = .nein := by
  cases x
  · cases ort <;> simp only [einzelbewilligungNoetig, Bool.false_eq_true, ↓reduceIte] at h ⊢
    · split at h
      · have : 5000 < b := by omega
        simp [this]
      · split at h <;> exact absurd h (by decide)
    · split at h
      · have : 30000 < b := by omega
        simp [this]
      · split at h <;> exact absurd h (by decide)
    · exact h
  · simp [einzelbewilligungNoetig]

/-- § 12 Abs 2: Bewilligung im Ortsbildschutzgebiet nur, wenn die Maßnahme dem Gepräge nicht abträglich ist und die vollständige
Ausführung sichergestellt ist („darf … nur erteilt werden, wenn“: notwendige Bedingungen, daher nie `ja`). -/
def bautenBewilligen (abtraeglich ausfuehrungSichergestellt : Wertung) : Wertung :=
  if Wertung.und (Wertung.nicht abtraeglich) ausfuehrungSichergestellt = .nein then .nein else .offen

/-- Muster: eine neue private Ankündigung außerhalb eines Schutzgebiets. -/
def musterPlakat : Sachverhalt :=
  { anlage := false, geringfuegigeAenderung := false, imOrtsbildschutzgebiet := false, aufBewilligterAnlage := false,
    geschaeftsbezeichnung := false, uebliches := false, gebraeuchlicheForm := false, steckschild := false,
    auslagenwerbung := false, wahlOderDirekteDemokratie := false, baubewilligungspflichtig := false,
    baurechtlichBewilligt := false, altstadtNichtBaupflichtig := false, befreiungsverordnung := false }

/-- Beispiele: je ein Fall für jeden Ausgang. -/
example : verfahren musterPlakat = .anzeige ∧
    verfahren { musterPlakat with anlage := true } = .bewilligung ∧
    verfahren { musterPlakat with imOrtsbildschutzgebiet := true } = .bewilligung ∧
    verfahren { musterPlakat with baubewilligungspflichtig := true } = .imBauverfahren ∧
    verfahren { musterPlakat with auslagenwerbung := true } = .keines ∧
    verfahren { musterPlakat with auslagenwerbung := true, imOrtsbildschutzgebiet := true } = .offen ∧
    verfahren { musterPlakat with auslagenwerbung := true, anlage := true } = .bewilligung ∧
    verfahren { musterPlakat with geschaeftsbezeichnung := true, uebliches := true, gebraeuchlicheForm := true } = .keines ∧
    verfahren { { musterPlakat with geschaeftsbezeichnung := true, uebliches := true } with
      gebraeuchlicheForm := true, steckschild := true } = .anzeige ∧
    verfahren { musterPlakat with befreiungsverordnung := true } = .keines ∧
    verfahren { musterPlakat with befreiungsverordnung := true, anlage := true } = .keines ∧
    verfahren { musterPlakat with befreiungsverordnung := true, imOrtsbildschutzgebiet := true } = .offen ∧
    verfahren { musterPlakat with baurechtlichBewilligt := true } = .anzeige := by decide

/-- Beispiele zu § 5: Anzeige am 4. Jänner 2027, Frist bis 4. März 2027 (Donnerstag): am 4. März noch nicht, am 5. März ja;
mit Zustimmung sofort; die Kirtagsankündigung ab der Anzeige. -/
example : darfAnbringen none ⟨2027, 1, 4⟩ none none false ⟨2027, 3, 4⟩ = .nein ∧
    darfAnbringen none ⟨2027, 1, 4⟩ none none false ⟨2027, 3, 5⟩ = .ja ∧
    darfAnbringen none ⟨2027, 1, 4⟩ none (some ⟨2027, 1, 5⟩) false ⟨2027, 1, 5⟩ = .ja ∧
    darfAnbringen none ⟨2027, 1, 4⟩ none (some ⟨2027, 1, 5⟩) false ⟨2027, 1, 4⟩ = .nein ∧
    darfAnbringen none ⟨2027, 1, 4⟩ none none true ⟨2027, 1, 4⟩ = .ja ∧
    darfAnbringen (some .nein) ⟨2027, 1, 4⟩ none none false ⟨2027, 3, 5⟩ = .nein ∧
    bewilligenImSchutzgebiet .nein .nein = .offen ∧ bewilligenImSchutzgebiet .nein .ja = .nein ∧
    bautenBewilligen .nein .ja = .offen ∧ bautenBewilligen .ja .ja = .nein ∧ bautenBewilligen .nein .nein = .nein ∧
    darfAnbringen none ⟨2027, 1, 4⟩ (some ⟨2027, 2, 1⟩) none false ⟨2027, 3, 5⟩ = .nein := by decide +kernel

/-- Ortsübliche Ankündigung mit Untersagung: offen; vor dem Einlangen der Anzeige: nein; bewilligt im Schutzgebiet: ja. -/
example : darfAnbringen none ⟨2027, 1, 4⟩ (some ⟨2027, 1, 6⟩) none true ⟨2027, 1, 7⟩ = .offen ∧
    darfAnbringen none ⟨2027, 1, 4⟩ none none true ⟨2027, 1, 3⟩ = .nein ∧
    darfAnbringen (some .ja) ⟨2027, 1, 4⟩ none none false ⟨2027, 1, 4⟩ = .ja := by decide +kernel

example : berechtigungBis ⟨2029, 1, 1⟩ none ⟨2027, 3, 4⟩ = (⟨2029, 1, 1⟩ : Datum).toTag ∧
    einzelbewilligungNoetig .gewerbeAehnlich 4999 false = .ja ∧
    einzelbewilligungNoetig .gruenlandOderVerkehr 30000 false = .offen ∧
    einzelbewilligungNoetig .gruenlandOderVerkehr 30001 false = .nein := by decide +kernel

/-- Beispiele zu § 7 und § 10. -/
example : berechtigungBis ⟨2040, 1, 1⟩ none ⟨2027, 3, 4⟩ = (⟨2032, 3, 4⟩ : Datum).toTag ∧
    berechtigungBis ⟨2040, 1, 1⟩ (some ⟨2027, 6, 1⟩) ⟨2027, 3, 4⟩ = (⟨2027, 6, 1⟩ : Datum).toTag ∧
    einzelbewilligungNoetig .gewerbeAehnlich 5100 false = .nein ∧
    einzelbewilligungNoetig .gewerbeAehnlich 5000 false = .offen ∧
    einzelbewilligungNoetig .gruenlandOderVerkehr 20000 false = .ja ∧
    einzelbewilligungNoetig .gruenlandOderVerkehr 20000 true = .nein ∧
    einzelbewilligungNoetig .sonstiges 100000 false = .ja := by decide +kernel

example : berechtigungBis ⟨2040, 1, 1⟩ none ⟨2027, 3, 4⟩ ≤ (Datum.plusJahre ⟨2027, 3, 4⟩ 5).toTag :=
  berechtigung_hoechstens_fuenf_jahre ⟨2040, 1, 1⟩ ⟨2027, 3, 4⟩ none

example : einzelbewilligungNoetig .gruenlandOderVerkehr 40000 false = .nein :=
  mehr_abstand_schadet_nie .gruenlandOderVerkehr 30100 40000 false (by omega) (by decide)

example : verfahren { musterPlakat with baurechtlichBewilligt := true } = verfahren musterPlakat :=
  erteilte_bewilligung_ohne_pflicht_ersetzt_nicht musterPlakat true

end AustrianLawLean.SbgOBG.Bewilligung
