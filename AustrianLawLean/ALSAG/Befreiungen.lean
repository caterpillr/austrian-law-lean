import AustrianLawLean.ALSAG.Beitrag

/-!
# Altlastensanierungsbeitrag: Ausnahmen von der Beitragspflicht (§ 3 Abs 1a bis 5 ALSAG)

Fassung: RIS, Bundesrecht in der geltenden Fassung vom 7. Dezember 2026 (Abruf am 8. 12. 2026), CC BY 4.0. Altlastensanierungsgesetz (ALSAG, Gesetzesnummer 10010583) § 3 (`NOR40279921`, ab 30. 7. 2026).
Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist für § 3 gleich (dieselbe Dokumentnummer, derselbe Text). **Das Gesetz kennt keine „Befreiungen“ in § 7** (§ 7 regelt die Entstehung der Beitragsschuld,
`ALSAG.Beitrag`); die Ausnahmen von der Beitragspflicht stehen in § 3 Abs 1a bis 4. Dieses Modul rechnet den Beitrag mit einer Ausnahme, soweit er sich aus den Zahlen des Wortlauts ergibt (Abs 1a Z 5a und 5b, Abs 2, Abs 3b, Abs 4);
die übrigen Ausnahmen des Abs 1a sowie Abs 3a und 3c sind **nicht modelliert** und liefern `ausnahmeNichtModelliert`, nicht „beitragsfrei“ und nicht „beitragspflichtig“.

Zitate (Wortlaut RIS):
* **§ 3 Abs 1a Z 5a:** „Aushubmaterial, das durch Ausheben oder Abräumen von natürlich gewachsenem Boden oder Untergrund – auch nach Umlagerung oder Behandlung – anfällt und nicht mehr als 30 Volumsprozent an mineralischen bodenfremden Bestandteilen, z. B. mineralischen Baurestmassen, sowie nicht mehr als drei Volumsprozent an organischen bodenfremden Bestandteilen (z. B. Kunststoff, Holz, Papier) enthält, sofern a) die bodenfremden Bestandteile schon vor der Aushub- oder Abräumtätigkeit im Boden oder Untergrund enthalten waren, b) das Aushubmaterial entweder die Grenzwerte für die Annahme von Abfällen auf einer Bodenaushubdeponie“ oder „einer Inertabfalldeponie“ oder „einer Baurestmassendeponie“ „einhält und c) dieses auf einer dafür genehmigten Deponie abgelagert wird“.
* **§ 3 Abs 1a Z 5b:** „Aushubmaterial von Tunnelbauvorhaben, das nicht mehr als zehn Volumsprozent Spritzbeton und nicht mehr als ein Volumsprozent organische Bestandteile enthält, und Gleisaushubmaterial, das nicht mehr als 20 Volumsprozent Gleisschotter enthält, sofern diese die Grenzwerte für die Annahme von Abfällen auf einer Baurestmassendeponie“ „einhalten und auf einer dafür genehmigten Deponie abgelagert werden“.
* **§ 3 Abs 2:** „Von der Beitragspflicht ausgenommen ist 1. das Umlagern von Abfällen innerhalb einer Deponie oder 2. eine beitragspflichtige Tätigkeit, soweit für diese Abfälle bereits ein Altlastenbeitrag entrichtet wurde.“
* **§ 3 Abs 3b:** „Von der Beitragspflicht ausgenommen sind Abfälle aus Abbruchmaßnahmen, die auf einer Inertabfalldeponie abgelagert werden dürfen, wenn 1. die Gemeinde bestätigt, dass a) das abzubrechende Gebäude in den wesentlichen Teilen vor 1955 errichtet wurde, b) der überwiegende Anteil der Abbruchabfälle einer Verwertung zugeführt wurde und 2. die abzulagernde Masse, die von einer Liegenschaft stammt, 200 Tonnen nicht überschreitet und 3. der Abgabenvorteil nachweislich an den Bauherrn weitergegeben wird.“
* **§ 3 Abs 4:** „Von der Beitragspflicht ausgenommen ist das Ablagern gemäß Abs. 1 Z 1, das Verbrennen gemäß Abs. 1 Z 2 und das Befördern gemäß Abs. 1 Z 4 von Abfällen, die nachweislich und unmittelbar durch Katastrophenereignisse, insbesondere durch Hochwasser, Erdrutsche, Vermurungen und Lawinen, angefallen sind. Der Nachweis ist durch eine Bestätigung der Gemeinde, in der das Katastrophenereignis stattgefunden hat, zu erbringen.“
  „Sofern der Beitragsschuldner nicht selbst Geschädigter der Katastrophenereignisse ist, gilt die Beitragsfreiheit nur dann, wenn der Abgabenvorteil an den Geschädigten der Katastrophenereignisse weitergegeben wird.“
* **§ 3 Abs 5:** „Wer eine Ausnahme von der Beitragspflicht gemäß den Abs. 1a bis 3c in Anspruch nimmt, hat auf Verlangen dem Zollamt Österreich oder im Rahmen eines Feststellungsverfahrens der Behörde (§ 21) nachzuweisen, dass die Voraussetzungen für die Ausnahme vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (8. 12. 2026): beim VwGH `ris.py judikatur "ALSAG §6"`, `"ALSAG 1989 §4"` und `"ALSAG 1989 §5"` (siehe `ALSAG.Beitrag`); die Rechtssätze zu § 3 Abs 1a Z 10 und Z 11 (Verbrennungsrückstände, Stahlwerksschlacken) betreffen nicht modellierte Ausnahmen. Zu Abs 3b und Abs 4 wurde keine Entscheidung gelesen.
Der Stammrechtssatz VwGH 22. 9. 2021, Ra 2019/13/0080 (wiederholt in VwGH 25. 2. 2022, Ro 2019/13/0036, ECLI:AT:VWGH:2022:RO2019130036.J02): „Beitragspflichtig ist eine Tätigkeit dann, wenn sie unter § 3 Abs. 1 ALSAG 1989 unter Berücksichtigung der in § 3 Abs. 1a ALSAG 1989 normierten Ausnahmebestimmungen fällt.“
Das Modul folgt dem: Erst die Tätigkeit (`ALSAG.Beitrag`), dann die Ausnahmen. **Kein Praxisfall** (keine Entscheidung mit Zahlen).

## Befunde

* **Eine Ausnahme ist eine Voraussetzungsliste, kein Zustand:** Die Abbruchausnahme nach Abs 3b gilt nur, wenn alle fünf Voraussetzungen zusammentreffen (Bestätigung der Gemeinde über die Errichtung vor 1955, überwiegende Verwertung, höchstens 200 Tonnen von einer Liegenschaft, Weitergabe des Abgabenvorteils an den Bauherrn, Zulässigkeit auf einer Inertabfalldeponie);
  schon ein Kilogramm über 200 Tonnen nimmt die ganze Menge aus der Ausnahme (`abbruch_nie_ueber_200_tonnen`, `abbruch_grenze`; die Ausnahme gilt nach dem Wortlaut für die „abzulagernde Masse“, nicht anteilig).
* **Die Katastrophenausnahme gilt nicht für das Herstellen von Ersatzbrennstoffen und nicht für den Hochofen** (`katastrophe_nicht_ersatzbrennstoff`): Abs 4 nennt nur Ablagern (Z 1), Verbrennen (Z 2) und Befördern (Z 4), nicht Z 3 und Z 3a. Und wenn der Beitragsschuldner nicht selbst Geschädigter ist, braucht es die Weitergabe des Abgabenvorteils an den Geschädigten (`katastrophe_weitergabe`).
* **„soweit für diese Abfälle bereits ein Altlastenbeitrag entrichtet wurde“: die Ausnahme ist teilweise (Abs 2 Z 2):** Für die Masse, für die schon der Altlastenbeitrag bezahlt wurde, entfällt er; für den Rest fällt er an (`bereits_entrichtet_teilweise`, Beitrag nie höher als ohne Anrechnung, `bereits_entrichtet_nie_mehr`).
* **Aushub bis 30 Volumsprozent mineralische Fremdbestandteile ist beitragsfrei, bei 30,1 Volumsprozent nicht** (`aushub_5a_grenze`), aber nur auf einer genehmigten Deponie und unter den Grenzwerten der Deponieverordnung 2008.

**Annahmen:** (1) Alle Voraussetzungen sind **Eingaben ohne Voreinstellung** (`Bool` oder Volumspromille); das Modell prüft die Grenzwerte der Deponieverordnung 2008, die Bestätigung der Gemeinde und den Nachweis nach Abs 5 nicht. (2) Volumsprozent in Volumspromille (30 vH sind 300 Promille); Grenzwerte „nicht mehr als“ sind `≤`. (3) „Überwiegender Anteil“ ist als Eingabe `ueberwiegendVerwertet` gegeben (mehr als die Hälfte, Wortlaut ohne Zahl).
(4) Die Masse nach Abs 3b ist die Masse, die von einer Liegenschaft stammt und abgelagert wird, in Kilogramm (200 Tonnen sind 200 000 kg). (5) Die Beitragsfreiheit nach Abs 2 Z 2 wird massenbezogen gerechnet (Rohgewicht minus bereits verbeitragtes Rohgewicht, nicht unter null).

## Nicht modelliert

* Abs 1a Z 1 (Berge und Abraum nach dem Mineralrohstoffgesetz), Z 3 (Sprengstoffabfälle), Z 4 (Aushub im Einklang mit dem Bundes-Abfallwirtschaftsplan), Z 6 und 6a (Recycling-Baustoffe), Z 7 bis 9 (Abfälle für die Verbrennung), Z 10 (Rückstände aus Verbrennungsanlagen), Z 11 (Stahlwerksschlacken); Abs 3a (Rekultivierungsschicht, temporäre Oberflächenabdeckung) und Abs 3c (Recycling-Baustoffe für Deponiebauteile).
* Der Nachweis nach Abs 5, die Bestätigungen der Gemeinde, die Weiterverrechnung des Abgabenvorteils, die Feststellung durch Bescheid (§ 10).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ALSAG.Befreiungen

open Beitrag

/-- § 3 Abs 1a Z 5a: Aushubmaterial aus natürlich gewachsenem Boden mit höchstens 30 Volumsprozent mineralischen und drei Volumsprozent organischen bodenfremden Bestandteilen (Angaben in Volumspromille), unter drei Voraussetzungen a) bis c). -/
structure Aushub5a where
  /-- Mineralische bodenfremde Bestandteile in Volumspromille (30 Volumsprozent sind 300). -/
  mineralPromille : Nat
  /-- Organische bodenfremde Bestandteile in Volumspromille (drei Volumsprozent sind 30). -/
  organischPromille : Nat
  /-- lit a: Die bodenfremden Bestandteile waren schon vor der Aushub- oder Abräumtätigkeit im Boden oder Untergrund. -/
  schonImBoden : Bool
  /-- lit b: Die Grenzwerte einer Bodenaushub-, Inertabfall- oder Baurestmassendeponie sind eingehalten. -/
  grenzwerteEingehalten : Bool
  /-- lit c: Das Material wird auf einer dafür genehmigten Deponie abgelagert. -/
  genehmigteDeponie : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 1a Z 5a: Die Ausnahme gilt, wenn beide Grenzen eingehalten sind (`≤`, „nicht mehr als“) und a) bis c) zutreffen. -/
def aushub5aBefreit (a : Aushub5a) : Bool :=
  decide (a.mineralPromille ≤ 300) && decide (a.organischPromille ≤ 30) && a.schonImBoden && a.grenzwerteEingehalten && a.genehmigteDeponie

/-- § 3 Abs 1a Z 5b: Tunnelaushub (höchstens zehn Volumsprozent Spritzbeton, höchstens ein Volumsprozent organische Bestandteile) oder Gleisaushub (höchstens 20 Volumsprozent Gleisschotter); Angaben in Volumspromille. -/
inductive Aushub5b where
  /-- Aushubmaterial von Tunnelbauvorhaben. -/
  | tunnel (spritzbetonPromille organischPromille : Nat)
  /-- Gleisaushubmaterial. -/
  | gleis (gleisschotterPromille : Nat)
  deriving DecidableEq, Repr

/-- § 3 Abs 1a Z 5b: Die Ausnahme gilt, wenn die Anteile eingehalten sind, die Grenzwerte der Baurestmassendeponie eingehalten sind und das Material auf einer genehmigten Deponie abgelagert wird. -/
def aushub5bBefreit (a : Aushub5b) (grenzwerteEingehalten genehmigteDeponie : Bool) : Bool :=
  (match a with
    | .tunnel spritz organ => decide (spritz ≤ 100) && decide (organ ≤ 10)
    | .gleis schotter => decide (schotter ≤ 200)) && grenzwerteEingehalten && genehmigteDeponie

/-- § 3 Abs 3b: Abfälle aus Abbruchmaßnahmen, die auf einer Inertabfalldeponie abgelagert werden dürfen, unter fünf Voraussetzungen. -/
structure Abbruch where
  /-- Z 1 lit a: Die Gemeinde bestätigt, dass das Gebäude in den wesentlichen Teilen vor 1955 errichtet wurde. -/
  vor1955Bestaetigt : Bool
  /-- Z 1 lit b: Der überwiegende Anteil der Abbruchabfälle wurde einer Verwertung zugeführt (Annahme 3). -/
  ueberwiegendVerwertet : Bool
  /-- Z 2: Die abzulagernde Masse, die von einer Liegenschaft stammt, in Kilogramm. -/
  masseKg : Nat
  /-- Z 3: Der Abgabenvorteil wird nachweislich an den Bauherrn weitergegeben. -/
  vorteilWeitergegeben : Bool
  /-- Die Abfälle dürfen auf einer Inertabfalldeponie abgelagert werden. -/
  inertabfalldeponieZulaessig : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 3b: Die Ausnahme gilt, wenn alle Voraussetzungen vorliegen und die Masse 200 Tonnen (200 000 kg) nicht überschreitet (`≤`). -/
def abbruchBefreit (a : Abbruch) : Bool :=
  a.vor1955Bestaetigt && a.ueberwiegendVerwertet && decide (a.masseKg ≤ 200000) && a.vorteilWeitergegeben && a.inertabfalldeponieZulaessig

/-- § 3 Abs 4: Abfälle, die nachweislich und unmittelbar durch Katastrophenereignisse angefallen sind. -/
structure Katastrophe where
  /-- Die Abfälle sind nachweislich und unmittelbar durch ein Katastrophenereignis angefallen. -/
  nachweislichUnmittelbar : Bool
  /-- Die Bestätigung der Gemeinde, in der das Ereignis stattgefunden hat, liegt vor und weist die unmittelbare Verursachung aus. -/
  gemeindeBestaetigung : Bool
  /-- Der Beitragsschuldner ist selbst Geschädigter der Katastrophenereignisse. -/
  schuldnerSelbstGeschaedigt : Bool
  /-- Der Abgabenvorteil wird an den Geschädigten weitergegeben. -/
  vorteilAnGeschaedigtenWeitergegeben : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 4: Die Ausnahme erfasst das Ablagern (Z 1), das Verbrennen (Z 2) und das Befördern (Z 4), nicht die Herstellung von Ersatzbrennstoffen (Z 3) und nicht den Hochofen (Z 3a). -/
def katastropheAnwendbar : Taetigkeit → Bool
  | .imInland (.ablagernDeponie _) => true
  | .imInland (.ablagernSonst _) => true
  | .imInland .verbrennen => true
  | .imInland .ersatzbrennstoff => false
  | .imInland .hochofen => false
  | .befoerdernInsAusland _ => true

/-- § 3 Abs 4: Beitragsfrei, wenn die Ausnahme für die Tätigkeit gilt, die Abfälle nachweislich und unmittelbar angefallen sind, die Bestätigung der Gemeinde vorliegt und, falls der Schuldner nicht selbst Geschädigter ist, der Abgabenvorteil weitergegeben wird. -/
def katastropheBefreit (t : Taetigkeit) (k : Katastrophe) : Bool :=
  katastropheAnwendbar t && k.nachweislichUnmittelbar && k.gemeindeBestaetigung && (k.schuldnerSelbstGeschaedigt || k.vorteilAnGeschaedigtenWeitergegeben)

/-- Der geltend gemachte Fall einer Ausnahme (alle Angaben sind Eingaben). -/
inductive Fall where
  /-- Keine Ausnahme geltend gemacht. -/
  | keine
  /-- Abs 2 Z 1: Umlagern von Abfällen innerhalb einer Deponie. -/
  | umlagernInDeponie
  /-- Abs 2 Z 2: Für die Masse `kg` (Rohgewicht) wurde bereits ein Altlastenbeitrag entrichtet. -/
  | bereitsEntrichtet (kg : Nat)
  /-- Abs 1a Z 5a. -/
  | aushub5a (a : Aushub5a)
  /-- Abs 1a Z 5b mit den Angaben „Grenzwerte eingehalten“ und „genehmigte Deponie“. -/
  | aushub5b (a : Aushub5b) (grenzwerteEingehalten genehmigteDeponie : Bool)
  /-- Abs 3b. -/
  | abbruch (a : Abbruch)
  /-- Abs 4. -/
  | katastrophe (k : Katastrophe)
  /-- Eine andere Ausnahme des Abs 1a, 3a oder 3c: Voraussetzungen nicht modelliert. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Das Ergebnis: Beitrag, beitragsfrei, kein Satz modelliert oder Ausnahme nicht modelliert. „Nicht modelliert“ ist weder „beitragsfrei“ noch „beitragspflichtig“. -/
inductive Ergebnis where
  /-- Der Beitrag in Cent. -/
  | beitrag (cent : Nat)
  /-- Von der Beitragspflicht ausgenommen. -/
  | beitragsfrei
  /-- Für das Jahr oder den Vorgang ist kein Satz modelliert. -/
  | satzNichtModelliert
  /-- Die geltend gemachte Ausnahme wird nicht modelliert. -/
  | ausnahmeNichtModelliert
  deriving DecidableEq, Repr

/-- § 3 Abs 2 Z 2: Die beitragspflichtige Masse in kg nach Abzug der Masse, für die schon ein Beitrag entrichtet wurde (nicht unter null). -/
def beitragspflichtigeMasse (rohKg bereitsKg : Nat) : Nat := rohKg - bereitsKg

/-- Der Beitrag mit Ausnahme: zuerst die Tätigkeit (`beitrag`), dann die Ausnahme (Stammrechtssatz Ra 2019/13/0080). Wo die Voraussetzungen einer modellierten Ausnahme nicht erfüllt sind, gilt der Beitrag (ohne Ausnahme). -/
def ergebnis (jahr : Nat) (t : Taetigkeit) (rohKg : Nat) (f : Fall) : Ergebnis :=
  let ohneAusnahme : Ergebnis :=
    match beitrag jahr t rohKg with
    | some c => .beitrag c
    | none => .satzNichtModelliert
  match f with
  | .keine => ohneAusnahme
  | .umlagernInDeponie => .beitragsfrei
  | .bereitsEntrichtet kg =>
    match beitrag jahr t (beitragspflichtigeMasse rohKg kg) with
    | some c => if beitragspflichtigeMasse rohKg kg = 0 then .beitragsfrei else .beitrag c
    | none => .satzNichtModelliert
  | .aushub5a a => if aushub5aBefreit a then .beitragsfrei else ohneAusnahme
  | .aushub5b a g d => if aushub5bBefreit a g d then .beitragsfrei else ohneAusnahme
  | .abbruch a => if abbruchBefreit a then .beitragsfrei else ohneAusnahme
  | .katastrophe k => if katastropheBefreit t k then .beitragsfrei else ohneAusnahme
  | .sonstige => .ausnahmeNichtModelliert

/-! ## Beispiele und Sätze -/

/-- Abs 3b, Grenze: genau 200 Tonnen sind ausgenommen, 200 Tonnen und 1 kg nicht („nicht überschreitet“); fehlt eine Voraussetzung, gilt die Ausnahme nicht. -/
theorem abbruch_grenze :
    abbruchBefreit ⟨true, true, 200000, true, true⟩ = true ∧ abbruchBefreit ⟨true, true, 200001, true, true⟩ = false ∧
    abbruchBefreit ⟨false, true, 100, true, true⟩ = false ∧ abbruchBefreit ⟨true, false, 100, true, true⟩ = false ∧
    abbruchBefreit ⟨true, true, 100, false, true⟩ = false ∧ abbruchBefreit ⟨true, true, 100, true, false⟩ = false := by decide

/-- Befund: Die Ausnahme nach Abs 3b gilt nie für mehr als 200 Tonnen (jede Masse über 200 000 kg nimmt die ganze Menge aus der Ausnahme). -/
theorem abbruch_nie_ueber_200_tonnen (a : Abbruch) (h : 200000 < a.masseKg) : abbruchBefreit a = false := by
  unfold abbruchBefreit
  have : decide (a.masseKg ≤ 200000) = false := by simp; omega
  simp [this]

/-- Abs 1a Z 5a, Grenzen: 30 Volumsprozent (300 Promille) und drei Volumsprozent (30 Promille) mineralisch und organisch sind noch ausgenommen, 30,1 und 3,1 Volumsprozent nicht; ohne genehmigte Deponie keine Ausnahme. -/
theorem aushub_5a_grenze :
    aushub5aBefreit ⟨300, 30, true, true, true⟩ = true ∧ aushub5aBefreit ⟨301, 30, true, true, true⟩ = false ∧
    aushub5aBefreit ⟨300, 31, true, true, true⟩ = false ∧ aushub5aBefreit ⟨0, 0, true, true, false⟩ = false ∧
    aushub5aBefreit ⟨0, 0, false, true, true⟩ = false ∧ aushub5aBefreit ⟨0, 0, true, false, true⟩ = false := by decide

/-- Abs 1a Z 5b: Tunnelaushub bis 10 Volumsprozent Spritzbeton und 1 Volumsprozent organisch, Gleisaushub bis 20 Volumsprozent Gleisschotter. -/
theorem aushub_5b_grenze :
    aushub5bBefreit (.tunnel 100 10) true true = true ∧ aushub5bBefreit (.tunnel 101 10) true true = false ∧
    aushub5bBefreit (.tunnel 100 11) true true = false ∧ aushub5bBefreit (.gleis 200) true true = true ∧
    aushub5bBefreit (.gleis 201) true true = false ∧ aushub5bBefreit (.gleis 0) true false = false := by decide

/-- Befund: Die Katastrophenausnahme gilt für Ablagern, Verbrennen und Befördern, nicht für Ersatzbrennstoffe und Hochofen. -/
theorem katastrophe_nicht_ersatzbrennstoff (k : Katastrophe) :
    katastropheBefreit (.imInland .ersatzbrennstoff) k = false ∧ katastropheBefreit (.imInland .hochofen) k = false := by
  unfold katastropheBefreit katastropheAnwendbar
  simp

/-- Abs 4, Weitergabe: Ist der Schuldner nicht selbst Geschädigter, gilt die Beitragsfreiheit nur mit Weitergabe des Abgabenvorteils; ist er selbst geschädigt, ist die Weitergabe nicht nötig. -/
theorem katastrophe_weitergabe :
    katastropheBefreit (.imInland (.ablagernDeponie .leicht)) ⟨true, true, false, true⟩ = true ∧
    katastropheBefreit (.imInland (.ablagernDeponie .leicht)) ⟨true, true, false, false⟩ = false ∧
    katastropheBefreit (.imInland (.ablagernDeponie .leicht)) ⟨true, true, true, false⟩ = true ∧
    katastropheBefreit (.imInland (.ablagernDeponie .leicht)) ⟨true, false, true, false⟩ = false ∧
    katastropheBefreit (.imInland .verbrennen) ⟨true, true, true, false⟩ = true ∧
    katastropheBefreit (.befoerdernInsAusland .verbrennen) ⟨true, true, true, false⟩ = true := by decide

/-- Abs 2 Z 2: Wurde für 600 kg von 1 254 kg schon der Beitrag entrichtet, fällt er für die restlichen 654 kg (eine angefangene Tonne) an; war alles verbeitragt, ist der Beitrag null und der Ausgang `beitragsfrei`. -/
theorem bereits_entrichtet_teilweise :
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 1254 (.bereitsEntrichtet 600) = .beitrag 1060 ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 1254 (.bereitsEntrichtet 1254) = .beitragsfrei ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 1254 (.bereitsEntrichtet 2000) = .beitragsfrei ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 1254 (.bereitsEntrichtet 0) = .beitrag 2120 := by decide

/-- Befund: Die Anrechnung eines bereits entrichteten Beitrags macht den Beitrag nie höher (für jede Menge und jede bereits verbeitragte Masse, soweit ein Satz modelliert ist). -/
theorem bereits_entrichtet_nie_mehr (jahr : Nat) (t : Taetigkeit) (rohKg kg : Nat) :
    ∀ x y, beitrag jahr t rohKg = some x → beitrag jahr t (beitragspflichtigeMasse rohKg kg) = some y → y ≤ x := by
  intro x y hx hy
  unfold beitrag at hx hy
  cases hs : satz jahr t with
  | none => simp [hs] at hx
  | some s =>
    simp only [hs, Option.map_some, Option.some.injEq] at hx hy
    rw [← hx, ← hy]
    unfold beitragspflichtigeMasse tonnen
    exact Nat.mul_le_mul_left _ (Nat.div_le_div_right (by omega))

/-- Jeder Ausgang von `ergebnis` (Nicht-Leerheit): Beitrag, beitragsfrei (Umlagern in der Deponie, Abbruch, Katastrophe, Aushub), Satz nicht modelliert (vor 2008) und Ausnahme nicht modelliert. -/
theorem ergebnis_alle_ausgaenge :
    ergebnis 2026 (.imInland (.ablagernDeponie .reststoff)) 2500 .keine = .beitrag (3 * 2370) ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .reststoff)) 2500 .umlagernInDeponie = .beitragsfrei ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 150000 (.abbruch ⟨true, true, 150000, true, true⟩) = .beitragsfrei ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 250000 (.abbruch ⟨true, true, 250000, true, true⟩) = .beitrag (250 * 1060) ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 2500 (.katastrophe ⟨true, true, true, false⟩) = .beitragsfrei ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 2500 (.aushub5a ⟨250, 20, true, true, true⟩) = .beitragsfrei ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 2500 (.aushub5a ⟨350, 20, true, true, true⟩) = .beitrag (3 * 1060) ∧
    ergebnis 2007 (.imInland (.ablagernDeponie .leicht)) 2500 .keine = .satzNichtModelliert ∧
    ergebnis 2026 (.imInland (.ablagernSonst .uebrige)) 2500 .sonstige = .ausnahmeNichtModelliert := by decide

/-- Befund: Eine nicht modellierte Ausnahme liefert weder einen Beitrag noch „beitragsfrei“ (für jedes Jahr, jede Tätigkeit und jede Menge). -/
theorem sonstige_ehrlich (jahr : Nat) (t : Taetigkeit) (kg : Nat) : ergebnis jahr t kg .sonstige = .ausnahmeNichtModelliert := rfl

end AustrianLawLean.ALSAG.Befreiungen
