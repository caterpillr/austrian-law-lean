import AustrianLawLean.TirFischG.Revier

/-!
# Tiroler Fischereigesetz 2020: Tiroler Fischereiverband (§§ 44, 47, 48, 51, 52, 54 bis 56, 59)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 44 (`LTI40045350`), § 47 (`LTI40045353`), § 48
(`LTI40050116`), § 51 (`LTI40045357`), § 52 (`LTI40050117`), § 54 (`LTI40045360`), § 55 (`LTI40050118`), § 56
(`LTI40045362`), § 59 (`LTI40045365`); Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 47 Abs 4:** „Die Vollversammlung ist beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und zumindest
  die Hälfte der Mitglieder anwesend ist.“ „Stimmenthaltung gilt als Ablehnung; die Abgabe eines leeren Stimmzettels gilt als
  ungültige Stimme.“
* **§ 48 Abs 5:** Der Landesvorstand ist beschlussfähig mit dem Obmann oder Stellvertreter und „zumindest sieben weitere
  Mitglieder“; „Bei Stimmengleichheit gibt die Stimme des Vorsitzenden den Ausschlag.“
* **§ 54 Abs 5:** Im Disziplinarausschuss ist „Stimmenthaltung … nicht zulässig“.
* **§ 55 Abs 3:** Disziplinarstrafen sind „der Verweis“, „Geldstrafen bis 500,- Euro und“ „der strenge Verweis“.
* **§ 55 Abs 5:** „Wenn seit der Begehung der Tat mehr als drei Jahre verstrichen sind, darf eine Disziplinarstrafe nicht mehr
  verhängt werden.“
* **§ 56 Abs 3:** Der Verzicht wird „eine Woche nach dem Einlangen der Verzichtserklärung“ wirksam, sofern nicht ein späterer
  Zeitpunkt angegeben ist.
* **§ 59 Abs 3:** Antrag von „zumindest 20 v.H. der jeweils wahlberechtigten Mitglieder“, „binnen vier Wochen nach Durchführung
  der Wahl“.

## Geltungsbeginn

1. Jänner 2021 (§ 66 Abs 1). § 48 und § 52 lauteten bis 31. Dezember 2023 ohne Videokonferenz, und ein Umlaufbeschluss war nur
zulässig, wenn die Satzung ihn vorsah (abgerufen zum 1. Juni 2023); `umlaufZulaessig` unterscheidet das am 1. Jänner 2024. § 55
änderte nur den Verweis auf das AVG. Die Funktionsträger von 2002 gelten nach § 65 Abs 15 bis 19 als gewählt; das ist nicht
modelliert.

## Rechtsprechung

Zu den hier modellierten Regeln ist in den Rechtssätzen keine Entscheidung gefunden (RIS-Abfragen am 28. Dezember 2026: VwGH,
LVwG, Justiz zu ‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘). Zu § 52 gibt es nur LVwG Tirol 4. 12. 2025,
LVwG-2025/34/3092-3 (Parteistellung des Fischereirevierausschusses im wasserrechtlichen Verfahren, verneint); die Parteistellung
ist hier nicht modelliert.

## Befunde

* **Enthaltungen kippen Mehrheiten (`enthaltung_zaehlt_als_nein_tir`).**
* **Eine Viertelstunde ersetzt das Quorum nur mit Hinweis in der Einladung (`ohne_hinweis_kein_quorum`).**
* **Am dritten Jahrestag der Tat darf die Disziplinarstrafe noch verhängt werden (`verjaehrung_am_jahrestag`).**

## Annahmen und Lesarten

* **Stimmabgabe:** Enthaltungen zählen als Nein; leere Stimmzettel werden nicht mitgezählt.
* **‚Stimmenmehrheit‘** bei § 48 Abs 5 und § 52 Abs 5 ist mehr als die Hälfte der abgegebenen gültigen Stimmen.
* **Einladungsfristen:** ‚Zumindest zwei (vier) Wochen vor‘ ist ein bloßer Mindestabstand zum Sitzungstag; er wird nicht auf
  einen Werktag verschoben (Gegenlesart: § 33 Abs 2 AVG entsprechend).
* **§ 55 Abs 5:** Verfahrenszeiten vor Gericht verlängern die Frist um die Zahl ihrer Tage.
* **Vier Wochen (§ 59 Abs 3):** Ob § 33 Abs 2 AVG verschiebt, ist offen (`fristGewahrt`).

## Nicht modelliert

* § 45, § 46, §§ 49, 50, 53, 57, 58, 60, 61 (Aufgaben, Organe, Geschäftsstelle, Satzung); § 48 Abs 6 letzte Sätze; weitere Absätze der §§ 44, 47, 54, 55 und 59
  (bei § 59 Abs 3 die Erweislichkeit der Rechtswidrigkeit und ihr Einfluss auf das Ergebnis).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 44, 47, 48, 51, 52, 54 bis 56, 59 (Verband: Quoren, Disziplinarrecht) | `enthaltung_zaehlt_als_nein_tir`, `ohne_hinweis_kein_quorum`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 44: Mitgliedschaft -/

/-- § 44 Abs 1 lit a bis c. -/
def mitglied (gueltigeKarte verein vereinSitzTirol anlagenbetreiber : Bool) : Bool :=
  gueltigeKarte || (verein && vereinSitzTirol) || anlagenbetreiber

example : mitglied true false false false = true := by decide
example : mitglied false true true false = true := by decide
example : mitglied false true false false = false := by decide
example : mitglied false false false true = true := by decide

/-! ## Beschlussfähigkeit und Mehrheiten -/

/-- § 47 Abs 4, § 51 Abs 5: ordnungsgemäß eingeladen und die Hälfte anwesend, oder eine Viertelstunde nach Beginn, wenn die
Einladung darauf hingewiesen hat. -/
def versammlungBeschlussfaehig (eingeladen : Bool) (anwesend mitglieder minutenSeitBeginn : Nat) (hinweis : Bool) : Bool :=
  eingeladen && (decide (mitglieder ≤ 2 * anwesend) || (hinweis && decide (15 ≤ minutenSeitBeginn)))

example : versammlungBeschlussfaehig true 50 100 0 false = true := by decide
example : versammlungBeschlussfaehig true 49 100 0 false = false := by decide
example : versammlungBeschlussfaehig true 1 100 15 true = true := by decide
example : versammlungBeschlussfaehig true 1 100 14 true = false := by decide
example : versammlungBeschlussfaehig false 100 100 15 true = false := by decide

theorem ohne_hinweis_kein_quorum (e : Bool) (a m min : Nat) (h : 2 * a < m) :
    versammlungBeschlussfaehig e a m min false = false := by
  cases e <;> simp [versammlungBeschlussfaehig] <;> omega

example : versammlungBeschlussfaehig true 3 100 60 false = false := ohne_hinweis_kein_quorum _ _ _ _ (by decide)

/-- § 47 Abs 3, § 48 Abs 3, § 52 Abs 3: Einladung zumindest zwei Wochen vor der Sitzung. -/
def einladungRechtzeitig (versendet sitzung : Datum) : Bool := Datum.le (versendet.plusTage 14) sitzung

/-- § 51 Abs 4: Termin vier Wochen vorher in Verbandsnachricht oder Tageszeitung, Tagesordnung zwei Wochen vorher im Internet. -/
def bezirksversammlungBekanntgemacht (terminKund tagesordnungKund sitzung : Datum) : Bool :=
  Datum.le (terminKund.plusTage 28) sitzung && einladungRechtzeitig tagesordnungKund sitzung

example : einladungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = true := by decide +kernel
example : einladungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 16⟩ = false := by decide +kernel
example : bezirksversammlungBekanntgemacht ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ ⟨2026, 3, 29⟩ = true := by decide +kernel
example : bezirksversammlungBekanntgemacht ⟨2026, 3, 2⟩ ⟨2026, 3, 15⟩ ⟨2026, 3, 29⟩ = false := by decide +kernel
example : bezirksversammlungBekanntgemacht ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ ⟨2026, 3, 29⟩ = false := by decide +kernel

/-- § 47 Abs 4: Mehrheit der abgegebenen Stimmen; Enthaltung gilt als Ablehnung, leere Zettel zählen nicht. -/
def angenommen (ja' nein' enthaltung : Nat) : Bool := decide (nein' + enthaltung < ja')

theorem enthaltung_zaehlt_als_nein_tir : angenommen 5 4 0 = true ∧ angenommen 5 4 1 = false := by decide

example : angenommen 5 5 0 = false := by decide

/-- § 48 Abs 5, § 52 Abs 5: bei Stimmengleichheit (Ja gegen Nein und Enthaltungen) entscheidet die Stimme des Vorsitzenden. -/
def vorstandsBeschluss (ja' nein' enthaltung : Nat) (vorsitzJa : Bool) : Bool :=
  if ja' = nein' + enthaltung then vorsitzJa else angenommen ja' nein' enthaltung

example : vorstandsBeschluss 4 4 0 true = true := by decide
example : vorstandsBeschluss 4 4 0 false = false := by decide
example : vorstandsBeschluss 4 3 1 true = true := by decide
example : vorstandsBeschluss 3 4 0 true = false := by decide

/-- § 48 Abs 5: alle eingeladen, Vorsitz oder Stellvertreter und zumindest sieben weitere. -/
def landesvorstandBeschlussfaehig (eingeladen vorsitz : Bool) (weitere : Nat) : Bool :=
  eingeladen && vorsitz && decide (7 ≤ weitere)

example : landesvorstandBeschlussfaehig true true 7 = true := by decide
example : landesvorstandBeschlussfaehig true true 6 = false := by decide
example : landesvorstandBeschlussfaehig true false 9 = false := by decide
example : landesvorstandBeschlussfaehig false true 9 = false := by decide

/-- § 52 Abs 5: zumindest zwei weitere, im gemeinsamen Ausschuss Innsbruck drei. -/
def revierausschussBeschlussfaehig (innsbruckGemeinsam eingeladen vorsitz : Bool) (weitere : Nat) : Bool :=
  eingeladen && vorsitz && decide ((if innsbruckGemeinsam then 3 else 2) ≤ weitere)

example : revierausschussBeschlussfaehig false true true 2 = true := by decide
example : revierausschussBeschlussfaehig true true true 2 = false := by decide
example : revierausschussBeschlussfaehig true true true 3 = true := by decide

/-- § 48 Abs 3 Satz 1, § 52 Abs 3: Ob ein Verlangen zur Einberufung zwingt. Daneben ist ‚nach Bedarf‘ einzuberufen, `false`
heißt also nicht, dass keine Sitzung einzuberufen ist. Beim Landesvorstand vier Mitglieder, beim Revierausschuss zwei, in
beiden Fällen auch das Verlangen der Behörde. Verlangt wird ein schriftliches Verlangen; die Form ist nicht Eingabe. -/
def sitzungVerlangt (landesvorstand behoerdeVerlangt : Bool) (verlangendeMitglieder : Nat) : Bool :=
  behoerdeVerlangt || decide ((if landesvorstand then 4 else 2) ≤ verlangendeMitglieder)

example : sitzungVerlangt true false 4 = true ∧ sitzungVerlangt true false 3 = false := by decide
example : sitzungVerlangt false false 2 = true ∧ sitzungVerlangt false false 1 = false := by decide
example : sitzungVerlangt true true 0 = true := by decide

/-- § 48 Abs 6, § 52 Abs 6: Umlaufbeschluss. Ab 1. Jänner 2024 in dringenden Fällen, vorher nur nach Satzung. -/
def umlaufZulaessig (dringend satzungErlaubt : Bool) (tag : Datum) : Option Bool :=
  if vorInkrafttreten tag then none
  else some (if Datum.le ⟨2024, 1, 1⟩ tag then dringend else satzungErlaubt)

example : umlaufZulaessig true false ⟨2024, 1, 1⟩ = some true := by decide +kernel
example : umlaufZulaessig true false ⟨2023, 12, 31⟩ = some false := by decide +kernel
example : umlaufZulaessig false true ⟨2023, 12, 31⟩ = some true := by decide +kernel
example : umlaufZulaessig false true ⟨2024, 1, 1⟩ = some false := by decide +kernel

/-- § 54 Abs 2 und 5: Disziplinarausschuss aus drei Mitgliedern, alle anwesend (mit Vertretern), Enthaltung nicht zulässig. -/
def disziplinarBeschluss (vorsitzDa bezirksobmannDa weiteresDa : Bool) (ja' nein' enthaltung : Nat) : Option Bool :=
  if vorsitzDa && bezirksobmannDa && weiteresDa && enthaltung = 0 && ja' + nein' = 3 then some (decide (nein' < ja'))
  else none

example : disziplinarBeschluss true true true 2 1 0 = some true := by decide
example : disziplinarBeschluss true true true 1 2 0 = some false := by decide
example : disziplinarBeschluss true true true 2 0 1 = none := by decide
example : disziplinarBeschluss true false true 2 1 0 = none := by decide

/-! ## § 55: Disziplinarrecht -/

inductive Disziplinarstrafe where
  | verweis
  | geldstrafe (cent : Nat)
  | strengerVerweis
  deriving DecidableEq, Repr

/-- § 55 Abs 3 lit b: Geldstrafe höchstens 500 €. -/
def strafeImRahmen : Disziplinarstrafe → Bool
  | .geldstrafe c => decide (c ≤ 50000)
  | _ => true

example : strafeImRahmen (.geldstrafe 50000) = true ∧ strafeImRahmen (.geldstrafe 50001) = false := by decide
example : strafeImRahmen .strengerVerweis = true := by decide

/-- § 55 Abs 5: Verfolgungs- oder Vollstreckungsfrist von drei Jahren, verlängert um die Tage vor den Gerichten. `none`, wenn die
Frist vor dem Inkrafttreten begonnen hat oder der geprüfte Tag davor liegt. -/
def dreiJahresFristOffen (beginn tag : Datum) (tageVorGericht : Nat) : Option Bool :=
  if vorInkrafttreten beginn || vorInkrafttreten tag then none
  else some (Datum.le tag ((beginn.plusJahre 3).plusTage tageVorGericht))

theorem verjaehrung_am_jahrestag :
    dreiJahresFristOffen ⟨2023, 5, 4⟩ ⟨2026, 5, 4⟩ 0 = some true ∧ dreiJahresFristOffen ⟨2023, 5, 4⟩ ⟨2026, 5, 5⟩ 0 = some false := by
  decide +kernel

example : dreiJahresFristOffen ⟨2023, 5, 4⟩ ⟨2026, 5, 14⟩ 10 = some true := by decide +kernel
example : dreiJahresFristOffen ⟨2023, 5, 4⟩ ⟨2026, 5, 15⟩ 10 = some false := by decide +kernel
example : dreiJahresFristOffen ⟨2019, 5, 4⟩ ⟨2021, 5, 4⟩ 0 = none := by decide +kernel
example : dreiJahresFristOffen ⟨2023, 5, 4⟩ ⟨1999, 5, 4⟩ 0 = none := by decide +kernel


/-- § 55 Abs 1 und 5: keine Disziplinarstrafe nach Ablauf von drei Jahren seit der Tat (`dreiJahresFristOffen`) und nicht, wenn
die rechtskräftige Strafe die Standeswidrigkeit schon angemessen sanktioniert. `none` bei Taten vor 2021. -/
def disziplinarstrafeZulaessig (tat tag : Datum) (tageVorGericht : Nat) (standeswidrig : Wertung) (strafbarUndBestraft : Bool)
    (angemessenSanktioniert : Wertung) : Option Wertung :=
  (dreiJahresFristOffen tat tag tageVorGericht).map fun offenNoch =>
    if !offenNoch then nein
    else if strafbarUndBestraft then standeswidrig.und angemessenSanktioniert.nicht else standeswidrig

example : disziplinarstrafeZulaessig ⟨2023, 5, 4⟩ ⟨2026, 5, 4⟩ 0 ja true ja = some nein := by decide +kernel
example : disziplinarstrafeZulaessig ⟨2023, 5, 4⟩ ⟨2026, 5, 4⟩ 0 ja true nein = some ja := by decide +kernel
example : disziplinarstrafeZulaessig ⟨2023, 5, 4⟩ ⟨2026, 5, 4⟩ 0 ja false ja = some ja := by decide +kernel
example : disziplinarstrafeZulaessig ⟨2023, 5, 4⟩ ⟨2026, 5, 4⟩ 0 offen true ja = some nein := by decide +kernel
example : disziplinarstrafeZulaessig ⟨2023, 5, 4⟩ ⟨2026, 5, 5⟩ 0 ja false ja = some nein := by decide +kernel
example : disziplinarstrafeZulaessig ⟨2015, 5, 4⟩ ⟨2016, 5, 5⟩ 0 ja false ja = none := by decide +kernel

/-! ## § 56, § 59: Amtsdauer, Verzicht, Wahlprüfung -/

/-- § 56 Abs 1: fünf Jahre; ist nicht rechtzeitig gewählt, führen die Bisherigen die Geschäfte weiter. Das Ende des Amts
durch Verlust der Mitgliedschaft, Verzicht, Tod oder Enthebung (Abs 2) ist nicht berücksichtigt. -/
def imAmt (amtsantritt tag : Datum) (nachfolgerGewaehlt : Bool) : Bool :=
  Datum.le amtsantritt tag && (Datum.lt tag (amtsantritt.plusJahre 5) || !nachfolgerGewaehlt)

example : imAmt ⟨2021, 3, 1⟩ ⟨2026, 2, 28⟩ true = true := by decide +kernel
example : imAmt ⟨2021, 3, 1⟩ ⟨2021, 2, 28⟩ false = false := by decide +kernel
example : imAmt ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ true = false := by decide +kernel
example : imAmt ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ false = true := by decide +kernel

/-- § 56 Abs 3: Wirksamkeit des Verzichts; `spaeter` ein in der Erklärung angegebener späterer Zeitpunkt. -/
def verzichtWirksamAm (einlangen : Datum) (spaeter : Option Datum) : Datum :=
  let woche := einlangen.plusTage 7
  match spaeter with
  | some s => if Datum.lt woche s then s else woche
  | none => woche

example : verzichtWirksamAm ⟨2026, 6, 1⟩ none = ⟨2026, 6, 8⟩ := by decide +kernel
example : verzichtWirksamAm ⟨2026, 6, 1⟩ (some ⟨2026, 9, 1⟩) = ⟨2026, 9, 1⟩ := by decide +kernel
example : verzichtWirksamAm ⟨2026, 6, 1⟩ (some ⟨2026, 6, 3⟩) = ⟨2026, 6, 8⟩ := by decide +kernel

/-- § 59 Abs 3: Antrag von zumindest 20 v. H. der Wahlberechtigten binnen vier Wochen; `ja` heißt, der Antrag ist zulässig. -/
def wahlanfechtungZulaessig (antragende wahlberechtigte : Nat) (wahl eingang : Datum) : Option Wertung :=
  if vorInkrafttreten wahl then none
  else some <|
    if decide (wahlberechtigte ≤ 5 * antragende) then fristGewahrt (wahl.plusTage 28) eingang else nein

example : wahlanfechtungZulaessig 20 100 ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some ja := by decide +kernel
example : wahlanfechtungZulaessig 19 100 ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some nein := by decide +kernel
example : wahlanfechtungZulaessig 20 100 ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some nein := by decide +kernel

end AustrianLawLean.TirFischG
