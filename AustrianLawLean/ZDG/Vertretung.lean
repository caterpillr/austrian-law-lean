import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zivildienst: Vertrauenspersonen (§§ 37b bis 37d ZDG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 37b (`NOR40263258`), § 37c
(`NOR40270924`), § 37d (`NOR40263259`).

Zitate:
* **§ 37b Abs 1 ZDG:** „Zivildienstpflichtige, die einen ordentlichen Zivildienst leisten, werden in Einrichtungen und Einsatzstellen mit fünf bis 19 Zivildienstleisten durch eine Vertrauensperson und einen
  Stellvertreter vertreten. In Einrichtungen und Einsatzstellen mit mehr als neunzehn Zivildienstleistenden werden diese durch eine
  Vertrauensperson und zwei Stellvertreter vertreten.“
* **§ 37c Abs 2 ZDG:** „vom Rechtsträger der Einrichtung nur mit Zustimmung der Zivildienstserviceagentur zu einer anderen Einsatzstelle,
  zur Einrichtung selbst oder von dieser zu einer Einsatzstelle zugeteilt werden.“
* **§ 37c Abs 4 ZDG:** „Sofern es auf anderem Wege nicht möglich und die Angelegenheit wegen Gefährdung wesentlicher Interessen des
  Vertretenen unaufschiebbar ist, kann die Vertrauensperson von der Einrichtung (Einsatzstelle) zum Ort seines funktionsbedingt
  notwendigen Einschreitens (Abs. 1, 2 und 6) reisen. § 31 Abs. 8 ist anzuwenden.“
* **§ 37d Abs 1 ZDG:** „Der an Lebensjahren älteste Zivildienstleistende der Einrichtung bzw. Einsatzstelle ist – sofern er die Funktion
  annimmt – Vertrauensperson und bleibt dies bis zum Erlöschen nach Abs. 3. Gleiches gilt für den an Lebensjahren zweitältesten
  Zivildienstleistenden als Stellvertreter der Vertrauensperson.“
* **§ 37d Abs 2 ZDG:** „Verlangt mehr als ein Drittel der Zivildienstleistenden der Einrichtung (Einsatzstelle) die Abberufung der
  Vertrauensperson (des Stellvertreters), so ist darüber abzustimmen. Die Vertrauensperson (der Stellvertreter) ist abberufen, wenn dies
  in der Abstimmung von mehr als der Hälfte der teilnehmenden Zivildienstleistenden verlangt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 37b und 37d in dieser Fassung seit 19. Juli 2024 (davor wurden Vertrauenspersonen gewählt, `NOR40068184`, `NOR40122097`); die
Funktionen dazu geben für früher `none`. § 76c Abs 39 nennt für BGBl. I Nr. 104/2024 keinen Tag (‚XX. XXXX 202X‘); das Modell nimmt wie
`ZDG.Dienstfreistellung` den Tag nach der Kundmachung an (**Annahme**, Art 49 Abs 1 B-VG; so auch die Fassungsangabe des RIS). § 37c Abs 2 und 4 stehen in der Fassung seit 1. September 2025
(`NOR40270924`); geändert wurde dort die Informationspflicht in Abs 3 Z 1 lit a, die nicht modelliert ist.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (Rechtssätze im RIS): VwGH und OGH zu ZDG §§ 37b bis 37d, kein Treffer.

## Befunde

* **Abberufen kann eine kleine Minderheit der Einrichtung (`abberufung_wenige`):** Das Drittel zählt nur für die Abstimmung; abberufen
  ist, wenn es mehr als die Hälfte der Teilnehmenden verlangt. Eine Mindestzahl an Teilnehmenden nennt § 37d Abs 2 nicht.
* **Unter fünf Zivildienstleistenden gibt es keine Regel (`unter_fuenf`):** § 37b Abs 1 nennt fünf bis 19 und mehr als 19; darunter
  gibt das Modell `none`.

## Nicht modelliert

* **§ 37b Abs 2 und 3** (Vertretungsbereich, Mitwirkung und Vertretung durch den Stellvertreter).
* **§ 37c Abs 1, 3, 5 und 6** (Katalog der Mitwirkung, Informationen und Sachmittel, Vertretung im Verfahren).
* **§ 37d Abs 1, Fortbestand:** Die amtierende Person bleibt bis zum Erlöschen; `rangfolge` rechnet nur die erstmalige Bestellung. Ob sie
  bleibt, wenn die Zahl unter fünf sinkt, ist offen.
* **§ 37d Abs 4** (Mitwirkung des Rechtsträgers).
* Die Reihenfolge bei gleichem Geburtstag.
* Wer der zweite Stellvertreter ist, sagt § 37d Abs 1 nicht ausdrücklich: Er spricht nur vom Stellvertreter in der Einzahl.
  `rangfolge` nimmt den Drittältesten (**Lesart**).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 37b, 37c, 37d ZDG | `abberufung_wenige`, `unter_fuenf`

namespace AustrianLawLean.ZDG.Vertretung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Seit wann §§ 37b und 37d in dieser Fassung gelten. -/
def seitVertretung2024 : Datum := ⟨2024, 7, 19⟩

/-! ## § 37b: Zahl der Stellvertreter -/

/-- § 37b Abs 1: Zahl der Stellvertreter neben der Vertrauensperson; gezählt werden die, die ordentlichen Zivildienst leisten. `none`: nicht geregelt (unter fünf) oder vor dem 19. 7. 2024.
    @key 10005603/p37b/abs1
    @nicht-modelliert 10005603/p37b/abs2: Vertretungsbereich der Vertrauensperson (Einrichtung oder Einsatzstelle); die Personen sind Eingabe.
    @nicht-modelliert 10005603/p37b/abs3: Mitwirkung und Vertretung durch den Stellvertreter; nicht als eigene Regel. -/
def stellvertreterZahl (am : Datum) (zivildienstleistende : Nat) : Option Nat :=
  if Datum.lt am seitVertretung2024 then none
  else if zivildienstleistende < 5 then none
  else if zivildienstleistende ≤ 19 then some 1
  else some 2

/-! ## § 37d: Bestellung, Abberufung, Erlöschen -/

/-- Ein Zivildienstleistender der Einrichtung. -/
structure Person where
  /-- Geburtstag. -/
  geburt : Datum
  /-- Nimmt die Funktion an (§ 37d Abs 1). -/
  nimmtAn : Bool
  deriving DecidableEq, Repr

/-- § 37d Abs 1 mit § 37b Abs 1, **erstmalige Bestellung** (wer bereits amtiert, „bleibt dies bis zum Erlöschen nach Abs. 3“, auch wenn
    später eine ältere Person zugewiesen wird; das bildet die Funktion nicht ab): `leute` sind die Zivildienstleistenden im ordentlichen Dienst, nach Alter geordnet (älteste zuerst,
    keine gleichen Geburtstage). Vertrauensperson ist die erste, die annimmt, die Stellvertreter die nächsten, so viele § 37b Abs 1
    vorsieht; bei zwei Stellvertretern ist der zweite der nächstälteste nach dem ersten (**Lesart**: der Text nennt nur „den
    Stellvertreter“ und den jeweils nächstältesten). `none`, wenn § 37b nichts regelt (unter fünf, vor dem 19. 7. 2024).
    @key 10005603/p37d/abs1 -/
def rangfolge (am : Datum) (leute : List Person) : Option (List Person) :=
  (stellvertreterZahl am leute.length).map fun n => (leute.filter (·.nimmtAn)).take (1 + n)

/-- § 37d Abs 2 Satz 1: Abzustimmen ist, wenn mehr als ein Drittel der Zivildienstleistenden die Abberufung verlangt. `none`
    vor dem 19. 7. 2024 und wenn mehr verlangen, als es gibt.
    @key 10005603/p37d/abs2/satz1 -/
def abstimmungNoetig (am : Datum) (verlangen gesamt : Nat) : Option Bool :=
  if Datum.lt am seitVertretung2024 ∨ gesamt < verlangen then none else some (decide (gesamt < 3 * verlangen))

/-- § 37d Abs 2: abberufen, wenn abzustimmen war und mehr als die Hälfte der Teilnehmenden die Abberufung verlangt.
    @key 10005603/p37d/abs2/satz2 -/
def abberufen (am : Datum) (verlangen gesamt dafuer teilnehmende : Nat) : Option Bool :=
  if gesamt < verlangen ∨ gesamt < teilnehmende ∨ teilnehmende < dafuer then none
  else (abstimmungNoetig am verlangen gesamt).map fun n => n && decide (teilnehmende < 2 * dafuer)

/-- § 37d Abs 3: Ereignisse, mit denen die Funktion erlischt oder nicht. -/
inductive Ereignis where
  | ausscheiden
  /-- Verzicht, dem Vorgesetzten gegenüber schriftlich. -/
  | verzichtSchriftlich
  | verzichtMuendlich
  | abberufung
  | versetzung
  | zuteilungEinsatzstelle
  | krankheit
  | dienstfreistellung
  deriving DecidableEq, Repr

/-- § 37d Abs 3 Z 1 bis 5: erlischt mit diesen Ereignissen; die anderen nennt das Gesetz nicht. `none` vor dem 19. 7. 2024.
    @key 10005603/p37d/abs3
    @nicht-modelliert 10005603/p37d/abs4: Mitwirkungspflicht des Rechtsträgers. -/
def erlischt (am : Datum) (e : Ereignis) : Option Bool :=
  if Datum.lt am seitVertretung2024 then none
  else some <| match e with
    | .ausscheiden | .verzichtSchriftlich | .abberufung | .versetzung | .zuteilungEinsatzstelle => true
    | .verzichtMuendlich | .krankheit | .dienstfreistellung => false

/-! ## § 37c: Zuteilung und Reise -/

/-- § 37c Abs 2 und 4 in dieser Fassung: seit 1. September 2025. -/
def seitZuteilung2025 : Datum := ⟨2025, 9, 1⟩

/-- § 37c Abs 2 Satz 2: Eine Vertrauensperson bei einer Einrichtung mit Einsatzstellen darf nur mit Zustimmung der Zivildienstserviceagentur
    zu einer anderen Stelle zugeteilt werden. Ohne Zustimmung `nein`, mit Zustimmung `offen` (notwendig, nicht hinreichend); ohne
    Einsatzstellen sagt Abs 2 nichts, ebenfalls `offen`.
    @key 10005603/p37c/abs2/satz2
    @nicht-modelliert 10005603/p37c/abs2/satz1: Anhörungs- und Vorschlagsrecht ohne Rechtsfolge.
    @nicht-modelliert 10005603/p37c/abs1: Aufzählung der Angelegenheiten der Mitwirkung.
    @nicht-modelliert 10005603/p37c/abs3: Pflichten des Rechtsträgers gegenüber der Vertrauensperson ohne Rechenregel.
    @nicht-modelliert 10005603/p37c/abs5: Recht, Wünsche auch ohne Vertrauensperson vorzubringen.
    @nicht-modelliert 10005603/p37c/abs6: Vertretung in Behördenverfahren mit Verweis auf § 10 AVG und § 72; nicht modelliert. -/
def zuteilungZulaessig (am : Datum) (hatEinsatzstellen zustimmung : Bool) : Wertung :=
  if Datum.lt am seitZuteilung2025 then .offen
  else if hatEinsatzstellen && !zustimmung then .nein else .offen

/-- § 37c Abs 4: Die Vertrauensperson darf reisen, wenn es anders nicht möglich ist, die Angelegenheit wegen Gefährdung wesentlicher
    Interessen unaufschiebbar ist und das Einschreiten an dem Ort funktionsbedingt notwendig ist; dann gebührt Ersatz nach § 31 Abs 8.
    `offen` vor dem 1. September 2025.
    @key 10005603/p37c/abs4 -/
def reiseZulaessig (am : Datum) (andersNichtMoeglich unaufschiebbar funktionsbedingtNotwendig : Wertung) : Wertung :=
  if Datum.lt am seitZuteilung2025 then .offen
  else Wertung.und andersNichtMoeglich (Wertung.und unaufschiebbar funktionsbedingtNotwendig)

/-! ## Sätze -/

/-- Bei fünf bis 19 ein Stellvertreter, ab 20 zwei. -/
theorem stellvertreter_grenzen :
    stellvertreterZahl ⟨2026, 1, 1⟩ 5 = some 1 ∧ stellvertreterZahl ⟨2026, 1, 1⟩ 19 = some 1 ∧
      stellvertreterZahl ⟨2026, 1, 1⟩ 20 = some 2 ∧ stellvertreterZahl ⟨2024, 7, 18⟩ 20 = none := by
  decide

/-- Befund: Unter fünf regelt § 37b Abs 1 nichts. -/
theorem unter_fuenf : ∀ n < 5, stellvertreterZahl ⟨2026, 1, 1⟩ n = none := by decide

/-- Die Zahl der Stellvertreter fällt nie, wenn mehr Personen Dienst leisten. -/
theorem stellvertreter_monoton (am : Datum) (n m a b : Nat) (h : n ≤ m) (ha : stellvertreterZahl am n = some a)
    (hb : stellvertreterZahl am m = some b) : a ≤ b := by
  unfold stellvertreterZahl at ha hb
  split at ha
  · cases ha
  · split at hb
    · cases hb
    · split at ha <;> split at hb <;> (try split at ha) <;> (try split at hb) <;> simp_all <;> omega

example : ∃ a b, stellvertreterZahl ⟨2026, 1, 1⟩ 6 = some a ∧ stellvertreterZahl ⟨2026, 1, 1⟩ 30 = some b := ⟨1, 2, rfl, rfl⟩

/-- Wer die Funktion nicht annimmt, wird übersprungen; Vertretung gibt es nie bei weniger als fünf Personen. -/
theorem rangfolge_annehmen (am : Datum) (l : List Person) (r : List Person) (h : rangfolge am l = some r) :
    (∀ p ∈ r, p.nimmtAn = true ∧ p ∈ l) ∧ 5 ≤ l.length := by
  unfold rangfolge at h
  cases hz : stellvertreterZahl am l.length with
  | none => simp [hz] at h
  | some n =>
    simp [hz] at h
    subst h
    refine ⟨fun p hp => ?_, ?_⟩
    · have h2 := List.mem_of_mem_take hp
      rw [List.mem_filter] at h2
      exact ⟨h2.2, h2.1⟩
    · unfold stellvertreterZahl at hz
      split at hz
      · cases hz
      · split at hz
        · cases hz
        · omega

/-- Fünf Personen, zwei nehmen nicht an: die Zweitälteste ist Vertrauensperson, die Viertälteste vertritt sie. -/
example : rangfolge ⟨2026, 1, 1⟩ [⟨⟨2003, 1, 1⟩, false⟩, ⟨⟨2004, 1, 1⟩, true⟩, ⟨⟨2005, 1, 1⟩, false⟩, ⟨⟨2006, 1, 1⟩, true⟩,
      ⟨⟨2007, 1, 1⟩, true⟩] = some [⟨⟨2004, 1, 1⟩, true⟩, ⟨⟨2006, 1, 1⟩, true⟩] ∧
    rangfolge ⟨2026, 1, 1⟩ [⟨⟨2003, 1, 1⟩, true⟩, ⟨⟨2007, 1, 1⟩, true⟩] = none := by decide

/-- Bei 30 Personen: elf Verlangen (mehr als ein Drittel) führen zur Abstimmung, zehn nicht. -/
theorem abstimmung_drittel :
    abstimmungNoetig ⟨2026, 1, 1⟩ 11 30 = some true ∧ abstimmungNoetig ⟨2026, 1, 1⟩ 10 30 = some false ∧
      abstimmungNoetig ⟨2024, 1, 1⟩ 30 30 = none ∧ abstimmungNoetig ⟨2026, 1, 1⟩ 31 30 = none ∧
      abstimmungNoetig ⟨2026, 1, 1⟩ 30 30 = some true ∧ abstimmungNoetig ⟨2024, 7, 19⟩ 11 30 = some true := by
  decide

/-- Befund: Elf von 30 verlangen die Abstimmung, zwei stimmen ab und sind dafür: abberufen. -/
theorem abberufung_wenige : abberufen ⟨2026, 1, 1⟩ 11 30 2 2 = some true := by decide

/-- Genau die Hälfte der Teilnehmenden reicht nicht; ohne Abstimmung nie abberufen. -/
theorem vertrauensperson_abberufung_grenzen :
    abberufen ⟨2026, 1, 1⟩ 11 30 5 10 = some false ∧ abberufen ⟨2026, 1, 1⟩ 11 30 6 10 = some true ∧
      abberufen ⟨2026, 1, 1⟩ 10 30 10 10 = some false ∧ abberufen ⟨2026, 1, 1⟩ 11 30 11 10 = none := by
  decide

theorem erlischt_nur_genannt :
    erlischt ⟨2026, 1, 1⟩ .krankheit = some false ∧ erlischt ⟨2026, 1, 1⟩ .verzichtMuendlich = some false ∧
      erlischt ⟨2026, 1, 1⟩ .verzichtSchriftlich = some true ∧ erlischt ⟨2026, 1, 1⟩ .zuteilungEinsatzstelle = some true ∧
      erlischt ⟨2024, 1, 1⟩ .ausscheiden = none := by decide

example : zuteilungZulaessig ⟨2026, 1, 1⟩ true false = .nein ∧ zuteilungZulaessig ⟨2026, 1, 1⟩ true true = .offen ∧
    zuteilungZulaessig ⟨2026, 1, 1⟩ false true = .offen ∧ zuteilungZulaessig ⟨2025, 8, 31⟩ true false = .offen := by decide

example : reiseZulaessig ⟨2026, 1, 1⟩ .ja .ja .ja = .ja ∧ reiseZulaessig ⟨2026, 1, 1⟩ .ja .nein .ja = .nein ∧
    reiseZulaessig ⟨2026, 1, 1⟩ .ja .ja .nein = .nein ∧ reiseZulaessig ⟨2026, 1, 1⟩ .offen .ja .ja = .offen ∧
    reiseZulaessig ⟨2025, 8, 31⟩ .ja .ja .ja = .offen := by decide

end AustrianLawLean.ZDG.Vertretung
