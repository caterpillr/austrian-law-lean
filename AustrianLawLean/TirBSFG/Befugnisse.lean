import AustrianLawLean.TirBSFG.Befugnis

/-!
# Tiroler Bergsportführergesetz: Umfang der Befugnisse, Anwärter und Ausflugsverkehr (§§ 2a, 14, 15, 25a, 25d)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 30. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 2a (`LTI40046096`, ab
3. Juli 2021), § 14 (`LTI40046080`, ab 3. Juli 2021), § 15 (`LTI40036523`, ab 1. Juli 2014), § 25a (`LTI40046085`, ab 3. Juli 2021),
§ 25d (`LTI40046087`, ab 3. Juli 2021).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 2a Abs 1** (Anfang): „Die Ausübung von Bergsportführertätigkeiten im Rahmen des Ausflugsverkehrs aus einem anderen Land oder
  einem anderen Staat ist zulässig, wenn“
* **§ 2a Abs 1 lit c**: „der Beruf oder die Ausbildung für diesen Beruf in dem betreffenden Staat bzw. Land reglementiert im Sinn des
  Art. 3 Abs. 1 lit. a bzw. e der Richtlinie 2005/36/EG ist, oder sie andernfalls in den letzten zehn Jahren mindestens ein Jahr lang
  einen entsprechenden Beruf im betreffenden Staat bzw. Land ausgeübt haben,“
* **§ 2a Abs 3** (Anfang): „Staatsangehörige anderer als der im Abs. 1 lit. b genannten Staaten sind auch ohne die Befugnis als Berg- und
  Schiführer, Bergwanderführer, Schluchtenführer oder Sportkletterlehrer zur vorübergehenden und gelegentlichen Ausübung von
  Bergsportführertätigkeiten in Tirol berechtigt, wenn“
* **§ 14 Abs 2** (Anfang): „Berg- und Schiführeranwärter dürfen ihre Tätigkeit längstens drei Jahre, vom Zeitpunkt der Absolvierung der im
  Abs. 1 genannten Teile des Ausbildungslehrganges an gerechnet, ausüben.“
* **§ 14 Abs 3**: „Berg- und Schiführeranwärter dürfen Tätigkeiten im Sinne des § 3 Abs. 1 und 2, soweit sie nicht auch von
  Bergwanderführern ausgeübt werden dürfen, nur unter der unmittelbaren Leitung und Aufsicht eines Berg- und Schiführers ausüben.“
* **§ 15 Abs 1** (Anfang): „Bergwanderführer sind zum erwerbsmäßigen Führen und Begleiten von Personen bei Bergwanderungen auf Wegen,
  deren Schwierigkeitsgrad jenen der nach den Richtlinien der Landesregierung über die Markierung von Bergwegen rot zu
  markierenden Wege nicht übersteigt, und im höchstens mittelschwierigen weglosen Gelände befugt.“
* **§ 15 Abs 1 lit c**: „auf Gletschern vom Wegehalter geöffnete Winterwanderwege begangen werden.“
* **§ 25a Abs 1 lit c**: „beim Klettern an vollständig mit Bohrhaken ausgestatteten Kletterrouten und Klettergärten im natürlichen Fels,
  bei denen die Sicherung in der Seilschaft vom Wandfuß aus erfolgt,“
* **§ 25a Abs 5**: „Einer Befugnis als Sportkletterlehrer bedarf es nicht für das Führen und Begleiten von Personen auf“
* **§ 25d Abs 1**: „Sportkletterlehreranwärter sind zur Ausübung der Tätigkeiten nach § 25a Abs. 1 erster Satz unter unmittelbarer Leitung
  und Aufsicht eines Berg- und Schiführers oder Sportkletterlehrers berechtigte Personen, die das 18. Lebensjahr vollendet haben, im
  Hinblick auf die Ausübung ihrer Tätigkeit entscheidungsfähig und körperlich sowie fachlich geeignet sind.“

## Annahmen und Lesarten

1. **Jahreszeit (§ 15)**: Sommer oder Winter ist eine Eingabe; das Gesetz bestimmt den Winter nicht. ‚Höchstens mittelschwierig‘,
   ‚offenkundig nicht von Lawinen bedroht‘ und der Schwierigkeitsgrad der roten Markierung sind Eingaben (Wertungen oder Tatsachen).
2. **Winter**: ‚Im Winter dürfen nur … begangen werden‘ schränkt den Umfang des ersten Satzes ein und erweitert ihn nicht (Lesart):
   Ein Weg über dem roten Schwierigkeitsgrad ist auch im Winter nicht erfasst.
   **Gletscher**: Im Winter nennt § 15 Abs 1 lit c für Gletscher nur vom Wegehalter geöffnete Winterwanderwege (Lesart: auf Gletschern
   nur diese, auch wenn ein Weg sonst lit a erfüllte). Zum Gletscher im Sommer schweigt der Text: `offen`.
3. **Sportklettern (§ 25a Abs 1)**: Die Einschränkung auf Orte, die auf kurzen, ohne alpinistische Kenntnisse bewältigbaren Wegen
   erreichbar sind, gilt für lit a bis c (Schlussteil). Ein Sportkletterlehrer mit Bergwanderführerbefugnis darf auch in Gebieten
   arbeiten, die über Wege und wegloses Gelände im Sinn des § 15 Abs 1 erreicht werden.
4. **§ 25a Abs 5**: Die Ausnahme nennt nur das Führen und Begleiten. Für das Unterweisen auf diesen Wänden trägt sie nicht.
5. **Drei Jahre (§ 14 Abs 2)**: Der letzte Tag ist der gleiche Kalendertag drei Jahre nach der Absolvierung (§ 902 Abs 2 ABGB als
   Lesart der Fristberechnung; 29. Februar: 28. Februar). Ein Ende am Wochenende wird nicht verschoben (bloßer Zeitablauf, keine
   fristgebundene Handlung). Die Meldung an den Verband ist eine eigene Pflicht; ihr Fehlen ist eine Verwaltungsübertretung
   (§ 37 Abs 1 lit e), sie ist keine Bedingung der Ausübung in diesem Modell und wird nicht geprüft.
6. **Ausflugsverkehr (§ 2a)**: ‚vorübergehend und gelegentlich‘ (lit a) und ‚fachlich befähigt‘ (lit d, Abs 2) sind Wertungen; die
   Dauer, Häufigkeit, Regelmäßigkeit und Kontinuität werden darin berücksichtigt (Schlussteil zu Abs 1). Ein Jahr in den letzten
   zehn Jahren zählt in Monaten (Lesart: nicht zusammenhängend nötig, mindestens 12).
7. **Ab 65 ohne Fortbildung (§ 13 Abs 4, § 25j Abs 4)**: ‚Nur mehr zur Ausübung von Tätigkeiten im Sinn des § 14 Abs 3‘ liest das
   Modell so: was Bergwanderführer dürfen, ohne Leitung; das Übrige aus § 3 Abs 1 und 2 nur unter unmittelbarer Leitung und Aufsicht.
   Ob jemand ‚nicht mehr‘ teilnimmt, ist Eingabe. Der § 14 Abs 3 verlangt Aufsicht eines Berg- und Schiführers, § 25d Abs 1 (für
   Sportkletterlehrer) eines Berg- und Schiführers oder Sportkletterlehrers.
8. **Keine Bewilligung**: `nichtAusgeschlossen` sagt nur, dass die genannte Bestimmung nicht entgegensteht; weitere Pflichten (§ 8
   sinngemäß, Ausweis nach § 2a Abs 4) sind nicht geprüft.

## Geltungsbeginn

§ 13 Abs 4, §§ 2a, 14, 25a, 25d und § 25j Abs 4 gelten im modellierten Wortlaut ab 3. Juli 2021, § 15 ab 1. Juli 2014. Davor `offen` bzw. `none` (frühere Fassungen nicht modelliert).

## Rechtsprechung

VwGH 28. 2. 2018, Ra 2016/10/0061 (Abfrage `judikatur "BergsportführerG Tir 1998"`):

* **ECLI:AT:VWGH:2018:RA2016100061.L02**: »Der Begriff der "Bergtour" umfasst nach dem Tir BergsportführerG 1998 jedenfalls auch den
  Begriff der "Bergwanderung".«
* **ECLI:AT:VWGH:2018:RA2016100061.L03**: »Aus § 13 Abs. 4 iVm § 14 Abs. 3 Tir BergsportführerG 1998 ergibt sich eindeutig, dass die
  Tätigkeit des Berg- und Schiführers auch den Tätigkeitsbereich eines Bergwanderführers umfasst«
* **ECLI:AT:VWGH:2018:RA2016100061.L04**: »In der Verleihung der Befugnis als Berg- und Schiführer ist daher gleichzeitig die
  Verleihung der Befugnis als Bergwanderführer zu sehen.«

Zu § 2a, § 25a und § 25d nennt die Liste der Rechtssätze keine Entscheidung.

## Nicht modelliert

* **§ 15 Abs 1 letzter Satz** (Unterweisen; er trägt im RIS dieselbe Satznummer wie der erste und damit denselben Schlüssel).
* **§ 2a Abs 4** (mitzuführender Ausweis, sinngemäße Pflichten nach § 8 Abs 2 bis 4).
* **§ 14 Abs 1** (Teile des Lehrgangs als Voraussetzung; die Zeit der Absolvierung ist Eingabe) und **Abs 4**.
* **§ 15 Abs 2 und 3, § 25a Abs 2 bis 4, § 25d Abs 3 und 4**: Organisatorische Maßnahmen, Berufsbezeichnung, Verzeichnis, Pflichten.
* **§ 3** (Umfang der Befugnis der Berg- und Schiführer), **§ 20** (Schluchtenführer): nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p2a@LTI40046096/abs2: fachliche Befähigung geht als Wertung befaehigt ein
@nicht-modelliert 10000261/p2a@LTI40046096/abs4/satz1-2: Pflichten und Ausweis beim Ausflugsverkehr
@nicht-modelliert 10000261/p14@LTI40046080/abs1/satz1-3: Ausbildungsteile und Verordnung, die Absolvierung ist Eingabe
@nicht-modelliert 10000261/p14@LTI40046080/abs4: sinngemäße Pflichten
@nicht-modelliert 10000261/p15@LTI40036523/abs2: organisatorische Maßnahmen
@nicht-modelliert 10000261/p15@LTI40036523/abs3: Berufsbezeichnung
@nicht-modelliert 10000261/p25a@LTI40046085/abs1/s1/satz3: Vermittlung von Kenntnissen, ohne eigene Bedingung
@nicht-modelliert 10000261/p25a@LTI40046085/abs2: organisatorische Maßnahmen
@nicht-modelliert 10000261/p25a@LTI40046085/abs3/satz1-2: Heranziehung von Anwärtern zur Unterstützung
@nicht-modelliert 10000261/p25a@LTI40046085/abs4: Berufsbezeichnung
@nicht-modelliert 10000261/p25d@LTI40046087/abs2: Nachweis der Eignung durch Zeugnis
@nicht-modelliert 10000261/p25d@LTI40046087/abs3/satz1-2: Verzeichnis
@nicht-modelliert 10000261/p25d@LTI40046087/abs4: sinngemäße Pflichten

-/

-- Modultabelle: §§ 2a, 13, 14, 15, 25a, 25d, 25j Tiroler Bergsportführergesetz | `ab65_grenze`, `drittstaat_ohne_niederlassung`

namespace AustrianLawLean.TirBSFG.Befugnisse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis einer Umfangsprüfung: ob die Befugnis die Tätigkeit erfasst. -/
inductive Umfang where
  | erfasst
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-! ## § 15: Bergwanderführer -/

inductive Jahreszeit where
  | sommer
  | winter
  deriving DecidableEq, Repr

/-- Wo die Bergwanderung stattfindet. -/
inductive Gelaende where
  /-- markierter Weg; `hoechstensRot`: nicht schwieriger als ein rot zu markierender Weg; `mittelschwierig`: höchstens
  mittelschwierig (§ 15 Abs 1 lit a, für den Winter). -/
  | weg (hoechstensRot mittelschwierig : Bool)
  /-- wegloses Gelände; `mittelschwierig`: höchstens mittelschwierig. -/
  | weglos (mittelschwierig : Bool)
  /-- Gletscher; `geoeffneterWinterwanderweg`: vom Wegehalter geöffneter Winterwanderweg. -/
  | gletscher (geoeffneterWinterwanderweg : Bool)
  deriving DecidableEq, Repr

/-- Erster Tag der modellierten Fassung von § 15. -/
def bergwandernAb : Datum := ⟨2014, 7, 1⟩

/-- § 15 Abs 1: Erfasst die Befugnis als Bergwanderführer das Führen und Begleiten? `ohneLawinengefahr` ist die Wertung
‚offenkundig nicht von Lawinen bedroht‘ (nur im Winter auf Wegen und im weglosen Gelände).

@key 10000261/p15@LTI40036523/abs1/satz1
@key 10000261/p15@LTI40036523/abs1/satz2
@key 10000261/p15@LTI40036523/abs1/lita
@key 10000261/p15@LTI40036523/abs1/litb
@key 10000261/p15@LTI40036523/abs1/litc -/
def bergwandern (stichtag : Datum) (z : Jahreszeit) (g : Gelaende) (ohneLawinengefahr : Wertung) : Umfang :=
  if stichtag.lt bergwandernAb then .offen
  else match z, g with
    | .sommer, .weg rot _ => if rot then .erfasst else .nichtErfasst
    | .sommer, .weglos m => if m then .erfasst else .nichtErfasst
    | .sommer, .gletscher _ => .offen
    | .winter, .gletscher w => if w then .erfasst else .nichtErfasst
    | .winter, .weg rot m =>
      if !(rot && m) then .nichtErfasst
      else match ohneLawinengefahr with
        | .ja => .erfasst
        | .nein => .nichtErfasst
        | .offen => .offen
    | .winter, .weglos m =>
      if !m then .nichtErfasst
      else match ohneLawinengefahr with
        | .ja => .erfasst
        | .nein => .nichtErfasst
        | .offen => .offen

/-- Im Winter ist auf dem Gletscher nur ein vom Wegehalter geöffneter Winterwanderweg erfasst, ohne Rücksicht auf die
Lawinenwertung. -/
theorem winter_gletscher_nur_wege (s : Datum) (w : Bool) (l : Wertung) (h : s.lt bergwandernAb = false) :
    bergwandern s .winter (.gletscher w) l = if w then .erfasst else .nichtErfasst := by
  simp [bergwandern, h]

example : bergwandern ⟨2026, 1, 15⟩ .winter (.gletscher false) .ja = .nichtErfasst := by decide

/-- Feststehende Schwierigkeit schlägt offene Lawinenwertung: Ein schwieriger Weg ist im Winter nie erfasst. -/
theorem winter_zu_schwer (s : Datum) (r : Bool) (l : Wertung) (h : s.lt bergwandernAb = false) :
    bergwandern s .winter (.weg r false) l = .nichtErfasst ∧ bergwandern s .winter (.weg false r) l = .nichtErfasst
    ∧ bergwandern s .winter (.weglos false) l = .nichtErfasst := by
  cases r <;> simp [bergwandern, h]

/-- Sommer und Winter derselben Tour: ein roter, nicht mittelschwieriger Weg ist im Sommer erfasst, im Winter nicht. -/
theorem sommer_winter_unterschied :
    bergwandern ⟨2026, 7, 1⟩ .sommer (.weg true false) .offen = .erfasst
    ∧ bergwandern ⟨2026, 1, 15⟩ .winter (.weg true false) .ja = .nichtErfasst
    ∧ bergwandern ⟨2026, 1, 15⟩ .winter (.weg false true) .ja = .nichtErfasst
    ∧ bergwandern ⟨2026, 1, 15⟩ .winter (.weg true true) .offen = .offen
    ∧ bergwandern ⟨2014, 6, 30⟩ .sommer (.weg true true) .ja = .offen := by
  decide

/-! ## § 25a: Sportkletterlehrer -/

/-- Die Tätigkeit: Führen und Begleiten oder Unterweisen. -/
inductive Taetigkeit where
  | fuehrenBegleiten
  | unterweisen
  deriving DecidableEq, Repr

/-- Wo geklettert wird. `naturFels`: vollständig mit Bohrhaken ausgestattet und Sicherung vom Wandfuß in der Seilschaft. -/
inductive Kletterort where
  | boulderNatur
  | kuenstlicheBoulderwand
  | kuenstlicheKletterwand (sicherungsautomat : Bool)
  | naturFels (vollGebohrt vomWandfuss : Bool)
  deriving DecidableEq, Repr

/-- Erster Tag der modellierten Fassung der §§ 25a und 25d. -/
def sportAb : Datum := ⟨2021, 7, 3⟩

/-- § 25a Abs 1: Erfasst die Befugnis als Sportkletterlehrer den Ort? `kurzerWeg`: auf kurzen, ohne alpinistische Kenntnisse
bewältigbaren Wegen erreichbar. `alsBergwanderGebiet`: über Wege und wegloses Gelände im Sinn des § 15 Abs 1 erreichbar; zählt
nur, wenn der Lehrer auch Bergwanderführer ist.

@key 10000261/p25a@LTI40046085/abs1/satz1
@key 10000261/p25a@LTI40046085/abs1/lita
@key 10000261/p25a@LTI40046085/abs1/litb
@key 10000261/p25a@LTI40046085/abs1/litc
@key 10000261/p25a@LTI40046085/abs1/s1/satz1-2 -/
def sportklettern (stichtag : Datum) (o : Kletterort) (kurzerWeg bergwanderbefugt alsBergwanderGebiet : Bool) : Umfang :=
  if stichtag.lt sportAb then .offen
  else
    let ortPasst : Bool :=
      match o with
      | .boulderNatur => true
      | .kuenstlicheBoulderwand => true
      | .kuenstlicheKletterwand _ => true
      | .naturFels g w => g && w
    let lage : Bool := kurzerWeg || (bergwanderbefugt && alsBergwanderGebiet)
    if ortPasst && lage then .erfasst else .nichtErfasst

/-- § 25a Abs 5: Braucht man für die Tätigkeit dort eine Befugnis als Sportkletterlehrer? `false` nur für die in Abs 5
genannten Fälle; `true` sagt, dass Abs 5 sie nicht befreit (§ 1 und § 2 bleiben Voraussetzung).

@key 10000261/p25a@LTI40046085/abs5/satz1
@key 10000261/p25a@LTI40046085/abs5/lita
@key 10000261/p25a@LTI40046085/abs5/litb -/
def befugnisNachAbs5Noetig (stichtag : Datum) (t : Taetigkeit) (o : Kletterort) : Option Bool :=
  if stichtag.lt sportAb then none
  else some (match t, o with
    | .fuehrenBegleiten, .kuenstlicheBoulderwand => false
    | .fuehrenBegleiten, .kuenstlicheKletterwand auto => !auto
    | _, _ => true)

/-- Die Ausnahme des Abs 5 gilt nie für das Unterweisen. -/
theorem abs5_nicht_fuer_unterweisen (s : Datum) (o : Kletterort) (h : s.lt sportAb = false) :
    befugnisNachAbs5Noetig s .unterweisen o = some true := by
  cases o <;> simp [befugnisNachAbs5Noetig, h]

example : befugnisNachAbs5Noetig ⟨2026, 1, 1⟩ .unterweisen .kuenstlicheBoulderwand = some true :=
  abs5_nicht_fuer_unterweisen _ _ (by decide)

/-- An künstlichen Kletterwänden hängt die Befreiung vom Sicherungsautomaten ab. -/
theorem abs5_automat :
    befugnisNachAbs5Noetig ⟨2026, 1, 1⟩ .fuehrenBegleiten (.kuenstlicheKletterwand true) = some false
    ∧ befugnisNachAbs5Noetig ⟨2026, 1, 1⟩ .fuehrenBegleiten (.kuenstlicheKletterwand false) = some true
    ∧ befugnisNachAbs5Noetig ⟨2026, 1, 1⟩ .fuehrenBegleiten (.naturFels true true) = some true
    ∧ befugnisNachAbs5Noetig ⟨2021, 7, 2⟩ .fuehrenBegleiten (.kuenstlicheKletterwand true) = none := by
  decide

/-- Zwischen vollständig gebohrter Route und der Sicherung vom Wandfuß: beides ist nötig; die Bergwanderbefugnis erweitert
nur die Lage, nicht die Art der Route. -/
theorem natur_fels_bedingungen :
    sportklettern ⟨2026, 1, 1⟩ (.naturFels true true) true false false = .erfasst
    ∧ sportklettern ⟨2026, 1, 1⟩ (.naturFels true false) true true true = .nichtErfasst
    ∧ sportklettern ⟨2026, 1, 1⟩ (.naturFels true true) false false true = .nichtErfasst
    ∧ sportklettern ⟨2026, 1, 1⟩ (.naturFels true true) false true true = .erfasst
    ∧ sportklettern ⟨2021, 7, 2⟩ .boulderNatur true false false = .offen := by
  decide

example : sportklettern ⟨2026, 1, 1⟩ (.naturFels false true) true false false = .nichtErfasst := by decide

/-! ## §§ 14 und 25d: Anwärter -/

/-- Ergebnis für Anwärter und Befugte ab 65: nur, ob die gelesenen Bestimmungen die Tätigkeit ausschließen. -/
inductive Schranke where
  | ausgeschlossen
  | nichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- Letzter Tag der drei Jahre nach § 14 Abs 2.

@key 10000261/p14@LTI40046080/abs2/satz1 -/
def anwaerterEnde (absolviert : Datum) : Datum := absolviert.plusJahre 3

/-- § 14 Abs 2 und 3: Darf ein Berg- und Schiführeranwärter die Tätigkeit am Stichtag ausüben? `auchBergwanderfuehrer`: die
Tätigkeit dürfen auch Bergwanderführer ausüben (dann keine Leitung nötig); `unterAufsicht`: unmittelbare Leitung und Aufsicht
eines Berg- und Schiführers. Vorausgesetzt ist eine Tätigkeit nach § 3 Abs 1 oder 2 (nur diese regelt § 14 Abs 3); für andere
Tätigkeiten, etwa Schluchtentouren, sagt das Ergebnis nichts.

@key 10000261/p14@LTI40046080/abs3 -/
def bergfuehrerAnwaerter (stichtag absolviert : Datum) (auchBergwanderfuehrer unterAufsicht : Bool) : Schranke :=
  if stichtag.lt sportAb then .offen
  else if stichtag.lt absolviert then .ausgeschlossen
  else if (anwaerterEnde absolviert).lt stichtag then .ausgeschlossen
  else if auchBergwanderfuehrer || unterAufsicht then .nichtAusgeschlossen
  else .ausgeschlossen

/-- § 14 Abs 2 Satz 2: Anwärter haben die Ausübung ihrer Tätigkeit dem Tiroler Bergsportführerverband im Vorhinein zu melden. `meldung`
ist der Tag der Meldung (`none`: keine), `beginn` der Tag, an dem die Tätigkeit beginnt. Am Tag des Beginns selbst ist offen, ob das noch
im Vorhinein war.

@key 10000261/p14@LTI40046080/abs2/satz2 -/
def anwaerterMeldungRechtzeitig (meldung : Option Datum) (beginn : Datum) : Wertung :=
  if beginn.lt sportAb then .offen
  else match meldung with
    | none => .nein
    | some m => if m.lt beginn then .ja else if beginn.lt m then .nein else .offen

/-- Meldung am Vortag rechtzeitig, am selben Tag offen, danach oder gar nicht zu spät. -/
theorem tirbsfg_anwaerter_meldung :
    anwaerterMeldungRechtzeitig (some ⟨2027, 5, 31⟩) ⟨2027, 6, 1⟩ = .ja ∧
    anwaerterMeldungRechtzeitig (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩ = .offen ∧
    anwaerterMeldungRechtzeitig (some ⟨2027, 6, 2⟩) ⟨2027, 6, 1⟩ = .nein ∧
    anwaerterMeldungRechtzeitig none ⟨2027, 6, 1⟩ = .nein ∧
    anwaerterMeldungRechtzeitig none ⟨2021, 7, 2⟩ = .offen := by
  decide

/-- § 25d Abs 1: Sportkletterlehreranwärter: 18 Jahre, entscheidungsfähig, körperlich und fachlich geeignet, unmittelbare
Leitung und Aufsicht eines Berg- und Schiführers oder Sportkletterlehrers. `inSatz1`: die Tätigkeit fällt unter § 25a Abs 1 Satz 1
(nur diese erlaubt § 25d Abs 1). Vorausgesetzt ist, dass die Tätigkeit eine Befugnis braucht (`befugnisNachAbs5Noetig` ist nicht
`some false`, § 25a Abs 5).

@key 10000261/p25d@LTI40046087/abs1 -/
def sportkletterAnwaerter (stichtag geburtstag : Datum) (entscheidungsfaehig geeignet : Wertung)
    (inSatz1 unterAufsicht : Bool) : Schranke :=
  if stichtag.lt sportAb then .offen
  else if !inSatz1 || !unterAufsicht || decide (Datum.lebensalter geburtstag stichtag < 18)
      || entscheidungsfaehig == .nein || geeignet == .nein then .ausgeschlossen
  else if entscheidungsfaehig == .ja && geeignet == .ja then .nichtAusgeschlossen
  else .offen

/-- Drei-Jahres-Grenze: am letzten Tag noch, am Tag danach nicht mehr, auch mit Aufsicht. -/
theorem anwaerter_grenze :
    bergfuehrerAnwaerter ⟨2027, 6, 15⟩ ⟨2024, 6, 15⟩ false true = .nichtAusgeschlossen
    ∧ bergfuehrerAnwaerter ⟨2027, 6, 16⟩ ⟨2024, 6, 15⟩ false true = .ausgeschlossen
    ∧ bergfuehrerAnwaerter ⟨2027, 2, 28⟩ ⟨2024, 2, 29⟩ false true = .nichtAusgeschlossen
    ∧ bergfuehrerAnwaerter ⟨2027, 3, 1⟩ ⟨2024, 2, 29⟩ false true = .ausgeschlossen := by
  decide

/-- Ohne Aufsicht nur das, was auch Bergwanderführer dürfen. -/
theorem anwaerter_aufsicht :
    bergfuehrerAnwaerter ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ false false = .ausgeschlossen
    ∧ bergfuehrerAnwaerter ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ true false = .nichtAusgeschlossen := by
  decide

/-- Sportkletterlehreranwärter: am 18. Geburtstag alt genug, am Tag davor nicht; offene Wertungen bleiben offen. -/
theorem sport_anwaerter_alter :
    sportkletterAnwaerter ⟨2026, 6, 15⟩ ⟨2008, 6, 15⟩ .ja .ja true true = .nichtAusgeschlossen
    ∧ sportkletterAnwaerter ⟨2026, 6, 14⟩ ⟨2008, 6, 15⟩ .ja .ja true true = .ausgeschlossen
    ∧ sportkletterAnwaerter ⟨2026, 6, 15⟩ ⟨2008, 6, 15⟩ .offen .ja true true = .offen
    ∧ sportkletterAnwaerter ⟨2026, 6, 15⟩ ⟨2008, 6, 15⟩ .offen .nein true true = .ausgeschlossen := by
  decide

/-! ## §§ 13 Abs 4 und 25j Abs 4: ab 65 ohne Fortbildung; Berg- und Schiführer als Bergwanderführer -/

/-- § 13 Abs 4: Was darf ein Berg- und Schiführer ab dem vollendeten 65. Lebensjahr, der nicht mehr an Fortbildungen teilnimmt?
Ohne diese Lage sagt die Bestimmung nichts (`nichtAusgeschlossen`). Vorausgesetzt ist eine Tätigkeit des § 3 Abs 1 oder 2.

@key 10000261/p13@LTI40046079/abs4/satz2 -/
def bergfuehrerAb65 (stichtag geburtstag : Datum) (nimmtNichtMehrTeil auchBergwanderfuehrer unterAufsicht : Bool) : Schranke :=
  if stichtag.lt sportAb then .offen
  else if !(decide (65 ≤ Datum.lebensalter geburtstag stichtag) && nimmtNichtMehrTeil) then .nichtAusgeschlossen
  else if auchBergwanderfuehrer || unterAufsicht then .nichtAusgeschlossen
  else .ausgeschlossen

/-- § 25j Abs 4: Sportkletterlehrer ab 65 ohne Fortbildung sind nur noch wie Anwärter befugt (§ 25d Abs 1), also unter
unmittelbarer Leitung und Aufsicht. Vorausgesetzt ist, dass die Tätigkeit eine Befugnis braucht (§ 25a Abs 5).

@key 10000261/p25j@LTI40046100/abs4/satz2 -/
def sportkletterlehrerAb65 (stichtag geburtstag : Datum) (nimmtNichtMehrTeil inSatz1 unterAufsicht : Bool) : Schranke :=
  if stichtag.lt sportAb then .offen
  else if !(decide (65 ≤ Datum.lebensalter geburtstag stichtag) && nimmtNichtMehrTeil) then .nichtAusgeschlossen
  else if inSatz1 && unterAufsicht then .nichtAusgeschlossen
  else .ausgeschlossen

/-- VwGH Ra 2016/10/0061 (ECLI:AT:VWGH:2018:RA2016100061.L04): In der Befugnis als Berg- und Schiführer liegt zugleich die als
Bergwanderführer. -/
def hatBergwanderBefugnis (bergUndSchifuehrer bergwanderfuehrer : Bool) : Bool :=
  bergUndSchifuehrer || bergwanderfuehrer

/-- Ein Berg- und Schiführer hat die Befugnis als Bergwanderführer, auch ohne eigene Verleihung (ausgewiesen: entfaltet nur die
Definition). -/
theorem bergfuehrer_darf_bergwandern (w : Bool) : hatBergwanderBefugnis true w = true := rfl

example : hatBergwanderBefugnis true false = true := bergfuehrer_darf_bergwandern false

/-- Ab dem 65. Geburtstag bleibt ohne Fortbildung das Bergwandern allein, das Übrige nur unter Leitung; am Tag davor gilt die
Schranke nicht. -/
theorem ab65_grenze :
    bergfuehrerAb65 ⟨2026, 3, 1⟩ ⟨1961, 3, 1⟩ true false false = .ausgeschlossen
    ∧ bergfuehrerAb65 ⟨2026, 2, 28⟩ ⟨1961, 3, 1⟩ true false false = .nichtAusgeschlossen
    ∧ bergfuehrerAb65 ⟨2026, 3, 1⟩ ⟨1961, 3, 1⟩ true true false = .nichtAusgeschlossen
    ∧ bergfuehrerAb65 ⟨2026, 3, 1⟩ ⟨1961, 3, 1⟩ false false false = .nichtAusgeschlossen
    ∧ sportkletterlehrerAb65 ⟨2026, 3, 1⟩ ⟨1961, 3, 1⟩ true true false = .ausgeschlossen
    ∧ sportkletterlehrerAb65 ⟨2026, 3, 1⟩ ⟨1961, 3, 1⟩ true true true = .nichtAusgeschlossen := by
  decide

/-- Am Tag vor dem 65. Geburtstag und bei weiterer Teilnahme an Fortbildungen gilt die Schranke für Sportkletterlehrer nicht; vor
der Fassung ist das Ergebnis offen. -/
example : sportkletterlehrerAb65 ⟨2026, 2, 28⟩ ⟨1961, 3, 1⟩ true false false = .nichtAusgeschlossen := by decide
example : sportkletterlehrerAb65 ⟨2026, 3, 1⟩ ⟨1961, 3, 1⟩ false false false = .nichtAusgeschlossen := by decide
example : bergfuehrerAb65 ⟨2021, 7, 2⟩ ⟨1950, 1, 1⟩ true false false = .offen
    ∧ bergfuehrerAb65 ⟨2021, 7, 3⟩ ⟨1950, 1, 1⟩ true false false = .ausgeschlossen
    ∧ sportkletterlehrerAb65 ⟨2021, 7, 2⟩ ⟨1950, 1, 1⟩ true false false = .offen
    ∧ sportkletterlehrerAb65 ⟨2021, 7, 3⟩ ⟨1950, 1, 1⟩ true false false = .ausgeschlossen := by decide

/-- An der künstlichen Boulderwand braucht das Führen und Begleiten keine Befugnis (§ 25a Abs 5). -/
example : befugnisNachAbs5Noetig ⟨2026, 1, 1⟩ .fuehrenBegleiten .kuenstlicheBoulderwand = some false := by decide

/-! ## § 2a: Ausflugsverkehr -/

/-- Wer kommt und woher. -/
structure Ausflug where
  /-- § 2a Abs 1 lit a: vorübergehend und gelegentlich. -/
  gelegentlich : Wertung
  /-- § 2a Abs 1 lit b: in einem EU- oder EWR-Staat, der Schweiz oder einem anderen Land rechtmäßig niedergelassen. -/
  niedergelassen : Bool
  /-- § 2a Abs 1 lit c, erste Alternative: der Beruf oder die Ausbildung ist dort reglementiert. -/
  reglementiert : Bool
  /-- § 2a Abs 1 lit c, zweite Alternative: Monate entsprechender Berufsausübung in den letzten zehn Jahren. -/
  monateInZehnJahren : Nat
  /-- § 2a Abs 1 lit d und Abs 2: fachlich befähigt. -/
  befaehigt : Wertung
  /-- § 2a Abs 1 lit e: ausreichende Haftpflichtversicherung. -/
  versichert : Wertung
  /-- § 2a Abs 1 lit f: ausreichende Deutschkenntnisse (hier ohne Ausnahme für Muttersprachige). -/
  deutsch : Wertung
  /-- § 2a Abs 3: Staatsangehörigkeit eines anderen Staates als der in Abs 1 lit b genannten. -/
  drittstaatsangehoerig : Bool
  /-- § 2a Abs 3 lit b: Gäste im betreffenden Staat oder Land aufgenommen. -/
  gaesteDortAufgenommen : Bool
  /-- § 2a Abs 3 lit c: Gegenseitigkeit. -/
  gegenseitigkeit : Wertung

/-- § 2a Abs 1 lit c. -/
def berufsnachweis (a : Ausflug) : Bool :=
  a.reglementiert || decide (12 ≤ a.monateInZehnJahren)

/-- § 2a Abs 1: Die Voraussetzungen a bis f, als Wertung.

@key 10000261/p2a@LTI40046096/abs1/satz1
@key 10000261/p2a@LTI40046096/abs1/lita
@key 10000261/p2a@LTI40046096/abs1/litb
@key 10000261/p2a@LTI40046096/abs1/litc
@key 10000261/p2a@LTI40046096/abs1/litd
@key 10000261/p2a@LTI40046096/abs1/lite
@key 10000261/p2a@LTI40046096/abs1/litf
@key 10000261/p2a@LTI40046096/abs1/s1 -/
def abs1 (a : Ausflug) : Wertung :=
  und a.gelegentlich (und (ofBool a.niedergelassen)
    (und (ofBool (berufsnachweis a)) (und a.befaehigt (und a.versichert a.deutsch))))

/-- § 2a Abs 3: Ohne Niederlassung, für Staatsangehörige anderer Staaten: gelegentlich, lit c bis f, Gäste dort aufgenommen
und Gegenseitigkeit.

@key 10000261/p2a@LTI40046096/abs3/satz1
@key 10000261/p2a@LTI40046096/abs3/lita
@key 10000261/p2a@LTI40046096/abs3/litb
@key 10000261/p2a@LTI40046096/abs3/litc -/
def abs3 (a : Ausflug) : Wertung :=
  und (ofBool a.drittstaatsangehoerig) (und a.gelegentlich (und (ofBool (berufsnachweis a))
    (und a.befaehigt (und a.versichert (und a.deutsch
      (und (ofBool a.gaesteDortAufgenommen) a.gegenseitigkeit))))))

/-- § 2a: Berechtigung aus Abs 1 oder Abs 3; `ja` heißt, die Voraussetzungen eines der beiden Absätze liegen vor. -/
def ausflugsverkehr (stichtag : Datum) (a : Ausflug) : Option Wertung :=
  if stichtag.lt sportAb then none else some (oder (abs1 a) (abs3 a))

/-- Muster: EU-Bergführer, alle Wertungen bejahend. -/
def musterAusflug : Ausflug :=
  { gelegentlich := .ja, niedergelassen := true, reglementiert := true, monateInZehnJahren := 0, befaehigt := .ja,
    versichert := .ja, deutsch := .ja, drittstaatsangehoerig := false, gaesteDortAufgenommen := false,
    gegenseitigkeit := .nein }

/-- Muster: Staatsangehörige eines anderen Staates ohne Niederlassung, Gegenseitigkeit gegeben. -/
def musterDrittstaat (gaesteDort : Bool) : Ausflug :=
  { musterAusflug with
    niedergelassen := false
    drittstaatsangehoerig := true
    gaesteDortAufgenommen := gaesteDort
    gegenseitigkeit := .ja }

/-- Ein Jahr in den letzten zehn Jahren ersetzt die fehlende Reglementierung; elf Monate nicht. -/
theorem tirbsfg_ein_jahr_grenze :
    ausflugsverkehr ⟨2026, 1, 1⟩ { musterAusflug with reglementiert := false, monateInZehnJahren := 12 } = some .ja
    ∧ ausflugsverkehr ⟨2026, 1, 1⟩ { musterAusflug with reglementiert := false, monateInZehnJahren := 11 } = some .nein := by
  decide

/-- Ohne Niederlassung trägt nur Abs 3, und nur für Staatsangehörige anderer Staaten mit dort aufgenommenen Gästen und
Gegenseitigkeit. -/
theorem drittstaat_ohne_niederlassung :
    ausflugsverkehr ⟨2026, 1, 1⟩ (musterDrittstaat true) = some .ja
    ∧ ausflugsverkehr ⟨2026, 1, 1⟩ (musterDrittstaat false) = some .nein
    ∧ ausflugsverkehr ⟨2026, 1, 1⟩ { musterAusflug with niedergelassen := false } = some .nein
    ∧ ausflugsverkehr ⟨2021, 7, 2⟩ musterAusflug = none := by
  decide

/-- Feststehend schlägt offen: ohne Berufsnachweis hilft keine Wertung. -/
theorem ohne_berufsnachweis (a : Ausflug) (h : berufsnachweis a = false) : abs1 a = .nein ∧ abs3 a = .nein := by
  have k : ∀ p q r : Wertung, und p (und q (und (ofBool false) r)) = .nein := by
    intro p q r; cases p <;> cases q <;> cases r <;> rfl
  constructor
  · unfold abs1; rw [h]; exact k _ _ _
  · unfold abs3; rw [h]; exact k _ _ _

example : abs1 { musterAusflug with reglementiert := false, befaehigt := .offen } = .nein :=
  (ohne_berufsnachweis _ (by decide)).1

end AustrianLawLean.TirBSFG.Befugnisse
