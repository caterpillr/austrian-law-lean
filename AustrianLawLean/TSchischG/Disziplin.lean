import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Schischulgesetz 1995: Disziplinarausschuss und Disziplinarstrafen (§ 50, § 58 Abs 3)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 24. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183).
Dokumentnummer: § 50 `LTI40053636`. § 58 Abs 3 steht in der Gesamtfassung; LGBl. Nr. 3/2026, Art 2 und 3.

* **§ 50 Abs 2 TSchischG:** „Der Disziplinarausschuss besteht aus einem Vorsitzenden und zwei weiteren Mitgliedern. Sie sind von der
  Landesversammlung auf die Dauer von fünf Jahren zu wählen. Sie dürfen nicht dem Landesausschuss angehören.“
* **§ 50 Abs 5 TSchischG:** „Stimmenthaltung ist nicht zulässig.“
* **§ 50 Abs 6 und 7 TSchischG:** Verweis, „Geldstrafen bis zu 1.000.– Euro“, Ausschluss; dieser „kann befristet bis zu fünf Jahren oder auf Dauer
  verhängt werden.“
* **§ 50 Abs 9 TSchischG:** „Wenn seit der Begehung der Tat mehr als drei Jahre verstrichen sind, darf eine Disziplinarstrafe nicht mehr verhängt
  oder eine verhängte Disziplinarstrafe nicht mehr vollstreckt werden.“
* **§ 58 Abs 3 TSchischG:** die Wahl der neuen Mitglieder und die Bestellung des Disziplinaranwalts sind innerhalb eines Jahres ab dem Inkrafttreten
  der Novelle durchzuführen; bis dahin bleiben die bestellten Mitglieder im Amt.

## Geltungsbeginn

§ 50 in dieser Fassung gilt seit dem 3. Jänner 2026 (LGBl. Nr. 3/2026, Art 3: mit Ablauf des Tages der Kundmachung; Kundmachung 2. Jänner 2026).
`strafeVerhaengbarAm` gibt für frühere Tage `none`. Bis dahin bestand der Ausschuss beim Amt der Landesregierung unter einem rechtskundigen Beamten
als Vorsitzendem; Abs 5 bis 9 (außer dem Verweis auf das AVG) sind in der Fassung vom 31. Dezember 2025 gleich. Die Übergangsregel zur Besetzung
steht in § 58 Abs 3 (`altesMitgliedImAmt`, `neuwahlRechtzeitig`).

## Rechtsprechung

VwGH und LVwG Tirol nach „SchischulG Tir 1995 §50“: jeweils 0 Treffer (24. 12. 2026).

## Befunde

* **Die Verjährung läuft ab der Tat und erfasst auch die Vollstreckung** (`verjaehrt_keine_strafe`, `vollstreckbar`). Am dritten Jahrestag ist noch
  nicht „mehr als drei Jahre“ verstrichen.
* **Die Jahresfrist des § 58 Abs 3 endet je nach Zählweise am 2. oder 3. Jänner 2027, beides ein Wochenende** (`neuwahlRechtzeitig`): Am 3. und
  4. Jänner ist das Ergebnis `offen`.

## Nicht modelliert

* Die Entscheidung über die Einleitung (Abs 8), Zustellung und Anhörung, das AVG im Übrigen, die Verwaltungsvollstreckung, die Auskunft an die
  Landesregierung (Abs 11) und die Enthebung bei dauernder Unfähigkeit (Abs 10 letzter Satz).
* Ob das Ansehen oder Pflichten verletzt sind (Wertung `Verfahren.pflichtverletzung`); ob § 50 Abs 9 für Taten vor dem 3. Jänner 2026 gilt.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 50, § 58 Abs 3 Tiroler Schischulgesetz 1995, Disziplinarrecht des Schilehrerverbandes | `verjaehrt_keine_strafe`
namespace AustrianLawLean.TSchischG.Disziplin

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Beschlussfähigkeit und Mehrheit (§ 50 Abs 5) -/

/-- § 50 Abs 5 Satz 1: beschlussfähig, wenn der Vorsitzende oder sein Stellvertreter und die zwei weiteren Mitglieder oder ihre
    Ersatzmitglieder anwesend sind. `weitere` zählt die anwesenden weiteren Mitglieder und Ersatzmitglieder an ihrer Stelle. -/
def beschlussfaehig (vorsitzOderStellvertreter : Bool) (weitere : Nat) : Bool :=
  vorsitzOderStellvertreter && decide (weitere = 2)

/-- § 50 Abs 5 Satz 2 und 3: einfache Mehrheit der abgegebenen Stimmen; Stimmenthaltung ist nicht zulässig. Bei drei Stimmen heißt das: `ja` ab
    zwei Ja-Stimmen. `none`, wenn die Stimmen nicht drei ergeben (Enthaltung oder fehlendes Mitglied). -/
def beschluss (ja nein : Nat) : Option Bool :=
  if ja + nein = 3 then some (decide (nein < ja)) else none

/-- Bei einem gültigen Beschluss gibt es nie Stimmengleichheit: entweder ist er angenommen oder die Nein-Stimmen sind in der Mehrheit. -/
theorem kein_gleichstand (ja nein : Nat) (h : ja + nein = 3) : ja ≠ nein := by omega

example : beschluss 2 1 = some true := by decide
example : beschluss 1 2 = some false := by decide
example : beschluss 2 0 = none := by decide
example : beschlussfaehig true 2 = true := by decide
example : beschlussfaehig true 1 = false := by decide
example : beschlussfaehig false 2 = false := by decide
example : (2 : Nat) ≠ 1 := kein_gleichstand 2 1 rfl

/-! ## Die Disziplinarstrafen (§ 50 Abs 6 und 7) -/

/-- § 50 Abs 6 lit a bis c. -/
inductive Strafe where
  /-- lit a: der Verweis. -/
  | verweis
  /-- lit b: Geldstrafe in Cent. -/
  | geldstrafe (cent : Nat)
  /-- lit c, Abs 7: Ausschluss, befristet in Monaten. -/
  | ausschlussBefristet (monate : Nat)
  /-- lit c, Abs 7: Ausschluss auf Dauer. -/
  | ausschlussDauernd
  deriving DecidableEq, Repr

/-- § 50 Abs 6 und 7: ob eine Strafe nach Art und Höhe vorgesehen ist: Geldstrafe bis zu 1 000 Euro, befristeter Ausschluss bis zu fünf Jahren. Eine
    Geldstrafe von 0 und ein Ausschluss für 0 Monate sind keine Strafe. -/
def Strafe.zulaessig : Strafe → Bool
  | .verweis => true
  | .geldstrafe c => decide (0 < c) && decide (c ≤ 100000)
  | .ausschlussBefristet m => decide (0 < m) && decide (m ≤ 60)
  | .ausschlussDauernd => true

/-- § 50 Abs 7 Satz 2: bei einem Ausschluss ist eine Ausfertigung des Erkenntnisses unverzüglich der Bezirksverwaltungsbehörde und dem Verband zu
    übersenden; bei den anderen Strafen ordnet Abs 7 das nicht an. -/
def Strafe.zuUebersenden : Strafe → Bool
  | .ausschlussBefristet _ | .ausschlussDauernd => true
  | _ => false

/-- Ausgewiesen (entfaltet die Definition): Genau die Ausschlüsse sind zu übersenden. -/
theorem uebersenden_gdw_ausschluss (s : Strafe) :
    s.zuUebersenden = true ↔ (∃ m, s = .ausschlussBefristet m) ∨ s = .ausschlussDauernd := by
  cases s <;> simp [Strafe.zuUebersenden]

example : Strafe.zulaessig (.geldstrafe 100000) = true := by decide
example : Strafe.zulaessig (.geldstrafe 100001) = false := by decide
example : Strafe.zulaessig (.ausschlussBefristet 60) = true := by decide
example : Strafe.zulaessig (.ausschlussBefristet 61) = false := by decide
example : Strafe.zulaessig .verweis = true := by decide
example : (Strafe.ausschlussDauernd).zuUebersenden = true := (uebersenden_gdw_ausschluss _).2 (Or.inr rfl)

/-! ## Verfahren und Verjährung (§ 50 Abs 8 und 9) -/

/-- § 50 Abs 9 Satz 3: „Wenn seit der Begehung der Tat mehr als drei Jahre verstrichen sind, darf eine Disziplinarstrafe nicht mehr verhängt oder
    eine verhängte Disziplinarstrafe nicht mehr vollstreckt werden.“ Am dritten Jahrestag ist noch nicht „mehr“ verstrichen. Die Höchstfrist wird nicht auf den nächsten Werktag verschoben (**Lesart**). -/
def verjaehrt (tat stichtag : Datum) : Bool := Datum.lt (tat.plusJahre 3) stichtag

/- Begehung am 3. März 2025: bis 3. März 2028 noch, ab 4. März 2028 nicht mehr. -/
example : verjaehrt ⟨2025, 3, 3⟩ ⟨2028, 3, 3⟩ = false := by decide +kernel
example : verjaehrt ⟨2025, 3, 3⟩ ⟨2028, 3, 4⟩ = true := by decide +kernel
/- Begehung am 29. Februar 2024: der dritte Jahrestag wird auf den 28. Februar 2027 geklemmt. -/
example : verjaehrt ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = false := by decide +kernel
example : verjaehrt ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ = true := by decide +kernel

/-- § 50 Abs 8 und 9: die Voraussetzungen eines Disziplinarerkenntnisses. -/
structure Verfahren where
  /-- § 50 Abs 1: das Ansehen des Standes oder die Pflichten gegenüber dem Verband wurden verletzt. -/
  pflichtverletzung : Wertung := .offen
  /-- § 50 Abs 1: der Beschuldigte ist Mitglied des Verbandes. Auf welchen Zeitpunkt es ankommt (Tat oder Verfahren), sagt der Text nicht;
      der Aufrufer entscheidet das mit diesem Feld. -/
  mitglied : Bool
  /-- § 50 Abs 9 Satz 2: eine mündliche Verhandlung wurde durchgeführt, und das Erkenntnis beruht auf ihrem Ergebnis. -/
  muendlicheVerhandlung : Bool
  /-- Der Tag der Tat. -/
  tat : Datum
  deriving Repr

/-- § 50 Abs 1, 6, 7 und 9: ob eine Disziplinarstrafe `s` am Tag `stichtag` verhängt werden darf. Die Verjährung, die fehlende Mitgliedschaft, die
    fehlende Verhandlung und eine nicht vorgesehene Strafe verneinen; sonst entscheidet die Wertung der Pflichtverletzung. -/
def Verfahren.strafeVerhaengbar (v : Verfahren) (s : Strafe) (stichtag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (v.mitglied && v.muendlicheVerhandlung && s.zulaessig && !verjaehrt v.tat stichtag)) v.pflichtverletzung

/-- Nach Ablauf von drei Jahren darf keine Strafe mehr verhängt werden, gleich wie die Pflichtverletzung beurteilt wird. -/
theorem verjaehrt_keine_strafe (v : Verfahren) (s : Strafe) (t : Datum) (h : verjaehrt v.tat t = true) :
    v.strafeVerhaengbar s t = .nein := by
  unfold Verfahren.strafeVerhaengbar
  rw [h]; simp only [Bool.not_true, Bool.and_false]
  cases v.pflichtverletzung <;> rfl

/-- § 50 Abs 9 Satz 3, zweiter Halbsatz: auch eine verhängte Strafe darf dann nicht mehr vollstreckt werden. Die Verjährung läuft ab der Tat, nicht
    ab dem Erkenntnis. -/
def vollstreckbar (tat stichtag : Datum) : Bool := !verjaehrt tat stichtag

/- Ein Erkenntnis kurz vor dem Ablauf ändert nichts: die Vollstreckung endet mit demselben Tag wie das Verhängen. -/
example : vollstreckbar ⟨2025, 3, 3⟩ ⟨2028, 3, 4⟩ = false := by decide +kernel
example : vollstreckbar ⟨2025, 3, 3⟩ ⟨2028, 3, 3⟩ = true := by decide +kernel

/-- Muster: ein Mitglied mit durchgeführter Verhandlung, die Pflichtverletzung bejaht. -/
def musterVerfahren : Verfahren :=
  { pflichtverletzung := .ja, mitglied := true, muendlicheVerhandlung := true, tat := ⟨2025, 3, 3⟩ }

example : musterVerfahren.strafeVerhaengbar (.geldstrafe 100000) ⟨2028, 3, 3⟩ = .ja := by decide +kernel
example : musterVerfahren.strafeVerhaengbar (.geldstrafe 100001) ⟨2028, 3, 3⟩ = .nein := by decide +kernel
example : ({ musterVerfahren with muendlicheVerhandlung := false }).strafeVerhaengbar .verweis ⟨2026, 1, 1⟩ = .nein := by decide +kernel
example : ({ musterVerfahren with pflichtverletzung := .offen }).strafeVerhaengbar .verweis ⟨2026, 1, 1⟩ = .offen := by decide +kernel
example : musterVerfahren.strafeVerhaengbar .verweis ⟨2028, 3, 4⟩ = .nein := verjaehrt_keine_strafe _ _ _ (by decide +kernel)

/-! ## Wahl, Verzicht und Übergang (§ 50 Abs 2, 3 und 10, § 58 Abs 3) -/

/-- § 50 Abs 2 Satz 3: die Mitglieder des Disziplinarausschusses dürfen nicht dem Landesausschuss angehören. -/
def waehlbarInDisziplinarausschuss (imLandesausschuss : Bool) : Bool := !imLandesausschuss

/-- § 50 Abs 10: der Verzicht wird eine Woche nach dem Einlangen der Verzichtserklärung wirksam, unwiderruflich, und, wenn in ihr ein späterer
    Zeitpunkt angegeben ist, zu diesem. Ein früherer angegebener Zeitpunkt verkürzt die Woche nicht. -/
def verzichtWirksam (einlangen : Datum) (angegeben : Option Datum) : Datum :=
  let woche := einlangen.plusTage 7
  match angegeben with
  | some a => if Datum.lt woche a then a else woche
  | none => woche

example : verzichtWirksam ⟨2027, 1, 5⟩ none = ⟨2027, 1, 12⟩ := by decide +kernel
example : verzichtWirksam ⟨2027, 1, 5⟩ (some ⟨2027, 3, 1⟩) = ⟨2027, 3, 1⟩ := by decide +kernel
example : verzichtWirksam ⟨2027, 1, 5⟩ (some ⟨2027, 1, 8⟩) = ⟨2027, 1, 12⟩ := by decide +kernel

/-! ## Stand der Fassung und Übergang (§ 58 Abs 3) -/

/-- § 50 in der Fassung LGBl. Nr. 3/2026 ist mit Ablauf des 2. Jänner 2026 in Kraft getreten (Art 3 der Novelle; Kundmachung am 2. Jänner). -/
def fassungAb : Datum := ⟨2026, 1, 3⟩

/-- Ob am Tag `stichtag` eine Strafe nach § 50 in der geltenden Fassung verhängt werden darf; vor `fassungAb` `none` (ältere Fassung: der
    Ausschuss bestand beim Amt der Landesregierung). -/
def Verfahren.strafeVerhaengbarAm (v : Verfahren) (s : Strafe) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag fassungAb then none else some (v.strafeVerhaengbar s stichtag)

example : musterVerfahren.strafeVerhaengbarAm .verweis ⟨2026, 1, 2⟩ = none := by decide +kernel
example : musterVerfahren.strafeVerhaengbarAm .verweis ⟨2026, 1, 3⟩ = some .ja := by decide +kernel

/-- § 58 Abs 3: die neuen Mitglieder und der Disziplinaranwalt sind innerhalb eines Jahres ab dem Inkrafttreten zu wählen. Je nachdem, ob das
    Jahr vom Ablauf des 2. Jänner 2026 (§ 902 Abs 2 ABGB: Ende 2. Jänner 2027, ein Samstag) oder vom 3. Jänner 2026 an gerechnet wird (Ende
    3. Jänner 2027, ein Sonntag), und ob ein freier Tag auf Montag, den 4. Jänner, rückt, ist zwischen dem 3. und dem 4. Jänner offen
    (**Lesart**). Eine Wahl vor dem Inkrafttreten konnte nicht ‚in Anwendung des § 50 Abs 2 und 3‘ neuer Fassung erfolgen; das Modell gibt
    `offen`. -/
def neuwahlRechtzeitig (wahl : Datum) : Wertung :=
  if Datum.lt wahl fassungAb then .offen
  else if Datum.le wahl ⟨2027, 1, 2⟩ then .ja else if Datum.le wahl ⟨2027, 1, 4⟩ then .offen else .nein

example : neuwahlRechtzeitig ⟨2027, 1, 2⟩ = .ja := by decide
example : neuwahlRechtzeitig ⟨2027, 1, 3⟩ = .offen := by decide
example : neuwahlRechtzeitig ⟨2027, 1, 4⟩ = .offen := by decide
example : neuwahlRechtzeitig ⟨2027, 1, 5⟩ = .nein := by decide
example : neuwahlRechtzeitig ⟨2025, 12, 1⟩ = .offen := by decide

/-- § 58 Abs 3 Satz 1: die beim Inkrafttreten bestellten Mitglieder, Ersatzmitglieder und der Disziplinaranwalt bleiben im Amt, bis die neuen
    gewählt bzw. bestellt sind, auch nach Ablauf der Jahresfrist. -/
def altesMitgliedImAmt (stichtag : Datum) (nachfolgerGewaehlt : Bool) : Option Bool :=
  if Datum.lt stichtag fassungAb then none else some (!nachfolgerGewaehlt)

/-- Ausgewiesen (entfaltet die Definition): Solange nicht neu gewählt ist, bleiben die alten Mitglieder im Amt. -/
theorem altes_mitglied_bleibt (t : Datum) (h : Datum.lt t fassungAb = false) : altesMitgliedImAmt t false = some true := by
  simp [altesMitgliedImAmt, h]

example : altesMitgliedImAmt ⟨2027, 6, 1⟩ false = some true := altes_mitglied_bleibt _ (by decide)
example : altesMitgliedImAmt ⟨2027, 6, 1⟩ true = some false := by decide

end AustrianLawLean.TSchischG.Disziplin
