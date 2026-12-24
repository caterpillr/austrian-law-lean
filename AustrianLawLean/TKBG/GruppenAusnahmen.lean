import AustrianLawLean.TKBG.Gruppen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Ausnahmen zur Gruppengröße (§ 10 Abs 2 und 4 bis 7)

Wortlaut aus dem RIS, Dokumentnummer LTI40047727 (Gesetzesnummer 20000439), CC BY 4.0.

§ 10 Abs 2: „Die Teilung von Kinderbetreuungsplätzen in Kinderbetreuungsgruppen ist zulässig. In Kindergartengruppen darf diese
während des Kindergartenjahres jedoch nur nach 11.30 Uhr erfolgen. In Hortgruppen darf dadurch die Zahl der angemeldeten
Kinder 40 nicht übersteigen.“

§ 10 Abs 4: „In Kinderbetreuungsgruppen ist vorübergehend eine geringfügige Überschreitung der zulässigen Kinderhöchstzahlen um
höchstens ein Kind in Kinderkrippengruppen und höchstens zwei Kinder in Kindergarten- und Hortgruppen zulässig, wenn die
bestehenden räumlichen Voraussetzungen eine Überschreitung zulassen und a) im Hinblick auf die räumlichen oder personellen
Voraussetzungen der Kinderbetreuungseinrichtung die Führung einer weiteren Kinderbetreuungsgruppe aufgrund eines
nachweislich kurzfristigen Mehrbedarfs nicht in Betracht kommt oder b) der Erhalter dadurch die Möglichkeit hat, die
räumlichen Voraussetzungen zur Deckung des Mehrbedarfs an Kinderbetreuung zu erweitern.“

§ 10 Abs 5: „Der Erhalter hat der Landesregierung eine geplante Überschreitung der Kinderhöchstzahl im Vorhinein für jedes
Kinderbetreuungsjahr gesondert anzuzeigen und gleichzeitig die Gründe sowie die voraussichtliche Dauer der Überschreitung
bekannt zu geben. Die Landesregierung hat die beabsichtigte Überschreitung der Kinderhöchstzahl binnen zweier Monate nach dem
vollständigen Vorliegen der Anzeige zu prüfen. Ergibt sich dabei, dass die Voraussetzungen nach Abs. 4 nicht vorliegen, so ist
die Überschreitung zu untersagen.“

§ 10 Abs 6: „Erfolgt innerhalb der im Abs. 5 genannten Frist keine bescheidmäßige Erledigung der Anzeige oder stimmt die
Landesregierung schriftlich ausdrücklich zu, so gilt die Überschreitung der Kinderhöchstzahl als genehmigt.“

§ 10 Abs 7: „Um eine möglichst wohnortnahe Kinderbetreuung zu ermöglichen, ist mit Genehmigung der Landesregierung die Führung
einer Kleinkinderkrippengruppe mit mindestens fünf und höchstens sieben Kindern sowie einer Kleinkindergarten- oder
Kleinhortgruppe mit mindestens fünf und höchstens neun Kindern zulässig, wenn in einer für die Eltern angemessenen Entfernung
zum Wohnsitz oder Arbeitsplatz keine geeignete Kinderbetreuungseinrichtung erreichbar ist.“

## Geltungsbeginn

Fassung LTI40047727. Die Funktionen mit `stichtag` rechnen ab dem 24. Dezember 2026 (Tag des Modells); für frühere Tage geben
sie `offen`, weil die früheren Fassungen nicht modelliert sind.

## Lesart

* **Integrationsgruppen.** Abs 4 nennt nur Kinderkrippen-, Kindergarten- und Hortgruppen. Für Integrationsgruppen ist die
  Höchstüberschreitung im Modell nicht geregelt (`none`).
* **Frist des Abs 5.** Zwei Monate ab dem vollständigen Vorliegen der Anzeige (§ 32 Abs 2 AVG, Klemmregel). Die Frist läuft
  gegen die Behörde; ob ein Ende an einem freien Tag nach § 33 Abs 2 AVG verschoben wird, führt das Modell offen (beide Enden,
  dazwischen `offen`).
* **Genehmigungsfiktion.** Ein Untersagungsbescheid, der innerhalb der Frist erlassen (zugestellt) wird, verhindert sie. Ergeht
  innerhalb der Frist keine bescheidmäßige Erledigung, gilt die Überschreitung als genehmigt, auch wenn die Voraussetzungen des
  Abs 4 fehlen (Wortlaut der Fiktion). Die schriftliche Zustimmung wirkt jederzeit.
* **Teilung** (Abs 2): „nach 11.30 Uhr“ wird als ab 11.30 Uhr ausschließlich gelesen (ab 11.31 Uhr); eine Teilung, die um
  11.30 Uhr beginnt, ist `offen`. Außerhalb des Kindergartenjahres gilt die Zeitgrenze nicht.

## Rechtsprechung

Siehe `TKBG.Gruppen`.

## Nicht modelliert

* Abs 3 (möglichst gleich große Gruppen): kein Maß, keine Rechtsfolge.
* Wann ein Mehrbedarf „nachweislich kurzfristig“ und eine Entfernung „angemessen“ ist: Wertungen, Eingaben.
* Die Berechtigung der Krippen-Ausnahmen des Abs 1 lit a gegenüber einer Kleinkinderkrippengruppe nach Abs 7.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 2 und 4 bis 7 TKBG (Tirol): Teilung von Plätzen, vorübergehende Überschreitung, Anzeige mit Zweimonatsfrist und Genehmigungsfiktion, Kleingruppen | `teilungZulaessig`, `ueberschreitungZulaessig`, `anzeigeStand`, `kleingruppeZulaessig`

namespace AustrianLawLean.TKBG.GruppenAusnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.TKBG.Gruppen

/-- Ab diesem Tag rechnet das Modell; die früheren Fassungen sind nicht modelliert. -/
def modellBeginn : Datum := ⟨2026, 12, 24⟩

/-! ## Abs 2: Teilung von Betreuungsplätzen -/

/-- § 10 Abs 2: Ist die Teilung eines Platzes zulässig? `beginnMinute` ist der Beginn der geteilten Zeit in Minuten ab
Mitternacht, `angemeldet` die Zahl der angemeldeten Kinder der Gruppe nach der Teilung. In der Kindergartengruppe gilt während
des Kindergartenjahres die Zeitgrenze 11.30 Uhr, in der Hortgruppe die Höchstzahl 40. -/
def teilungZulaessig (g : Gruppenart) (imKindergartenjahr : Bool) (beginnMinute angemeldet : Nat) : Wertung :=
  match g with
  | .kindergarten =>
    if !imKindergartenjahr then .ja
    else if beginnMinute < 690 then .nein
    else if beginnMinute = 690 then .offen
    else .ja
  | .hort => Wertung.ofBool (decide (angemeldet ≤ 40))
  | _ => .ja

/-! ## Abs 4: vorübergehende Überschreitung -/

/-- § 10 Abs 4: um wie viele Kinder die Höchstzahl vorübergehend überschritten werden darf; `none`, wo Abs 4 die Gruppenart
nicht nennt. -/
def hoechstUeberschreitung : Gruppenart → Option Nat
  | .krippe => some 1
  | .kindergarten => some 2
  | .hort => some 2
  | _ => none

/-- Tatsachen und Wertungen zu Abs 4. -/
structure Mehrbedarf where
  /-- Die bestehenden räumlichen Voraussetzungen lassen eine Überschreitung zu. -/
  raeumlichMoeglich : Bool
  /-- Lit a: Eine weitere Gruppe kommt wegen eines nachweislich kurzfristigen Mehrbedarfs nicht in Betracht. -/
  keineWeitereGruppeKurzfristig : Wertung := .offen
  /-- Lit b: Der Erhalter kann dadurch die räumlichen Voraussetzungen zur Deckung des Mehrbedarfs erweitern. -/
  erweiterungMoeglich : Wertung := .offen

/-- § 10 Abs 4: Ist die vorübergehende Überschreitung um `ueber` Kinder materiell zulässig? Ohne Anzeige und Frist; siehe
`anzeigeStand`. -/
def ueberschreitungZulaessig (stichtag : Datum) (g : Gruppenart) (ueber : Nat) (m : Mehrbedarf) : Option Wertung :=
  (hoechstUeberschreitung g).map fun h =>
    if Datum.lt stichtag modellBeginn then .offen
    else if h < ueber || !m.raeumlichMoeglich then .nein
    else m.keineWeitereGruppeKurzfristig.oder m.erweiterungMoeglich

/-! ## Abs 5 und 6: Anzeige und Genehmigungsfiktion -/

/-- Der Stand einer angezeigten Überschreitung. -/
inductive AnzeigeStand where
  /-- Als genehmigt gilt die Überschreitung. -/
  | genehmigt
  /-- Sie ist untersagt. -/
  | untersagt
  /-- Die Frist läuft noch. -/
  | schwebend
  /-- Das Ergebnis hängt an einer offenen Frage (Fristende an einem freien Tag). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen zur Anzeige. `vollstaendig` ist der Tag, an dem die Anzeige vollständig vorliegt. -/
structure Anzeige where
  /-- Tag des vollständigen Vorliegens. -/
  vollstaendig : Datum
  /-- Tag, an dem der Untersagungsbescheid erlassen (zugestellt) wurde; `none`, wenn keiner erging. -/
  untersagungErlassen : Option Datum
  /-- Die Landesregierung hat schriftlich ausdrücklich zugestimmt. -/
  schriftlichZugestimmt : Bool

/-- Das Ende der Zweimonatsfrist des Abs 5: rechnerisch zwei Monate ab dem vollständigen Vorliegen, als `Ende` zwischen dem
rechnerischen und dem nach § 33 Abs 2 AVG verschobenen Tag (offene Lesart). -/
def fristEnde (vollstaendig : Datum) : Ende :=
  let r := vollstaendig.plusMonate 2
  Ende.aus r.toTag (fristendeAvg33 r).toTag

/-- § 10 Abs 5 und 6: der Stand der Anzeige am Tag `heute`. -/
def anzeigeStand (a : Anzeige) (heute : Datum) : AnzeigeStand :=
  if a.schriftlichZugestimmt then .genehmigt
  else
    let e := fristEnde a.vollstaendig
    match a.untersagungErlassen with
    | some u =>
      match e.rechtzeitig u.toTag with
      | .ja => .untersagt
      | .nein => .genehmigt
      | .offen => .offen
    | none =>
      if e.spaet < heute.toTag then .genehmigt
      else if heute.toTag ≤ e.frueh then .schwebend
      else .offen

/-! ## Abs 7: Kleingruppen -/

/-- Die Kleingruppen des Abs 7. -/
inductive Kleingruppe where
  | kleinkinderkrippe
  | kleinkindergartenOderKleinhort
  deriving DecidableEq, Repr

/-- § 10 Abs 7: die Spanne der Kinderzahl. -/
def spanne : Kleingruppe → Nat × Nat
  | .kleinkinderkrippe => (5, 7)
  | .kleinkindergartenOderKleinhort => (5, 9)

/-- § 10 Abs 7: Ist die Kleingruppe mit `n` Kindern zulässig? Genehmigung der Landesregierung und fehlende geeignete
Einrichtung in angemessener Entfernung sind Voraussetzungen. -/
def kleingruppeZulaessig (k : Kleingruppe) (n : Nat) (genehmigt : Bool) (keineErreichbar : Wertung) : Wertung :=
  if !genehmigt || decide (n < (spanne k).1) || decide ((spanne k).2 < n) then .nein else keineErreichbar

/-! ## Sätze -/

/-- § 10 Abs 2: In der Kindergartengruppe während des Kindergartenjahres ist die Teilung ab 11.31 Uhr zulässig, um 11.30 Uhr
offen, davor nicht; außerhalb des Kindergartenjahres ist auch ein früher Beginn zulässig. -/
theorem teilung_kindergarten_grenzen :
    teilungZulaessig .kindergarten true 691 20 = .ja ∧ teilungZulaessig .kindergarten true 690 20 = .offen ∧
    teilungZulaessig .kindergarten true 689 20 = .nein ∧ teilungZulaessig .kindergarten false 480 20 = .ja := by
  decide

/-- § 10 Abs 2: In der Hortgruppe sind durch die Teilung höchstens 40 angemeldete Kinder zulässig, gleich zu welcher Zeit. -/
theorem teilung_hort_grenze (im : Bool) (t : Nat) :
    teilungZulaessig .hort im t 40 = .ja ∧ teilungZulaessig .hort im t 41 = .nein := by
  simp [teilungZulaessig, Wertung.ofBool]

/-- § 10 Abs 4: eine Krippengruppe höchstens um ein Kind, Kindergarten- und Hortgruppen höchstens um zwei; für
Integrationsgruppen regelt Abs 4 nichts. -/
theorem ueberschreitung_grenzen :
    let m : Mehrbedarf := ⟨true, .ja, .nein⟩
    ueberschreitungZulaessig modellBeginn .krippe 1 m = some .ja ∧
    ueberschreitungZulaessig modellBeginn .krippe 2 m = some .nein ∧
    ueberschreitungZulaessig modellBeginn .kindergarten 2 m = some .ja ∧
    ueberschreitungZulaessig modellBeginn .hort 3 m = some .nein ∧
    ueberschreitungZulaessig modellBeginn .integrationKrippe 1 m = none ∧
    ueberschreitungZulaessig modellBeginn .integrationKindergartenHort 1 m = none ∧
    ueberschreitungZulaessig ⟨2026, 12, 23⟩ .krippe 1 m = some .offen := by
  decide

/-- Ohne räumliche Möglichkeit ist jede Überschreitung nach Abs 4 unzulässig, gleich wie die Wertungen ausfallen. -/
theorem ohne_raum_nein (s : Datum) (g : Gruppenart) (n : Nat) (a b : Wertung) (w : Wertung)
    (hs : Datum.lt s modellBeginn = false) (h : ueberschreitungZulaessig s g n ⟨false, a, b⟩ = some w) : w = .nein := by
  unfold ueberschreitungZulaessig at h
  obtain ⟨x, _, hx⟩ := Option.map_eq_some_iff.mp h
  simpa [hs] using hx.symm

example : ueberschreitungZulaessig modellBeginn .krippe 1 ⟨false, .ja, .ja⟩ = some .nein := by decide

/-- § 10 Abs 6: Mit schriftlicher Zustimmung gilt die Überschreitung an jedem Tag als genehmigt, auch nach einer Untersagung. -/
theorem zustimmung_genehmigt (v : Datum) (u : Option Datum) (heute : Datum) :
    anzeigeStand ⟨v, u, true⟩ heute = .genehmigt := by
  simp [anzeigeStand]

/-- § 10 Abs 5 und 6: Anzeige vollständig am 2. März 2027 (Frist bis 2. Mai 2027, einem Sonntag, verschoben bis Montag,
3. Mai): Am 2. Mai läuft die Frist noch, am 3. Mai ist offen, ob sie abgelaufen ist, am 4. Mai gilt die Überschreitung als
genehmigt. Ein Untersagungsbescheid am 2. Mai wirkt, am 3. Mai ist es offen, am 4. Mai gilt die Fiktion. -/
theorem anzeige_grenzen :
    let a : Anzeige := ⟨⟨2027, 3, 2⟩, none, false⟩
    anzeigeStand a ⟨2027, 5, 2⟩ = .schwebend ∧ anzeigeStand a ⟨2027, 5, 3⟩ = .offen ∧
    anzeigeStand a ⟨2027, 5, 4⟩ = .genehmigt ∧
    anzeigeStand { a with untersagungErlassen := some ⟨2027, 5, 2⟩ } ⟨2027, 6, 1⟩ = .untersagt ∧
    anzeigeStand { a with untersagungErlassen := some ⟨2027, 5, 3⟩ } ⟨2027, 6, 1⟩ = .offen ∧
    anzeigeStand { a with untersagungErlassen := some ⟨2027, 5, 4⟩ } ⟨2027, 6, 1⟩ = .genehmigt := by
  decide +kernel

/-- § 10 Abs 7: die Spannen beidseitig; ohne Genehmigung nie. -/
theorem kleingruppe_grenzen :
    kleingruppeZulaessig .kleinkinderkrippe 4 true .ja = .nein ∧
    kleingruppeZulaessig .kleinkinderkrippe 5 true .ja = .ja ∧
    kleingruppeZulaessig .kleinkinderkrippe 7 true .ja = .ja ∧
    kleingruppeZulaessig .kleinkinderkrippe 8 true .ja = .nein ∧
    kleingruppeZulaessig .kleinkindergartenOderKleinhort 9 true .ja = .ja ∧
    kleingruppeZulaessig .kleinkindergartenOderKleinhort 10 true .ja = .nein ∧
    kleingruppeZulaessig .kleinkindergartenOderKleinhort 6 false .ja = .nein ∧
    kleingruppeZulaessig .kleinkindergartenOderKleinhort 6 true .offen = .offen := by
  decide

end AustrianLawLean.TKBG.GruppenAusnahmen
