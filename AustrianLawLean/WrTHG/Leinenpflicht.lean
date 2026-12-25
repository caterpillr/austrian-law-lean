import AustrianLawLean.Grundlagen.Geregelt

/-!
# Wiener Tierhaltegesetz: Leine, Maulkorb und Haftpflichtversicherung (§§ 2, 5, 6, 15 Wiener Tierhaltegesetz)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Landesrecht Wien). § 2 (`LWI40007197`), § 5
(`LWI40016667`), § 6 (`LWI40012525`), § 15 (`LWI40015515`).

Zitate:
* **§ 2 Abs 2 und 3:** „Verwahrerin oder Verwahrer ist, wer die unmittelbare Herrschaft über das
  Verhalten eines Tieres ausübt.“ und „Als bissiger Hund ist jeder Hund anzusehen, der einmal einen
  Menschen oder einen Artgenossen gebissen hat oder von dem auf Grund seiner Aggressivität eine Gefahr
  für die Sicherheit von Menschen oder anderen Hunden ausgeht.“
* **§ 5 Abs 1:** „An öffentlichen Orten, wie etwa Straßen, Plätzen, land- und forstwirtschaftlich
  genutzten Flächen sowie frei zugänglichen Teilen von Häusern, Höfen, Lokalen und Kleingartenanlagen
  sowie auf Flächen, die von Personen benutzt werden, die nicht im selben Haushalt wie die Halterin bzw.
  der Halter oder die Verwahrerin bzw. der Verwahrer eines Hundes leben, wie insbesondere allseits
  geschlossene Höfe oder Stiegenhäuser von Wohnhausanlagen, müssen Hunde, unbeschadet § 6, entweder mit
  einem um den Fang geschlossenen Maulkorb (Abs. 5) versehen sein oder so an der Leine geführt werden,
  dass eine jederzeitige Beherrschung des Tieres gewährleistet ist.“
* **§ 5 Abs 2 bis 4:** „In öffentlich zugänglichen Parkanlagen und auf gekennzeichneten Lagerwiesen
  müssen Hunde, unbeschadet § 6, an der Leine geführt werden.“ – „An öffentlichen Orten müssen bissige
  Hunde mit einem Maulkorb versehen sein.“ – „Hunde müssen an öffentlichen Orten, an denen üblicherweise
  größere Menschenansammlungen stattfinden (zB in Restaurants oder Gasthäusern, in öffentlichen
  Verkehrsmitteln, in Geschäftslokalen oder bei Veranstaltungen), jedenfalls mit einem Maulkorb
  versehen sein.“
* **§ 5 Abs 5:** „Der Maulkorb muss der Größe und der Kopfform des Hundes angepasst und luftdurchlässig
  sein und dem Hund das Hecheln und die Wasseraufnahme ermöglichen.“
* **§ 5 Abs 6 und 7:** „Der Maulkorb- oder Leinenzwang im Sinne der Abs. 1 bis 4 sowie § 5a Abs. 12 gilt
  nicht für Rettungs-, Therapie-, Assistenz- und Diensthunde“ […] „während ihrer bestimmungsgemäßen
  Verwendung (Einsatz und Ausbildung), sowie für Hunde im Rahmen ihrer aktiven Teilnahme an einer
  Veranstaltung.“ „Auf Jagdhunde finden die Gebote der Abs. 1 bis 3 keine
  Anwendung, wenn sie zu Jagdzwecken in einem Jagdgebiet eingesetzt werden.“
* **§ 5 Abs 9:** „Für die Einhaltung der Abs. 1 bis 5 sowie 8 hat die Verwahrerin oder der Verwahrer des
  Hundes zu sorgen. Wird die Verwahrung einer strafunmündigen Person anvertraut, so treffen diese
  Verpflichtungen die Halterin oder den Halter des Tieres.“
* **§ 5 Abs 11:** „Für im Bundesland Wien gehaltene Hunde ist eine Haftpflichtversicherung über eine
  Summe von mindestens 725 000 EUR zur Deckung der durch den Hund verursachten Personen- oder Sachschäden
  abzuschließen und aufrechtzuerhalten.“
* **§ 6 Abs 1** (Auszug): Der Magistrat kann durch Verordnung „Teile von öffentlich zugänglichen
  Parkanlagen zu „Hundezonen“ oder andere geeignete Grünflächen (zB Lagerwiesen) zu
  „Hundeauslaufplätzen“ erklären und vom Geltungsbereich der Gebote des § 5 Abs. 1 und 2 ausnehmen“.
* **§ 15 Abs 1:** „Die Verpflichtung zum Abschluss einer Haftpflichtversicherung gemäß § 5 Abs. 11 gilt
  für alle Hunde, die nach dem 1. Jänner 2006 geboren wurden. Für Hunde gemäß § 5a Abs. 2 gilt die
  Verpflichtung zum Abschluss einer Haftpflichtversicherung unabhängig von deren Alter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Wiener Tierhaltegesetz §5a"`, `"Wr TierhalteG §5a"` und `"TierhalteG Wr §5a"`
beim VwGH (je 0 Treffer). Zu § 13 (Strafbestimmungen) gibt es einen älteren Rechtssatz
(VwGH 2010/02/0136, ECLI:AT:VWGH:2010:2010020136.X02, zur Fassung 2005); er wird nicht zitiert, weil ohne
Rechtssatztext abgefragt. Keine Rechtssätze zu § 5.

## Befunde

* **Maulkorb und Leine zusammen genügen immer (`maulkorb_und_leine_genuegen`):** Wer den Hund mit
  geeignetem Maulkorb und beherrschender Leine führt, verletzt keines der Gebote des § 5 Abs 1 bis 4.
* **Leine allein genügt beim bissigen Hund nicht (`bissiger_hund_leine_genuegt_nicht`):** An einem
  öffentlichen Ort verlangt Abs 3 für bissige Hunde den Maulkorb, auch wenn die Leine Abs 1 erfüllt.
* **Hundezone nimmt nur Abs 1 und 2 aus (`hundezone_nimmt_abs3_und_4_nicht_aus`):** Eine Verordnung nach
  § 6 Abs 1 befreit nur von den Geboten des Abs 1 und 2; Abs 3 und 4 gelten weiter.
* **Jagdhunde im Jagdeinsatz nur von Abs 1 bis 3 befreit (`jagdhund_abs_4_bleibt`):** Der Maulkorb nach
  Abs 4 bleibt Pflicht.
* **Versicherungspflicht (`versicherung_pflicht`):** Für Hunde, die nach dem 1. Jänner 2006 geboren
  wurden, und für hundeführscheinpflichtige Hunde unabhängig vom Alter besteht die Pflicht zur
  Haftpflichtversicherung mit 725 000 Euro; 724 999 Euro genügen nicht.

**Annahmen:** Ob ein Ort „öffentlicher Ort“, Park oder Ort einer Menschenansammlung ist, ist ein Parameter
des Sachverhalts; ebenso, ob der Hund bissig (§ 2 Abs 3), ein Einsatzhund oder Hund bei aktiver Veranstaltungsteilnahme (Abs 6) oder ein Jagdhund im
Einsatz (Abs 7) ist. Die Geburt wird als Zahl jjjjmmtt geprüft („nach dem 1. Jänner 2006“ heißt echt größer
als 20060101).

## Nicht modelliert

* Die Verordnungen (Hundezonen, Hundeführscheinhunde), Abs 8 (Sandkisten und Spielplätze), Abs 10
  (Eignung der Verwahrer), Abs 12 bis 16 (Sachkundenachweis vor Anschaffung, § 5 Abs 12 bis 16).
* Die Frage, wer als Halter oder Verwahrer anzusehen ist, im Einzelfall, und die Strafunmündigkeit
  (Parameter `strafunmuendig`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 6, 15 Wiener Tierhaltegesetz | `maulkorb_und_leine_genuegen`, `bissiger_hund_leine_genuegt_nicht`, `hundezone_nimmt_abs3_und_4_nicht_aus`, `jagdhund_abs_4_bleibt`, `versicherung_pflicht`

namespace AustrianLawLean.WrTHG.Leinenpflicht

/-- Der Ort (§ 5 Abs 1 bis 4 und § 6 Abs 1). -/
structure Lage where
  /-- Öffentlicher Ort im Sinn des § 5 Abs 1 und 3. -/
  oeffentlicherOrt : Bool
  /-- Öffentlich zugängliche Parkanlage oder gekennzeichnete Lagerwiese (§ 5 Abs 2). -/
  parkOderLagerwiese : Bool := false
  /-- Ort, an dem üblicherweise größere Menschenansammlungen stattfinden (§ 5 Abs 4). -/
  menschenansammlung : Bool := false
  /-- Hundezone oder Hundeauslaufplatz nach einer Verordnung gemäß § 6 Abs 1. -/
  hundezone : Bool := false
  deriving DecidableEq, Repr

/-- Der Hund. -/
structure Hund where
  /-- Bissiger Hund nach § 2 Abs 3. -/
  bissig : Bool := false
  /-- Rettungs-, Therapie-, Assistenz- oder Diensthund in bestimmungsgemäßer Verwendung oder Hund bei aktiver
      Teilnahme an einer Veranstaltung (§ 5 Abs 6). -/
  einsatzhund : Bool := false
  /-- Jagdhund, der zu Jagdzwecken in einem Jagdgebiet eingesetzt wird (§ 5 Abs 7). -/
  jagdeinsatz : Bool := false
  deriving DecidableEq, Repr

/-- Was der Hund trägt. -/
structure Ausstattung where
  /-- Geeigneter Maulkorb nach § 5 Abs 5 (um den Fang geschlossen, angepasst, luftdurchlässig). -/
  maulkorb : Bool
  /-- Leine, die eine jederzeitige Beherrschung gewährleistet (§ 5 Abs 1). -/
  leine : Bool
  deriving DecidableEq, Repr

/-- Die verletzten Absätze des § 5 (Abs 1 bis 4), sortiert in dieser Reihenfolge. Abs 6 befreit
    Einsatzhunde von allen vier, Abs 7 Jagdhunde im Einsatz von Abs 1 bis 3; die Hundezone nach § 6
    Abs 1 nimmt nur Abs 1 und 2 aus. -/
def verletzt (h : Hund) (l : Lage) (a : Ausstattung) : List Nat :=
  if h.einsatzhund then []
  else
    (if l.oeffentlicherOrt && !l.hundezone && !h.jagdeinsatz && !(a.maulkorb || a.leine) then [1] else []) ++
    (if l.parkOderLagerwiese && !l.hundezone && !h.jagdeinsatz && !a.leine then [2] else []) ++
    (if l.oeffentlicherOrt && h.bissig && !h.jagdeinsatz && !a.maulkorb then [3] else []) ++
    (if l.menschenansammlung && !a.maulkorb then [4] else [])

/-- § 5 Abs 9: Verantwortlich für die Einhaltung ist der Verwahrer, bei einem anvertrauten
    strafunmündigen Verwahrer der Halter. -/
inductive Verantwortlich where
  /-- Die Verwahrerin oder der Verwahrer. -/
  | verwahrer
  /-- Die Halterin oder der Halter. -/
  | halter
  deriving DecidableEq, Repr

/-- § 5 Abs 9. -/
def verantwortlich (verwahrerStrafunmuendig : Bool) : Verantwortlich :=
  if verwahrerStrafunmuendig then .halter else .verwahrer

/-- § 5 Abs 11: Mindestsumme der Haftpflichtversicherung in Cent (725 000 Euro). -/
def mindestsumme : Nat := 72500000

/-- § 15 Abs 1: Die Versicherungspflicht besteht, wenn der Hund nach dem 1. Jänner 2006 geboren wurde
    (Geburtsdatum jjjjmmtt) oder hundeführscheinpflichtig ist (§ 5a Abs 2). -/
def versicherungspflichtig (geboren : Nat) (fuehrscheinpflichtig : Bool) : Bool :=
  20060101 < geboren || fuehrscheinpflichtig

/-- § 5 Abs 11: Die Versicherungssumme genügt, wenn sie mindestens 725 000 Euro beträgt. -/
def versicherungGenuegt (summeCent : Nat) : Bool := mindestsumme ≤ summeCent

/-- Befund: Maulkorb und Leine zusammen verletzen nie eines der Gebote des § 5 Abs 1 bis 4. -/
theorem maulkorb_und_leine_genuegen (h : Hund) (l : Lage) :
    verletzt h l ⟨true, true⟩ = [] := by
  cases h with | mk b e j =>
  cases l with | mk o p m z =>
  cases b <;> cases e <;> cases j <;> cases o <;> cases p <;> cases m <;> cases z <;> decide

/-- Befund: Ein bissiger Hund an einem öffentlichen Ort mit bloßer Leine verletzt Abs 3 (nicht aber
    Abs 1), wenn weder Einsatz noch Jagd vorliegt. -/
theorem bissiger_hund_leine_genuegt_nicht :
    verletzt { bissig := true } { oeffentlicherOrt := true } ⟨false, true⟩ = [3] := by
  decide

/-- Befund: In einer Hundezone entfallen Abs 1 und 2, nicht aber Abs 3 und 4. -/
theorem hundezone_nimmt_abs3_und_4_nicht_aus :
    verletzt { bissig := true } { oeffentlicherOrt := true, parkOderLagerwiese := true,
                                  menschenansammlung := true, hundezone := true } ⟨false, false⟩
      = [3, 4] := by
  decide

/-- Befund: Ein Jagdhund im Jagdeinsatz ist von Abs 1 bis 3 befreit, nicht von Abs 4. -/
theorem jagdhund_abs_4_bleibt :
    verletzt { bissig := true, jagdeinsatz := true }
      { oeffentlicherOrt := true, parkOderLagerwiese := true, menschenansammlung := true }
      ⟨false, false⟩ = [4] := by
  decide

/-- Befund: Die Versicherungspflicht besteht für nach dem 1. Jänner 2006 geborene Hunde und für
    hundeführscheinpflichtige Hunde jeden Alters; die Summe muss mindestens 725 000 Euro betragen. -/
theorem versicherung_pflicht :
    versicherungspflichtig 20060102 false = true ∧ versicherungspflichtig 20051231 false = false ∧
    versicherungspflichtig 20010101 true = true ∧
    versicherungGenuegt 72500000 = true ∧ versicherungGenuegt 72499900 = false := by
  decide

/-- Beispiele: Jeder Ausgang von `verletzt` und `verantwortlich` wird erreicht. -/
example :
    verletzt {} { oeffentlicherOrt := true } ⟨false, false⟩ = [1] ∧
    verletzt {} { oeffentlicherOrt := true } ⟨false, true⟩ = [] ∧
    verletzt {} { oeffentlicherOrt := true, parkOderLagerwiese := true } ⟨true, false⟩ = [2] ∧
    verletzt {} { oeffentlicherOrt := true, menschenansammlung := true } ⟨false, true⟩ = [4] ∧
    verletzt { einsatzhund := true } { oeffentlicherOrt := true } ⟨false, false⟩ = [] ∧
    verantwortlich true = .halter ∧ verantwortlich false = .verwahrer := by
  decide

/-- Höchstzahl an Hunden: in den gelesenen Wiener Bestimmungen keine. -/
def hoechstzahl : Grundlagen.Geregelt Nat := .schweigt "keine Höchstzahl in den gelesenen Wiener Bestimmungen"

end AustrianLawLean.WrTHG.Leinenpflicht
