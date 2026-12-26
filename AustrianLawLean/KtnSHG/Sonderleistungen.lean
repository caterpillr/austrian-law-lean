import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.Grundlagen.Wertung
/-!
# K-SHG 2021: Härtefälle, Krankenversicherung, Alterssicherung, Gewaltschutz, Schulden, Wohnungslosigkeit (§§ 15 bis 20, § 21 Abs 1)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 15
(`LKT40019899`; davor `LKT40015154`), § 16 (`LKT40015155`), § 17 (`LKT40015156`), § 18 (`LKT40015157`), § 19
(`LKT40015158`), § 20 (`LKT40015159`), § 21 (`LKT40019900`).

Zitate (wörtlich, Auszüge):
* **§ 15:** „soweit der tatsächliche Bedarf durch pauschalierte Leistungen nach § 12 nicht abgedeckt ist und dies im Einzelfall
  nachgewiesen wird.“
* **§ 16 Abs 1 (Auszug):** „die Beiträge für die Einbeziehung in die gesetzliche Krankenversicherung“
* **§ 16 Abs 2 (Auszug):** „in jenem Ausmaß zu erbringen, wie sie Bezieher einer Ausgleichszulage aus der Pensionsversicherung“
* **§ 16 Abs 5 (Auszug):** „Besteht ein besonderer Bedarf und sind diese nicht schon von Abs. 1 erfasst“
* **§ 17 (Auszug):** „wenn dadurch zu erwarten ist, dass die soziale Notlage dauerhaft überwunden werden kann.“
* **§ 18 Abs 1 Satz 1 (Auszug):** „soweit keine Maßnahmen nach dem Kärntner Kinder- und Jugendhilfegesetz in Betracht kommen“
* **§ 21 Abs 1:** „Ein Rechtsanspruch besteht auf Leistungen nach § 12 sowie auf Leistungen nach § 16 Abs. 1 und 2.“
* **§ 6 Abs 8 (seit 1. Mai 2023, `LKT40018058`, jetzt `LKT40019895`):** „abweichend von § 21 Abs. 1 Leistungen nach §§ 12 und 16 Abs. 1 und 2
  im Wege der Privatwirtschaftsverwaltung zuzuerkennen sind und abweichend von § 25 Abs. 5 Ersatzansprüche im Zivilrechtsweg
  geltend zu machen sind.“

## Geltungsbeginn
Seit 1. Jänner 2021; davor `none`. § 15 erlaubte bis 31. Dezember 2024 die zusätzlichen Leistungen nur „in Form zusätzlicher
Sachleistungen“ (`LKT40015154`), seit 1. Jänner 2025 auch als Geld. § 14 (Heizzuschuss) ist seit 1. April 2025 entfallen
(`LKT40019898`; Art. V Abs. 3 LGBl. Nr. 82/2024: für anhängige Verfahren gilt die frühere Fassung).

## Rechtsprechung
Abgefragt am 26. 12. 2026 unter „SHG Krnt 2021“ beim LVwG Kärnten: zu §§ 15, 16 keine Treffer. Zu §§ 17 bis 20 nicht
eigens abgefragt; unter den in `KtnSHG.Fassungen` genannten Entscheidungen haben wir keine dazu gefunden.

## Befunde
* **Zusätzliche Härtefall-Leistungen gab es bis Ende 2024 nur als Sachleistung (`haertefall_fassung`).**
* **Ein Rechtsanspruch besteht nur auf Leistungen nach § 12 und § 16 Abs 1 und 2 (`rechtsanspruch_nur_drei`, ausgewiesen):** Härtefall, Alterssicherung,
  Gewaltschutz, Schuldnerberatung und Wohnmöglichkeiten sind Befugnisse.

## Nicht modelliert
* Die Höhe der zusätzlichen Leistungen außer der Deckung durch § 12 (`haertefallHoechstens`); die Pflicht zur Anonymität des § 18
  Abs 2; die Leistungen nach § 16a (`KtnSHG.Verfahren.ueberbrueckung`).
* Ob ein Härtefall „notwendig“ macht, ob sich die Notlage dauerhaft überwinden lässt, wer Gewalt ausgesetzt ist: Wertungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 15 bis 20, 21 Abs 1 K-SHG 2021 (Härtefall, Krankenversicherung, Gewaltschutz, Rechtsanspruch) | `haertefall_fassung`, `haertefall_voraussetzungen`
namespace AustrianLawLean.KtnSHG.Sonderleistungen
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG.Fassungen

/-- Die Leistungen der §§ 12 bis 20. -/
inductive Leistung where
  | lebensunterhalt12
  /-- § 14 (Heizzuschuss), seit 1. April 2025 entfallen. -/
  | heizzuschuss14
  | haertefall15
  /-- § 16 Abs 1: Beiträge zur Krankenversicherung. -/
  | kvBeitrag16
  /-- § 16 Abs 2: Leistungen bei Krankheit, Schwangerschaft, Entbindung. -/
  | krankheit16
  /-- § 16 Abs 3 bis 5. -/
  | weitereGesundheit16
  | ueberbrueckung16a
  | alterssicherung17
  | gewalt18
  | schulden19
  | wohnungslos20
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Besteht ein Rechtsanspruch? `ausAbs7`: Die Leistung geht an eine Person nach § 6 Abs 7; dann werden auch diese
Leistungen nur im Weg der Privatwirtschaftsverwaltung zuerkannt (§ 6 Abs 8, seit 1. Mai 2023). -/
def rechtsanspruch (l : Leistung) (ausAbs7 : Bool) : Bool :=
  !ausAbs7 && match l with
    | .lebensunterhalt12 | .kvBeitrag16 | .krankheit16 => true
    | _ => false

/-- Ausgewiesen (entfaltet die Definition): Der Anspruch besteht genau in den drei Fällen, und nie nach § 6 Abs 7. -/
theorem rechtsanspruch_nur_drei (l : Leistung) :
    (rechtsanspruch l false = true ↔ l = .lebensunterhalt12 ∨ l = .kvBeitrag16 ∨ l = .krankheit16) ∧
    rechtsanspruch l true = false := by
  cases l <;> decide

example : rechtsanspruch .haertefall15 false = false ∧ rechtsanspruch .krankheit16 false = true ∧
    rechtsanspruch .lebensunterhalt12 true = false := by decide

/-- Form einer zusätzlichen Leistung. -/
inductive Form where
  | geld
  | sach
  deriving DecidableEq, Repr

/-- § 15: Darf eine zusätzliche Härtefall-Leistung gewährt werden? `notwendig` = zur Vermeidung besonderer Härtefälle nötig;
    `durchPauschaleGedeckt` = der Bedarf ist durch die Pauschalen nach § 12 gedeckt; `nachgewiesen` = im Einzelfall nachgewiesen.
    Bis Ende 2024 nur als Sachleistung. `none` vor 2021. -/
def haertefall (stichtag : Datum) (form : Form) (notwendig : Wertung) (durchPauschaleGedeckt nachgewiesen : Bool) : Option Wertung :=
  (fassung stichtag).map (fun f =>
    und (ofBool ((f == .novelle2025 || form == .sach) && !durchPauschaleGedeckt && nachgewiesen)) notwendig)

theorem haertefall_fassung :
    haertefall ⟨2024, 12, 31⟩ .geld ja false true = some nein ∧ haertefall ⟨2025, 1, 1⟩ .geld ja false true = some ja ∧
    haertefall ⟨2024, 12, 31⟩ .sach ja false true = some ja ∧ haertefall ⟨2020, 12, 31⟩ .sach ja false true = none := by decide

theorem haertefall_voraussetzungen :
    haertefall ⟨2026, 1, 1⟩ .geld ja true true = some nein ∧ haertefall ⟨2026, 1, 1⟩ .geld ja false false = some nein ∧
    haertefall ⟨2026, 1, 1⟩ .geld offen false true = some offen ∧ haertefall ⟨2026, 1, 1⟩ .sach nein false true = some nein := by decide

/-- § 15: Höchstens die außerordentlichen Kosten, die die Pauschale nach § 12 nicht deckt (nach dem Wort „soweit“). -/
def haertefallHoechstens (kostenCent durchPauschaleCent : Nat) : Nat := kostenCent - durchPauschaleCent

theorem hoechstens_grenze : haertefallHoechstens 50000 50000 = 0 ∧ haertefallHoechstens 50001 50000 = 1 := by decide

/-- § 16 Abs 1 und 2: Welche Krankenversorgung? Wer Leistungen nach § 12 bezieht, für den zahlt das Land die Beiträge; andere
    erhalten bei Krankheit, Schwangerschaft oder Entbindung die Leistungen im Ausmaß der Bezieher einer Ausgleichszulage (`none`:
    weder das eine noch das andere). Die Bestimmung betrifft Hilfe Suchende; diese Voraussetzung ist angenommen. -/
def krankenversorgung (stichtag : Datum) (bezieht12 krankOderSchwangerOderEntbindung : Bool) : Option Leistung :=
  match fassung stichtag with
  | none => none
  | some _ => if bezieht12 then some .kvBeitrag16 else if krankOderSchwangerOderEntbindung then some .krankheit16 else none

theorem krankenversorgung_faelle :
    krankenversorgung ⟨2026, 1, 1⟩ true false = some .kvBeitrag16 ∧ krankenversorgung ⟨2026, 1, 1⟩ false true = some .krankheit16 ∧
    krankenversorgung ⟨2026, 1, 1⟩ false false = none ∧ krankenversorgung ⟨2020, 12, 31⟩ true true = none := by decide

/-- § 16 Abs 3: Darf das Land Beiträge für eine Selbstversicherung übernehmen? `besser` = den Zielen und den Grundsätzen der
    Zweckmäßigkeit, Sparsamkeit und Wirtschaftlichkeit wird besser entsprochen. Ausgewiesen: gibt die Eingabe weiter. -/
def selbstversicherung (stichtag : Datum) (besser : Wertung) : Option Wertung :=
  (fassung stichtag).map (fun _ => besser)

/-- § 16 Abs 4: Schwangerschaft oder Entbindung erlaubt Geld- oder Sachleistungen. Ausgewiesen: gibt die Eingabe weiter. -/
def schwangerschaftsLeistung (stichtag : Datum) (schwangerOderEntbindung : Bool) : Option Bool :=
  (fassung stichtag).map (fun _ => schwangerOderEntbindung)

/-- § 16 Abs 5: Heilmittel, Heilbehelfe und Hilfsmittel darf das Land bei besonderem Bedarf leisten, wenn sie nicht schon von
    Abs 1 erfasst sind. -/
def heilmittel (stichtag : Datum) (besondererBedarf : Wertung) (vonAbs1Erfasst : Bool) : Option Wertung :=
  (fassung stichtag).map (fun _ => und (ofBool (!vonAbs1Erfasst)) besondererBedarf)

theorem heilmittel_grenzen :
    heilmittel ⟨2026, 1, 1⟩ ja false = some ja ∧ heilmittel ⟨2026, 1, 1⟩ ja true = some nein ∧
    heilmittel ⟨2026, 1, 1⟩ offen false = some offen := by decide

example : selbstversicherung ⟨2026, 1, 1⟩ offen = some offen ∧ schwangerschaftsLeistung ⟨2026, 1, 1⟩ true = some true := by decide

/-- § 17: Darf das Land die Kosten für einen Anspruch auf Alterssicherung übernehmen? `dauerhaft` = dadurch ist zu erwarten,
    dass die soziale Notlage dauerhaft überwunden wird. Ausgewiesen: gibt die Eingabe weiter. -/
def alterssicherung (stichtag : Datum) (dauerhaft : Wertung) : Option Wertung :=
  (fassung stichtag).map (fun _ => dauerhaft)

/-- Wer in § 18 die Gewalt ausübt. -/
inductive Gewalt where
  | angehoerigeOderLebensgefaehrten
  | andere
  deriving DecidableEq, Repr

/-- § 18 Abs 1 Satz 1: Kann eine Wohnmöglichkeit für die gewaltbedrohte Person vorgesorgt werden? Nur bei Gewalt durch
    Angehörige oder Lebensgefährten; bei anderen Tätern sagt die Bestimmung nichts (`none`). -/
def wohnmoeglichkeit18 (stichtag : Datum) (von : Gewalt) (ausgesetzt : Wertung) : Option Wertung :=
  match fassung stichtag, von with
  | some _, .angehoerigeOderLebensgefaehrten => some ausgesetzt
  | _, _ => none

/-- § 18 Abs 1 Satz 1 Ende: Für minderjährige Kinder nur, soweit keine Maßnahmen nach dem Kinder- und Jugendhilfegesetz in
    Betracht kommen. -/
def wohnmoeglichkeit18Kind (stichtag : Datum) (von : Gewalt) (ausgesetzt kjhgMoeglich : Wertung) : Option Wertung :=
  (wohnmoeglichkeit18 stichtag von ausgesetzt).map (fun w => und w (nicht kjhgMoeglich))

theorem gewalt_kind :
    wohnmoeglichkeit18Kind ⟨2026, 1, 1⟩ .angehoerigeOderLebensgefaehrten ja nein = some ja ∧
    wohnmoeglichkeit18Kind ⟨2026, 1, 1⟩ .angehoerigeOderLebensgefaehrten ja ja = some nein ∧
    wohnmoeglichkeit18Kind ⟨2026, 1, 1⟩ .angehoerigeOderLebensgefaehrten ja offen = some offen ∧
    wohnmoeglichkeit18 ⟨2026, 1, 1⟩ .andere ja = none := by decide

/-- § 19 und § 20: Vorsorge für Beratung bei Schulden bzw. vorübergehende Wohnmöglichkeiten bei Wohnungslosigkeit. Beides sind
    Befugnisse („kann“); `betroffen` = Schuldenprobleme bzw. Wohnungslosigkeit. Ausgewiesen: gibt die Eingabe weiter. -/
def vorsorge19oder20 (stichtag : Datum) (betroffen : Wertung) : Option Wertung :=
  (fassung stichtag).map (fun _ => betroffen)

example : vorsorge19oder20 ⟨2026, 1, 1⟩ ja = some ja ∧ alterssicherung ⟨2026, 1, 1⟩ nein = some nein := by decide

end AustrianLawLean.KtnSHG.Sonderleistungen
