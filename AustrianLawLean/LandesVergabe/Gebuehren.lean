import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vergaberechtsschutz: Gebührenersatz und Mutwillensstrafen, gemeinsamer Rahmen

Keine Rechtsauskunft. Siehe README.

Fassung: Die Wortlaute stehen in den Modulen der Länder (`KtnVergRSG.Gebuehren`, `SbgVergKG.Gebuehren`, `BgldVergRSG.Gebuehren`,
`StmkVergRSG.Gebuehren`, `VbgVergNG.Gebuehren`); dieses Modul führt nur, was in mehreren Ländern gleich lautet:

* Gebührenersatz für den Hauptantrag: Anspruch, wenn der Antragsteller auch nur teilweise obsiegt, ferner wenn er während des
  anhängigen Verfahrens klaglos gestellt wird.
* Gebührenersatz für die einstweilige Verfügung: nur, wenn dem Nachprüfungsantrag stattgegeben oder der Antragsteller klaglos
  gestellt wird und dem Antrag auf einstweilige Verfügung stattgegeben wurde (oder, im Fall der Klaglosstellung, stattzugeben
  gewesen wäre) oder er nur wegen einer Interessenabwägung abgewiesen wurde (in Kärnten und Salzburg auch: im Fall der
  Klaglosstellung abzuweisen gewesen wäre).
* Mutwillensstrafe: höchstens ein Prozent des geschätzten Auftragswerts, gedeckelt durch einen Höchstbetrag.

## Geltungsbeginn

Dieses Modul führt keine eigene Rechtsnorm mit Geltungsbeginn, sondern den Rahmen, den die Länder gemeinsam haben; seine
Funktionen kennen daher kein Datum. Den Stichtag prüfen die Funktionen der Länder (Parameter `eingeleitet`): K-VergRG 2018 ab
18. Dezember 2018 (§ 33), S.VKG 2018 ab 28. August 2018 (§ 30), Bgld. VergRSG in der modellierten Fassung ab 22. August 2018
(§§ 25, 26), StVergRG 2018 ab 10. Juli 2018 (§§ 36, 37), Vorarlberg ab 21. August 2018 (§ 25). Für früher eingeleitete
Vergabeverfahren geben sie `none`. Wer den Rahmen unmittelbar anwendet, muss den Stichtag selbst prüfen.

## Rechtsprechung

* VwGH Ro 2021/04/0036, 28. März 2023, zu § 11 Salzburger Vergabekontrollgesetz 2018: ECLI:AT:VWGH:2023:RO2021040036.J02:
  Beim Ersatz wegen Klaglosstellung muss der Antrag für das Vorgehen des Auftraggebers ursächlich und die Gebühr zur
  zweckentsprechenden Rechtsverfolgung notwendig gewesen sein; die Notwendigkeit ist für Nachprüfungsantrag und einstweilige
  Verfügung getrennt zu beurteilen.
  ECLI:AT:VWGH:2023:RO2021040036.J05: »Auch wenn die Prüfpflicht des VwG bei der Beurteilung der Frage, ob eine
  Gebührenentrichtung zur zweckentsprechenden Rechtsverfolgung notwendig gewesen ist, nicht überspannt werden darf, kann die
  Frage der (offenkundigen) Unzulässigkeit eines Nachprüfungsantrags für die Beurteilung des Gebührenersatzanspruchs infolge
  Klaglosstellung somit nicht außer Acht bleiben.«

## Spannungen

### Ersatz wegen Klaglosstellung nur bei Ursächlichkeit und Notwendigkeit
**Art:** Einschränkung

**Wortlaut:** § 11 Abs 1 S.VKG 2018: „Der Beschwerdeführer bzw die Beschwerdeführerin hat ferner Anspruch auf Ersatz seiner
bzw ihrer gemäß § 10 entrichteten Gebühren, wenn er bzw sie während des anhängigen Verfahrens klaglos gestellt wird.“
(`LSB40021351`)

**Rechtsprechung:** VwGH Ro 2021/04/0036, 28. März 2023, ECLI:AT:VWGH:2023:RO2021040036.J05: »kann die Frage der
(offenkundigen) Unzulässigkeit eines Nachprüfungsantrags für die Beurteilung des Gebührenersatzanspruchs infolge
Klaglosstellung somit nicht außer Acht bleiben«

**Modell:** `ersatzHauptVwgh` folgt dem Rechtssatz (nur für Salzburg ergangen); für die anderen Länder mit gleichem Wortlaut ist
die Übertragung eine **Analogie** (`ersatzHauptAnalogie`): ohne festgestellte Notwendigkeit ‚offen‘ statt ‚ja‘.
`klaglos_ohne_notwendigkeit` zeigt den Unterschied zum Wortlaut.

## Lesarten

* **Teilweise Stattgebung in Abs 2:** Abs 2 spricht von der Stattgebung des Nachprüfungsantrags, nicht vom auch nur
  teilweisen Obsiegen; bei teilweiser Stattgebung ist der Ersatz der Gebühr für die einstweilige Verfügung offen.
* **Entschiedene einstweilige Verfügung:** Wurde der Antrag auf einstweilige Verfügung abgewiesen (nicht nur wegen der
  Interessenabwägung), gibt es keine hypothetische Prüfung mehr; die Frage „stattzugeben gewesen wäre“ stellt sich nur, wenn
  über ihn nicht entschieden wurde.
-/

-- Modultabelle: gemeinsamer Rahmen: Gebührenersatz (Haupt- und Eilantrag) und Mutwillensstrafen im Vergaberechtsschutz | `klaglos_ohne_notwendigkeit`, `evErsatz_bgld_nur_hypothetisch_stattgeben`

namespace AustrianLawLean.LandesVergabe.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Antragsarten, für die ein Gesetz eine Gebühr nennt oder ausdrücklich keine verlangt. -/
inductive Antragsart where
  | nachpruefung
  | einstweiligeVerfuegung
  | feststellung
  | ueberfuehrung
  | erstreckung
  | verfahrenshilfe
  | unwirksamerklaerung
  deriving DecidableEq, Repr

/-- Die Lage beim Hauptantrag (Nachprüfungs- oder Feststellungsantrag). -/
structure Erfolg where
  /-- Der Antragsteller obsiegt vor dem Landesverwaltungsgericht, wenn auch nur teilweise. -/
  obsiegt : Bool
  /-- Er wurde während des anhängigen Verfahrens klaglos gestellt. -/
  klaglos : Bool
  /-- Der Antrag war für das Vorgehen des Auftraggebers ursächlich (VwGH Ro 2021/04/0036). -/
  ursaechlich : Wertung := .offen
  /-- Die Gebühr war zur zweckentsprechenden Rechtsverfolgung notwendig (VwGH Ro 2021/04/0036). -/
  notwendig : Wertung := .offen
  deriving DecidableEq, Repr

/-- Der Gebührenersatz für den Hauptantrag nach dem Wortlaut. -/
def ersatzHauptWortlaut (e : Erfolg) : Bool := e.obsiegt || e.klaglos

/-- Die Notwendigkeit beim Weg über die Klaglosstellung: nach dem Rechtssatz selbst (`vwgh = true`, Salzburg) oder als Analogie
(andere Länder): ohne feststehende Notwendigkeit ‚offen‘, nie ‚nein‘. -/
def notwendigkeit (vwgh : Bool) (n : Wertung) : Wertung :=
  if vwgh then n else
    match n with
    | .ja => .ja
    | _ => .offen

/-- Ersatz für den Hauptantrag: beim Obsiegen ‚ja‘, bei Klaglosstellung nach `notwendigkeit`, sonst ‚nein‘. -/
def ersatzHaupt (vwgh : Bool) (e : Erfolg) : Wertung :=
  if e.obsiegt then .ja
  else if e.klaglos then notwendigkeit vwgh (Wertung.und e.ursaechlich e.notwendig)
  else .nein

/-- Salzburg: nach VwGH Ro 2021/04/0036. -/
def ersatzHauptVwgh (e : Erfolg) : Wertung := ersatzHaupt true e

/-- Andere Länder mit gleichem Wortlaut: Analogie. -/
def ersatzHauptAnalogie (e : Erfolg) : Wertung := ersatzHaupt false e

/-- Wie über den Antrag auf einstweilige Verfügung entschieden wurde. -/
inductive EvAusgang where
  | stattgegeben
  /-- abgewiesen nur wegen der Interessenabwägung -/
  | nurAbwaegung
  | abgewiesen
  | nichtEntschieden
  deriving DecidableEq, Repr

/-- Wie über den Nachprüfungsantrag (Hauptantrag) entschieden wurde. -/
inductive HauptAusgang where
  | stattgegeben
  | teilweise
  | nicht
  deriving DecidableEq, Repr

/-- Die Lage beim Gebührenersatz für die einstweilige Verfügung. -/
structure EvLage where
  haupt : HauptAusgang
  /-- während des anhängigen Verfahrens klaglos gestellt -/
  klaglos : Bool
  ev : EvAusgang
  /-- Ursächlichkeit des Antrags auf einstweilige Verfügung (VwGH Ro 2021/04/0036) -/
  ursaechlich : Wertung := .offen
  /-- Notwendigkeit, für diesen Antrag gesondert zu beurteilen -/
  notwendig : Wertung := .offen
  /-- Dem Antrag wäre stattzugeben gewesen (nur bei Klaglosstellung ohne Entscheidung). -/
  waereStattzugeben : Wertung := .offen
  /-- Der Antrag wäre nur wegen der Interessenabwägung abzuweisen gewesen. -/
  waereNurAbwaegung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Erste Voraussetzung: der Nachprüfungsantrag wird stattgegeben oder der Antragsteller klaglos gestellt. Teilweise Stattgebung:
offen (Lesart). -/
def evVoraussetzung1 (vwgh : Bool) (l : EvLage) : Wertung :=
  match l.haupt with
  | .stattgegeben => .ja
  | .teilweise => if l.klaglos then Wertung.oder .offen (notwendigkeit vwgh (Wertung.und l.ursaechlich l.notwendig)) else .offen
  | .nicht => if l.klaglos then notwendigkeit vwgh (Wertung.und l.ursaechlich l.notwendig) else .nein

/-- Zweite Voraussetzung. `mitAbweisungHypothese` nennt die Variante „oder im Fall der Klaglosstellung abzuweisen gewesen wäre“
(Kärnten, Salzburg). -/
def evVoraussetzung2 (mitAbweisungHypothese : Bool) (l : EvLage) : Wertung :=
  match l.ev with
  | .stattgegeben => .ja
  | .nurAbwaegung => .ja
  | .abgewiesen => .nein
  | .nichtEntschieden =>
    if l.klaglos then
      if mitAbweisungHypothese then Wertung.oder l.waereStattzugeben l.waereNurAbwaegung else l.waereStattzugeben
    else .nein

/-- Gebührenersatz für die einstweilige Verfügung: beide Voraussetzungen („nur dann, wenn“). -/
def evErsatz (vwgh mitAbweisungHypothese : Bool) (l : EvLage) : Wertung :=
  Wertung.und (evVoraussetzung1 vwgh l) (evVoraussetzung2 mitAbweisungHypothese l)

/-- Die Höchstgrenze der Mutwillensstrafe in Cent: ein Prozent des geschätzten Auftragswerts (abgerundet auf Cent),
höchstens `deckelCent`. -/
def mutwillenHoechstCent (auftragswertCent deckelCent : Nat) : Nat := min (auftragswertCent / 100) deckelCent

/-- Die Höchstgrenze übersteigt weder ein Prozent noch den Deckel. -/
theorem mutwillenHoechstCent_le (w d : Nat) : mutwillenHoechstCent w d * 100 ≤ w ∧ mutwillenHoechstCent w d ≤ d := by
  unfold mutwillenHoechstCent
  omega

/-- Bis zum Auftragswert, dessen ein Prozent der Deckel ist, gilt das Prozent, darüber der Deckel. -/
theorem mutwillenHoechstCent_grenze (w d : Nat) :
    (w / 100 ≤ d → mutwillenHoechstCent w d = w / 100) ∧ (d ≤ w / 100 → mutwillenHoechstCent w d = d) := by
  unfold mutwillenHoechstCent
  omega

/-- 1.999.999,99 Euro Auftragswert: 19.999,99 Euro; ab 2.000.000 Euro gelten 20.000 Euro. -/
example : mutwillenHoechstCent 199999999 2000000 = 1999999 ∧ mutwillenHoechstCent 200000000 2000000 = 2000000 ∧
    mutwillenHoechstCent 900000000 2000000 = 2000000 := by decide +kernel

/-- Obsiegen genügt ohne jede Wertung. -/
theorem obsiegt_ersetzt (vwgh : Bool) (e : Erfolg) (h : e.obsiegt = true) : ersatzHaupt vwgh e = .ja := by
  simp [ersatzHaupt, h]

/-- Ohne Obsiegen und ohne Klaglosstellung gibt es keinen Ersatz. -/
theorem weder_obsiegt_noch_klaglos (vwgh : Bool) (e : Erfolg) (h : e.obsiegt = false) (k : e.klaglos = false) :
    ersatzHaupt vwgh e = .nein := by
  simp [ersatzHaupt, h, k]

/-- Klaglos gestellt, aber der Antrag offenkundig nicht notwendig: Der Wortlaut ersetzt, nach dem Rechtssatz (Salzburg) nicht,
in der Analogie bleibt es offen. -/
theorem klaglos_ohne_notwendigkeit :
    ersatzHauptWortlaut ⟨false, true, .ja, .nein⟩ = true ∧ ersatzHauptVwgh ⟨false, true, .ja, .nein⟩ = .nein ∧
      ersatzHauptAnalogie ⟨false, true, .ja, .nein⟩ = .offen := by decide +kernel

/-- Ohne feststehende Ursächlichkeit genügt die Notwendigkeit nicht. -/
example : ersatzHauptVwgh ⟨false, true, .offen, .ja⟩ = .offen ∧ ersatzHauptVwgh ⟨false, true, .nein, .ja⟩ = .nein := by decide +kernel

example : ersatzHaupt true ⟨false, true, .ja, .ja⟩ = .ja ∧ ersatzHaupt false ⟨false, true, .ja, .ja⟩ = .ja ∧
    ersatzHaupt true ⟨false, true, .offen, .offen⟩ = .offen ∧ ersatzHaupt false ⟨true, false, .ja, .nein⟩ = .ja := by decide +kernel

/-- Ohne Stattgebung und ohne Klaglosstellung wird die Gebühr für die einstweilige Verfügung nicht ersetzt, auch wenn sie
erlassen wurde. -/
theorem evErsatz_ohne_hauptantrag (vwgh m : Bool) (l : EvLage) (h : l.haupt = .nicht) (k : l.klaglos = false) :
    evErsatz vwgh m l = .nein := by
  simp [evErsatz, evVoraussetzung1, h, k, Wertung.und]

/-- Eine aus anderen Gründen abgewiesene einstweilige Verfügung wird nie ersetzt. -/
theorem evErsatz_abgewiesen (vwgh m : Bool) (l : EvLage) (h : l.ev = .abgewiesen) : evErsatz vwgh m l = .nein := by
  unfold evErsatz evVoraussetzung2
  rw [h]
  cases evVoraussetzung1 vwgh l <;> rfl

/-- Die einstweilige Verfügung erlassen und dem Antrag stattgegeben: Ersatz. Nur wegen der Interessenabwägung abgewiesen:
ebenso. Bei teilweiser Stattgebung: offen. -/
example :
    evErsatz false false ⟨.stattgegeben, false, .stattgegeben, .offen, .offen, .offen, .offen⟩ = .ja ∧
    evErsatz false false ⟨.stattgegeben, false, .nurAbwaegung, .offen, .offen, .offen, .offen⟩ = .ja ∧
    evErsatz false false ⟨.teilweise, false, .stattgegeben, .offen, .offen, .offen, .offen⟩ = .offen ∧
    evErsatz false false ⟨.stattgegeben, false, .nichtEntschieden, .offen, .offen, .ja, .offen⟩ = .nein ∧
    evErsatz true true ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .ja, .offen⟩ = .ja := by decide +kernel

/-- Klaglos gestellt, über die einstweilige Verfügung nicht entschieden, sie wäre nur wegen der Interessenabwägung abzuweisen
gewesen: In Kärnten und Salzburg ist zu ersetzen, im Burgenland und in der Steiermark nicht (dort fehlt diese Variante). -/
theorem evErsatz_bgld_nur_hypothetisch_stattgeben :
    evErsatz true true ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = .ja ∧
    evErsatz false false ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = .nein := by decide +kernel

end AustrianLawLean.LandesVergabe.Gebuehren
