import AustrianLawLean.Ortsbild.Anzeige

/-!
# Salzburger Ortsbildschutzgesetz 1999: Ankündigungen, Ankündigungsanlagen, Antennenmasten, Schutzgebiet

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000004, abgerufen am 16. Dezember 2026. § 4 (`LSB40000186`), § 5
(`LSB40000187`), § 6 (`LSB40000188`), § 7 (`LSB40000189`), § 9 (`LSB40009891`), § 10 (`LSB40010705`), § 11
(`LSB40029691`), § 12 (`LSB40029692`), § 15 (`LSB40000197`).

**Geltungsbeginn (`geltungsbeginn`, 1. August 2025):** die §§ 11 und 12 nach der Novelle LGBl Nr 78/2025 (kundgemacht am
30. Juli 2025) gelten seit diesem Tag, die übrigen verwendeten Fassungen seit früheren. Für einen Sachverhalt davor geben alle
Funktionen dieses Moduls und von `SbgOBG.Strafen` `none`; frühere Fassungen sind nicht modelliert.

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
* Die drei Arten in § 1 der Befreiungsverordnung sind Ankündigungen und Anpreisungen, die Verordnung nennt aber auch die
  Bewilligungspflicht des § 6, die nur Anlagen trifft. Bei Anlagen liest das Modell nur Z 2 (Plakatständer) als Befreiung; für
  Z 1 und Z 3 ist die Lage `offen`.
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
* § 9 Abs 2: Welche Ziffer der Befreiungsverordnung erfüllt ist, ist eine Eingabe (`befreiungsverordnung`); ihre Merkmale
  (Ortsüblichkeit, Maße, Zahl) prüft der Aufrufer. § 39 Abs 8: § 9 alter Fassung galt nur bis zum Inkrafttreten einer
  solchen Verordnung.
* Die Lage ist entweder ein Ortsbildschutzgebiet (nie in der Stadt Salzburg, § 11 Abs 1) oder ein Schutzgebiet nach dem
  Salzburger Altstadterhaltungsgesetz 1980 (in der Stadt Salzburg) oder keines.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7, 9, 10, 11, 12, 15 Salzburger Ortsbildschutzgesetz 1999 | `berechtigung_hoechstens_fuenf_jahre`, `mehr_abstand_schadet_nie`

namespace AustrianLawLean.SbgOBG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Ortsbild.Anzeige

/-- Ab diesem Tag gelten alle verwendeten Fassungen (§§ 11, 12 nach LGBl Nr 78/2025, siehe Modulkopf). -/
def geltungsbeginn : Datum := ⟨2025, 8, 1⟩

/-- Die Antwort, wenn der Sachverhalt am oder nach `geltungsbeginn` liegt, sonst `none` (nicht geregelt). -/
def geltend {α} (tag : Datum) (antwort : α) : Option α :=
  if tag.toTag < geltungsbeginn.toTag then none else some antwort

/-- Wo liegt der Standort? -/
inductive Lage where
  | sonst
  /-- Ortsbildschutzgebiet nach § 11 (nie in der Stadt Salzburg). -/
  | ortsbildschutzgebiet
  /-- Schutzgebiet nach dem Salzburger Altstadterhaltungsgesetz 1980 (Stadt Salzburg). -/
  | altstadtSchutzgebiet
  deriving DecidableEq, Repr

/-- Welche Ziffer des § 1 der Ortsbildschutz-Befreiungsverordnung erfüllt ist. -/
inductive BefreiungsZiffer where
  /-- Ortsübliche Veranstaltungsankündigung am Veranstaltungsobjekt. -/
  | z1
  /-- Eine solche auf freistehendem Plakatständer bis 130 x 100 cm. -/
  | z2
  /-- Anpreisung eigener Waren an der Geschäftsstätte während der Öffnungszeit, bis 80 x 60 cm, höchstens zwei. -/
  | z3
  deriving DecidableEq, Repr

/-- Die Ankündigung oder Anlage: Tatsachen zu den Ausnahmen des § 9 Abs 1. -/
structure Sachverhalt where
  /-- Ankündigungsanlage für wechselnde Ankündigungen (§ 6) oder einzelne Ankündigung (§ 4). -/
  anlage : Bool
  /-- Änderung, die die Auswirkung auf das Ortsbild nicht ändert (§ 4 Abs 1 Satz 2). -/
  geringfuegigeAenderung : Bool
  /-- § 9 Abs 1 Z 6 und § 15 Abs 4. -/
  lage : Lage
  /-- § 9 Abs 1 Z 1: auf bewilligter Ankündigungsanlage während der Berechtigungsdauer. -/
  aufBewilligterAnlage : Bool
  /-- § 9 Abs 1 Z 2: Bezeichnung der Geschäfts- oder Betriebsstätte am Standort. -/
  geschaeftsbezeichnung : Bool
  uebliches : Bool
  gebraeuchlicheForm : Bool
  steckschild : Bool
  /-- § 9 Abs 1 Z 3: übliche Werbung in Auslagen, Schaufenstern, Vitrinen. -/
  auslagenwerbung : Bool
  /-- § 9 Abs 1 Z 4: Wahlwerbung zu Wahlzeiten für Wahlen des Bundespräsidenten, zu den allgemeinen Vertretungskörpern, des
  Bürgermeisters oder zu den satzungsgebenden Organen der gesetzlichen beruflichen Vertretungen; Ankündigungen zu
  Volksbegehren, Volksabstimmung oder Volksbefragung während ihrer Vorbereitung und Durchführung. -/
  wahlOderDirekteDemokratie : Bool
  /-- § 9 Abs 1 Z 5: baubewilligungspflichtig. -/
  baubewilligungspflichtig : Bool
  /-- Ob eine baurechtliche Bewilligung tatsächlich erteilt wurde (unerheblich, Ra 2018/06/0055). -/
  baurechtlichBewilligt : Bool
  /-- § 9 Abs 2 mit § 1 der Ortsbildschutz-Befreiungsverordnung: die erfüllte Ziffer, `none`: keine. -/
  befreiungsverordnung : Option BefreiungsZiffer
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

/-- § 9 Abs 1 (außer Z 5) und § 9 Abs 2 mit der Verordnung: Ist die Ankündigung oder Anlage ausgenommen? Z 1 bis 4 und 6
betreffen Ankündigungen, nicht Anlagen; die Verordnung nennt auch die Bewilligungspflicht (Lesart zu Anlagen siehe
Modulkopf). Hilfsdefinition ohne Zeitprüfung. -/
def ausgenommen (s : Sachverhalt) : Wertung :=
  if !s.anlage && (s.aufBewilligterAnlage || uebliche_bezeichnung s || s.auslagenwerbung || s.wahlOderDirekteDemokratie ||
      (decide (s.lage = .altstadtSchutzgebiet) && !s.baubewilligungspflichtig)) then .ja
  else match s.befreiungsverordnung with
    | none => .nein
    | some z => if s.anlage && decide (z ≠ .z2) then .offen else .ja

/-- §§ 4, 6, 9, 15 Abs 4 ohne Zeitprüfung (Hilfsdefinition). -/
def verfahrenInhalt (s : Sachverhalt) : Verfahren :=
  let schutz := decide (s.lage = .ortsbildschutzgebiet)
  if s.geringfuegigeAenderung then .keines
  else if s.baubewilligungspflichtig then (if schutz then .offen else .imBauverfahren)
  else match ausgenommen s with
    | .ja => if schutz then .offen else .keines
    | .offen => .offen
    | .nein => if s.anlage || schutz then .bewilligung else .anzeige

/-- §§ 4, 6, 9, 15 Abs 4: Welches Verfahren braucht die Ankündigung oder Anlage am Tag `tag`? `none`: vor `geltungsbeginn`. -/
def verfahren (tag : Datum) (s : Sachverhalt) : Option Verfahren := geltend tag (verfahrenInhalt s)

/-- Ausgewiesen (folgt aus dem Wortlaut des § 9 Abs 1 Z 5; der Rechtssatz Ra 2018/06/0055 betrifft die Bewilligung einer nicht
zuständigen Behörde). Ob eine baurechtliche Bewilligung erteilt wurde, ändert das Ergebnis nicht; § 9 Abs 1 Z 5 verlangt die
Bewilligungs*pflicht*. -/
theorem erteilte_bewilligung_ohne_pflicht_ersetzt_nicht (tag : Datum) (s : Sachverhalt) (b : Bool) :
    verfahren tag { s with baurechtlichBewilligt := b } = verfahren tag s := rfl

/-- § 15 Abs 4: Bewilligung im Ortsbildschutzgebiet (auch für Ankündigungsanlagen): Nach der Maßgabe des Gesetzes „nur erteilt
werden darf, wenn“ das geschützte Ortsbild weder beeinträchtigt noch seine Wahrnehmbarkeit erheblich vermindert wird. Das ist
eine notwendige Bedingung: `nein`, wenn eine Beeinträchtigung feststeht, sonst `offen`. `none`: vor `geltungsbeginn`. -/
def bewilligenImSchutzgebiet (tag : Datum) (beeintraechtigt wahrnehmbarkeitVermindert : Wertung) : Option Wertung :=
  geltend tag (if Wertung.oder beeintraechtigt wahrnehmbarkeitVermindert = .ja then .nein else .offen)

/-- § 5 Abs 1 erster Satz: Untersagt wird, was das Ortsbild stören oder verunstalten würde; außer im Ensembleschutzgebiet der
Stadt Salzburg, wo § 34 Abs 2 einen strengeren Maßstab setzt (nicht modelliert). `none`: vor `geltungsbeginn`. -/
def zuUntersagen (tag : Datum) (stoert verunstaltet : Wertung) : Option Wertung := geltend tag (Wertung.oder stoert verunstaltet)

/-- § 6 Abs 3, außerhalb des Ortsbildschutzgebiets (dort `bewilligenImSchutzgebiet`) und außerhalb des Ensembleschutzgebiets
(§ 34 Abs 2): Die Bewilligung einer Anlage ist zu erteilen, wenn sie das Ortsbild weder stört noch verunstaltet. `none`: vor
`geltungsbeginn`. -/
def anlageBewilligen (tag : Datum) (stoert verunstaltet : Wertung) : Option Wertung :=
  geltend tag (Wertung.nicht (Wertung.oder stoert verunstaltet))

/-- § 5 Abs 1: Darf eine anzeigepflichtige Ankündigung am Tag `heute` angebracht werden? `eingang`: Einlangen der vollständigen
Anzeige; zwei Monate (§ 32 Abs 2 AVG, Lesart zum Fristende in `Ortsbild.Anzeige`); `zugestimmtAm`: ausdrückliche Zustimmung der
Gemeinde vor Fristablauf. `imSchutzgebiet`: `none` außerhalb eines Ortsbildschutzgebiets; im Gebiet berechtigt das Schweigen
nicht (§ 15 Abs 4), und `some w` sagt, ob eine Bewilligung erteilt ist oder eine Ausnahme des § 9 greift (`offen`, wo
`verfahren` offen bleibt). Die Untersagungsgründe im Ensembleschutzgebiet (§ 34 Abs 2) sind nicht modelliert. Ortsübliche
Veranstaltungsankündigungen dürfen schon ab der Anzeige angebracht werden; wird eine solche untersagt, gilt das bis zum
Tag vor der Untersagung, danach ist offen. `none`: Anzeige vor `geltungsbeginn`. -/
def darfAnbringen (imSchutzgebiet : Option Wertung) (eingang : Datum) (untersagtAm zugestimmtAm : Option Datum)
    (ortsueblicheVeranstaltung : Bool) (heute : Datum) : Option Wertung :=
  geltend eingang <|
    match imSchutzgebiet with
    | some w => w
    | none =>
      if ortsueblicheVeranstaltung then
        (if heute.toTag < eingang.toTag then .nein else
          match untersagtAm with
          | none => .ja
          | some u => if heute.toTag < u.toTag then .ja else .offen)
      else darfBeginnen (Datum.plusMonate eingang 2) true untersagtAm zugestimmtAm heute

/-- § 7 Abs 1: Letzter Tag der Berechtigung: die begehrte Dauer, bei einem Ereignis bis zu diesem, höchstens fünf Jahre ab dem
Ablauf der Untersagungsfrist (oder der Bewilligung, `beginn`). `none`: `beginn` vor `geltungsbeginn`. -/
def berechtigungBis (begehrtBis : Datum) (ereignis : Option Datum) (beginn : Datum) : Option Nat :=
  let hoechstens := min begehrtBis.toTag (Datum.plusJahre beginn 5).toTag
  geltend beginn <|
    match ereignis with
    | none => hoechstens
    | some e => min hoechstens e.toTag

/-- Ausgewiesen (folgt aus der Definition). **Höchstens fünf Jahre.** -/
theorem berechtigung_hoechstens_fuenf_jahre (b beginn : Datum) (e : Option Datum) (n : Nat)
    (h : berechtigungBis b e beginn = some n) : n ≤ (Datum.plusJahre beginn 5).toTag := by
  simp only [berechtigungBis, geltend] at h
  split at h
  · simp at h
  · have h := Option.some.inj h
    cases e <;> simp only at h <;> omega

/-- Widmung des Standorts eines freistehenden Antennentragmasts. -/
inductive Standort where
  /-- Gewerbe-, Industrie-, Handelsgroßbetriebsgebiete oder Sonderflächen für solche Anlagen (lit a, 50 m). -/
  | gewerbeAehnlich
  /-- Grünland oder Verkehrsfläche (lit b, 300 m). -/
  | gruenlandOderVerkehr
  | sonstiges
  deriving DecidableEq, Repr

/-- § 10 Abs 1 ohne Zeitprüfung (Hilfsdefinition). -/
def einzelbewilligungInhalt (ort : Standort) (abstandCm : Nat) (bahnLuftFunkAutobahn : Bool) : Wertung :=
  if bahnLuftFunkAutobahn then .nein
  else match ort with
    | .sonstiges => .ja
    | .gewerbeAehnlich => if 5000 < abstandCm then .nein else if abstandCm = 5000 then .offen else .ja
    | .gruenlandOderVerkehr => if 30000 < abstandCm then .nein else if abstandCm = 30000 then .offen else .ja

/-- § 10 Abs 1: Braucht der freistehende Antennentragmast am Tag `tag` eine Einzelbewilligung? `abstandCm`: Abstand zu anderen
als den genannten Widmungsarten; `bahnLuftFunkAutobahn`: Teil einer Eisenbahn- oder Luftverkehrsanlage, eines im öffentlichen
Interesse betriebenen Funknetzes oder auf Autobahnen. `none`: vor `geltungsbeginn`. -/
def einzelbewilligungNoetig (tag : Datum) (ort : Standort) (abstandCm : Nat) (bahnLuftFunkAutobahn : Bool) : Option Wertung :=
  geltend tag (einzelbewilligungInhalt ort abstandCm bahnLuftFunkAutobahn)

/-- **Mehr Abstand schadet nie:** Was bei einem Abstand ohne Einzelbewilligung geht, geht auch bei einem größeren. -/
theorem mehr_abstand_schadet_nie (tag : Datum) (ort : Standort) (a b : Nat) (x : Bool) (hab : a ≤ b)
    (h : einzelbewilligungNoetig tag ort a x = some .nein) : einzelbewilligungNoetig tag ort b x = some .nein := by
  have key : einzelbewilligungInhalt ort a x = .nein → einzelbewilligungInhalt ort b x = .nein := by
    intro h
    cases x
    · cases ort <;> simp only [einzelbewilligungInhalt, Bool.false_eq_true, ↓reduceIte] at h ⊢
      · split at h
        · have : 5000 < b := by omega
          simp [this]
        · split at h <;> exact absurd h (by decide)
      · split at h
        · have : 30000 < b := by omega
          simp [this]
        · split at h <;> exact absurd h (by decide)
      · exact h
    · simp [einzelbewilligungInhalt]
  simp only [einzelbewilligungNoetig, geltend] at h ⊢
  split at h
  · simp at h
  · rename_i ht
    rw [ite_eq_right ht, key (Option.some.inj h)]

/-- § 12 Abs 2: Bewilligung im Ortsbildschutzgebiet nur, wenn die Maßnahme dem Gepräge nicht abträglich ist und die vollständige
Ausführung sichergestellt ist („darf … nur erteilt werden, wenn“: notwendige Bedingungen, daher nie `ja`). `none`: vor
`geltungsbeginn`. -/
def bautenBewilligen (tag : Datum) (abtraeglich ausfuehrungSichergestellt : Wertung) : Option Wertung :=
  geltend tag (if Wertung.und (Wertung.nicht abtraeglich) ausfuehrungSichergestellt = .nein then .nein else .offen)

/-- Muster: eine neue private Ankündigung außerhalb eines Schutzgebiets. -/
def musterPlakat : Sachverhalt :=
  { anlage := false, geringfuegigeAenderung := false, lage := .sonst, aufBewilligterAnlage := false,
    geschaeftsbezeichnung := false, uebliches := false, gebraeuchlicheForm := false, steckschild := false,
    auslagenwerbung := false, wahlOderDirekteDemokratie := false, baubewilligungspflichtig := false,
    baurechtlichBewilligt := false, befreiungsverordnung := none }

/-- Beispiele: je ein Fall für jeden Ausgang. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    verfahren t musterPlakat = some .anzeige ∧
    verfahren t { musterPlakat with anlage := true } = some .bewilligung ∧
    verfahren t { musterPlakat with lage := .ortsbildschutzgebiet } = some .bewilligung ∧
    verfahren t { musterPlakat with baubewilligungspflichtig := true } = some .imBauverfahren ∧
    verfahren t { musterPlakat with auslagenwerbung := true } = some .keines ∧
    verfahren t { musterPlakat with auslagenwerbung := true, lage := .ortsbildschutzgebiet } = some .offen ∧
    verfahren t { musterPlakat with auslagenwerbung := true, anlage := true } = some .bewilligung ∧
    verfahren t { musterPlakat with geschaeftsbezeichnung := true, uebliches := true, gebraeuchlicheForm := true }
      = some .keines ∧
    verfahren t { { musterPlakat with geschaeftsbezeichnung := true, uebliches := true } with
      gebraeuchlicheForm := true, steckschild := true } = some .anzeige ∧
    verfahren t { musterPlakat with lage := .altstadtSchutzgebiet } = some .keines ∧
    verfahren t { musterPlakat with lage := .altstadtSchutzgebiet, baubewilligungspflichtig := true } = some .imBauverfahren ∧
    verfahren t { musterPlakat with lage := .altstadtSchutzgebiet, anlage := true } = some .bewilligung ∧
    verfahren t { musterPlakat with befreiungsverordnung := some .z1 } = some .keines ∧
    verfahren t { musterPlakat with befreiungsverordnung := some .z2, anlage := true } = some .keines ∧
    verfahren t { musterPlakat with befreiungsverordnung := some .z1, anlage := true } = some .offen ∧
    verfahren t { musterPlakat with befreiungsverordnung := some .z3, anlage := true } = some .offen ∧
    verfahren t { musterPlakat with befreiungsverordnung := some .z1, lage := .ortsbildschutzgebiet } = some .offen ∧
    verfahren t { musterPlakat with baurechtlichBewilligt := true } = some .anzeige := by decide +kernel

/-- Grenztage: am 31. Juli 2025 nicht geregelt, am 1. August 2025 geregelt. -/
theorem sbg_ortsbild_geltungsbeginn_grenze :
    verfahren ⟨2025, 7, 31⟩ musterPlakat = none ∧ verfahren ⟨2025, 8, 1⟩ musterPlakat = some .anzeige ∧
    bautenBewilligen ⟨2025, 7, 31⟩ .ja .ja = none ∧ bautenBewilligen ⟨2025, 8, 1⟩ .ja .ja = some .nein ∧
    berechtigungBis ⟨2040, 1, 1⟩ none ⟨2025, 7, 31⟩ = none ∧
    darfAnbringen none ⟨2025, 7, 31⟩ none none false ⟨2025, 11, 1⟩ = none := by decide +kernel

/-- Beispiele zu § 5: Anzeige am 4. Jänner 2027, Frist bis 4. März 2027 (Donnerstag): am 4. März noch nicht, am 5. März ja;
mit Zustimmung sofort; die Kirtagsankündigung ab der Anzeige. -/
example : let e : Datum := ⟨2027, 1, 4⟩
    darfAnbringen none e none none false ⟨2027, 3, 4⟩ = some .nein ∧
    darfAnbringen none e none none false ⟨2027, 3, 5⟩ = some .ja ∧
    darfAnbringen none e none (some ⟨2027, 1, 5⟩) false ⟨2027, 1, 5⟩ = some .ja ∧
    darfAnbringen none e none (some ⟨2027, 1, 5⟩) false ⟨2027, 1, 4⟩ = some .nein ∧
    darfAnbringen none e none none true ⟨2027, 1, 4⟩ = some .ja ∧
    darfAnbringen (some .nein) e none none false ⟨2027, 3, 5⟩ = some .nein ∧
    bewilligenImSchutzgebiet e .nein .nein = some .offen ∧ bewilligenImSchutzgebiet e .nein .ja = some .nein ∧
    zuUntersagen e .nein .ja = some .ja ∧ anlageBewilligen e .nein .nein = some .ja ∧
    bautenBewilligen e .nein .ja = some .offen ∧ bautenBewilligen e .ja .ja = some .nein ∧
    bautenBewilligen e .nein .nein = some .nein ∧
    darfAnbringen none e (some ⟨2027, 2, 1⟩) none false ⟨2027, 3, 5⟩ = some .nein := by decide +kernel

/-- Ortsübliche Ankündigung mit Untersagung am 6. Jänner: bis zum Vortag ja, ab der Untersagung offen; vor dem Einlangen der
Anzeige nein; bewilligt im Schutzgebiet ja. -/
example : let e : Datum := ⟨2027, 1, 4⟩
    darfAnbringen none e (some ⟨2027, 1, 6⟩) none true ⟨2027, 1, 5⟩ = some .ja ∧
    darfAnbringen none e (some ⟨2027, 1, 6⟩) none true ⟨2027, 1, 6⟩ = some .offen ∧
    darfAnbringen none e (some ⟨2027, 1, 6⟩) none true ⟨2027, 1, 7⟩ = some .offen ∧
    darfAnbringen none e none none true ⟨2027, 1, 3⟩ = some .nein ∧
    darfAnbringen (some .ja) e none none false e = some .ja := by decide +kernel

example : let t : Datum := ⟨2027, 3, 4⟩
    berechtigungBis ⟨2029, 1, 1⟩ none t = some (⟨2029, 1, 1⟩ : Datum).toTag ∧
    berechtigungBis ⟨2040, 1, 1⟩ none t = some (⟨2032, 3, 4⟩ : Datum).toTag ∧
    berechtigungBis ⟨2040, 1, 1⟩ (some ⟨2027, 6, 1⟩) t = some (⟨2027, 6, 1⟩ : Datum).toTag ∧
    einzelbewilligungNoetig t .gewerbeAehnlich 4999 false = some .ja ∧
    einzelbewilligungNoetig t .gewerbeAehnlich 5000 false = some .offen ∧
    einzelbewilligungNoetig t .gewerbeAehnlich 5100 false = some .nein ∧
    einzelbewilligungNoetig t .gruenlandOderVerkehr 20000 false = some .ja ∧
    einzelbewilligungNoetig t .gruenlandOderVerkehr 30000 false = some .offen ∧
    einzelbewilligungNoetig t .gruenlandOderVerkehr 30001 false = some .nein ∧
    einzelbewilligungNoetig t .gruenlandOderVerkehr 20000 true = some .nein ∧
    einzelbewilligungNoetig t .sonstiges 100000 false = some .ja := by decide +kernel

example : (⟨2032, 3, 4⟩ : Datum).toTag ≤ (Datum.plusJahre ⟨2027, 3, 4⟩ 5).toTag :=
  berechtigung_hoechstens_fuenf_jahre ⟨2040, 1, 1⟩ ⟨2027, 3, 4⟩ none _ (by decide +kernel)

example : einzelbewilligungNoetig ⟨2027, 1, 4⟩ .gruenlandOderVerkehr 40000 false = some .nein :=
  mehr_abstand_schadet_nie _ .gruenlandOderVerkehr 30100 40000 false (by omega) (by decide +kernel)

example : verfahren ⟨2027, 1, 4⟩ { musterPlakat with baurechtlichBewilligt := true } = verfahren ⟨2027, 1, 4⟩ musterPlakat :=
  erteilte_bewilligung_ohne_pflicht_ersetzt_nicht _ musterPlakat true

/-- Geringfügige Änderung: nichts; eine der beiden Wirkungen genügt gegen die Anlage; eine Zustimmung nach Fristablauf zählt
nicht. -/
example : let e : Datum := ⟨2027, 1, 4⟩
    verfahren e { musterPlakat with geringfuegigeAenderung := true } = some .keines ∧
    anlageBewilligen e .ja .nein = some .nein ∧
    darfAnbringen none e (some ⟨2027, 2, 1⟩) (some ⟨2027, 4, 1⟩) false ⟨2027, 5, 1⟩ = some .nein := by decide +kernel

end AustrianLawLean.SbgOBG.Bewilligung
