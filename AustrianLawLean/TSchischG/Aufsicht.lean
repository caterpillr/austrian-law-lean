import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Tiroler Schischulgesetz 1995: Aufsichtsorgane und Aufsicht über den Verband (§§ 52, 54, 55)

KOPF-PLATZHALTER

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TSchischG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Wer Aufsichtsorgan werden darf (§ 52 Abs 1) -/

/-- § 52 Abs 1 lit a bis d: die Voraussetzungen der Bestellung. -/
structure Bewerber where
  /-- lit a: die österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- lit b: der Geburtstag, für die Volljährigkeit (18 Jahre). -/
  geburtstag : Datum
  /-- lit b: entscheidungsfähig, verlässlich, körperlich und geistig geeignet (§ 52 Abs 2 verweist auf § 5 Abs 4 und 5). -/
  geeignet : Wertung := .offen
  /-- lit b: eine aufrechte Vertretung nach § 1034 ABGB liegt vor. -/
  vertretung1034 : Bool
  /-- lit c: die Landesschilehrerprüfung mit Erfolg abgelegt. -/
  landesschilehrerpruefung : Bool
  /-- lit d: besitzt am Tag der Bestellung die Schischulbewilligung. -/
  hatBewilligung : Bool
  /-- lit d: der letzte Tag, an dem eine frühere Schischulbewilligung bestanden hat; `none`, wenn nie eine bestand. -/
  bewilligungBis : Option Datum
  deriving Repr

/-- § 52 Abs 1 lit d: „in dem der Bestellung unmittelbar vorangegangenen Jahr“ keine Bewilligung: die zwölf Monate vor dem Tag der Bestellung
    (**Lesart**; die andere wäre das Kalenderjahr davor). Endete die Bewilligung am Tag genau ein Jahr vor der Bestellung, ist offen, ob dieser Tag
    noch in das Jahr fällt. -/
def ohneFruehereBewilligung (bestellung : Datum) : Option Datum → Wertung
  | none => .ja
  | some ende =>
      if Datum.lt (ende.plusJahre 1) bestellung then .ja
      else if Datum.le (ende.plusJahre 1) bestellung then .offen
      else .nein

/-- § 52 Abs 1: ob die Person zum Aufsichtsorgan bestellt werden darf. -/
def Bewerber.bestellbar (b : Bewerber) (bestellung : Datum) : Wertung :=
  Wertung.und
    (Wertung.ofBool (b.staatsbuerger && Datum.vollendetAmAnfang b.geburtstag bestellung 18 && !b.vertretung1034 &&
      b.landesschilehrerpruefung && !b.hatBewilligung))
    (Wertung.und b.geeignet (ohneFruehereBewilligung bestellung b.bewilligungBis))

/-- Wer die Schischulbewilligung besitzt, darf nicht bestellt werden. -/
theorem bewilligungsinhaber_nicht_bestellbar (b : Bewerber) (t : Datum) (h : b.hatBewilligung = true) : b.bestellbar t = .nein := by
  unfold Bewerber.bestellbar
  rw [h]; simp only [Bool.not_true, Bool.and_false]
  cases b.geeignet <;> cases ohneFruehereBewilligung t b.bewilligungBis <;> rfl

/-- Muster: eine geeignete, volljährige Person mit Landesschilehrerprüfung ohne Bewilligung. -/
def musterBewerber : Bewerber :=
  { staatsbuerger := true, geburtstag := ⟨2000, 6, 15⟩, geeignet := .ja, vertretung1034 := false, landesschilehrerpruefung := true,
    hatBewilligung := false, bewilligungBis := none }

example : musterBewerber.bestellbar ⟨2027, 1, 4⟩ = .ja := by decide +kernel
/- Volljährig mit Beginn des 18. Geburtstags. -/
example : ({ musterBewerber with geburtstag := ⟨2009, 1, 4⟩ }).bestellbar ⟨2027, 1, 4⟩ = .ja := by decide +kernel
example : ({ musterBewerber with geburtstag := ⟨2009, 1, 5⟩ }).bestellbar ⟨2027, 1, 4⟩ = .nein := by decide +kernel
/- Bewilligung bis 4. Jänner 2026: am 4. Jänner 2027 offen, am 5. Jänner 2027 frei, am 3. Jänner 2027 gesperrt. -/
example : ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 3⟩ = .nein := by decide +kernel
example : ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 4⟩ = .offen := by decide +kernel
example : ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 5⟩ = .ja := by decide +kernel
example : ({ musterBewerber with hatBewilligung := true }).bestellbar ⟨2027, 1, 4⟩ = .nein := bewilligungsinhaber_nicht_bestellbar _ _ rfl

/-! ## Erlöschen und Widerruf (§ 54) -/

/-- § 54 Abs 2 lit a bis e: die Gründe des Widerrufs. -/
inductive Widerrufsgrund where
  /-- lit a: eine Voraussetzung nach § 52 Abs 1 lit a oder b ist nachträglich weggefallen. -/
  | voraussetzungWeggefallen
  /-- lit b: dem Organ wird die Schischulbewilligung erteilt. -/
  | bewilligungErteilt
  /-- lit c: Befugnisse wiederholt überschritten oder Dienstaufträge wiederholt nicht oder nicht ordnungsgemäß ausgeführt. -/
  | befugnisUeberschritten
  /-- lit d: ein mit der Stellung als Organ der öffentlichen Aufsicht unvereinbares Verhalten. -/
  | unvereinbaresVerhalten
  /-- lit e: Antrag des Tiroler Schilehrerverbandes aus sonstigen wichtigen Gründen. -/
  | antragDesVerbandes
  deriving DecidableEq, Repr

/-- § 54 Abs 3: dem Aufsichtsorgan kommt Parteistellung nur in den Fällen lit a bis d zu; der Verband ist in jedem Fall Partei. -/
def organIstPartei : Widerrufsgrund → Bool
  | .antragDesVerbandes => false
  | _ => true

/-- Beim Widerruf auf Antrag des Verbandes aus sonstigen Gründen hat das betroffene Organ keine Parteistellung. -/
theorem antrag_ohne_parteistellung (g : Widerrufsgrund) : organIstPartei g = false ↔ g = .antragDesVerbandes := by
  cases g <;> decide

example : organIstPartei .bewilligungErteilt = true := by decide
example : organIstPartei .antragDesVerbandes = false := (antrag_ohne_parteistellung _).2 rfl

/-- § 54 Abs 4: der Verzicht wird mit dem Einlangen bei der Landesregierung wirksam, oder zu dem in der Erklärung angegebenen späteren Zeitpunkt. -/
def verzichtWirksam (einlangen : Datum) (angegeben : Option Datum) : Datum :=
  match angegeben with
  | some a => if Datum.lt einlangen a then a else einlangen
  | none => einlangen

example : verzichtWirksam ⟨2027, 1, 4⟩ none = ⟨2027, 1, 4⟩ := by decide
example : verzichtWirksam ⟨2027, 1, 4⟩ (some ⟨2027, 4, 30⟩) = ⟨2027, 4, 30⟩ := by decide
example : verzichtWirksam ⟨2027, 1, 4⟩ (some ⟨2026, 12, 1⟩) = ⟨2027, 1, 4⟩ := by decide

/-! ## Aufsicht über den Verband (§ 55) -/

/-- § 55 Abs 5: die sechs Wochen ab dem Einlangen der Mitteilung (42 Tage; das Ende verschiebt sich nach § 33 Abs 2 AVG, **Lesart**). -/
def aufhebungsfristBis (einlangen : Datum) : Datum := fristendeAvg33 (einlangen.plusTage 42)

/-- § 55 Abs 5 Satz 3: ob ein mitgeteilter Beschluss über die Satzung oder den Mitgliedsbeitrag am Tag `stichtag` rechtswirksam ist: „Erfolgt keine
    Aufhebung, so wird der Beschluß mit dem Ablauf dieser Frist rechtswirksam.“ Eine innerhalb der Frist erfolgte Aufhebung schließt das aus. -/
def beschlussWirksam (einlangen stichtag : Datum) (aufgehoben : Bool) : Bool :=
  !aufgehoben && Datum.lt (aufhebungsfristBis einlangen) stichtag

/-- Ein aufgehobener Beschluss wird nie wirksam. -/
theorem aufgehoben_nie_wirksam (e t : Datum) : beschlussWirksam e t true = false := rfl

/-- § 55 Abs 5 Satz 2: die Landesregierung hat einen Beschluss, der dem Gesetz widerspricht, aufzuheben. Ob er widerspricht, ist eine Wertung. -/
def aufhebungPflicht (widerspricht : Wertung) : Wertung := widerspricht

example : aufhebungsfristBis ⟨2027, 1, 4⟩ = ⟨2027, 2, 15⟩ := by decide +kernel
/- 42 Tage nach Freitag, dem 13. November 2026, ist der 25. Dezember: Ende am Montag, dem 28. Dezember. -/
example : aufhebungsfristBis ⟨2026, 11, 13⟩ = ⟨2026, 12, 28⟩ := by decide +kernel
example : beschlussWirksam ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ false = false := by decide +kernel
example : beschlussWirksam ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ false = true := by decide +kernel
example : beschlussWirksam ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ true = false := aufgehoben_nie_wirksam _ _

/-- § 55 Abs 7 Satz 3: der Antrag, eine Wahl als ungültig zu erklären, muss binnen zwei Wochen nach ihrer Durchführung eingebracht werden. -/
def wahlanfechtungBis (wahl : Datum) : Datum := fristendeAvg33 (wahl.plusTage 14)

/-- § 55 Abs 7: ob eine Wahl als ungültig zu erklären ist: Antrag eines bei der Wahl anwesenden Wahlberechtigten (oder von Amts wegen), die
    Rechtswidrigkeit des Verfahrens erwiesen und von Einfluss auf das Ergebnis. -/
def wahlUngueltig (rechtswidrigErwiesen einflussAufErgebnis : Wertung) (antragRechtzeitig : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool antragRechtzeitig) (Wertung.und rechtswidrigErwiesen einflussAufErgebnis)

/-- § 55 Abs 7 letzter Satz: von Amts wegen ist eine Aufhebung nach dem Ablauf von zwei Monaten nach der Durchführung nicht mehr zulässig. Das
    Ende der zwei Monate ist eine Höchstfrist der Behörde; am rechnerischen Tag bleibt sie stehen (**Lesart**, keine Handlung der Partei). -/
def amtswegigZulaessig (wahl stichtag : Datum) : Bool := Datum.le stichtag (wahl.plusMonate 2)

example : wahlanfechtungBis ⟨2027, 1, 4⟩ = ⟨2027, 1, 18⟩ := by decide +kernel
example : amtswegigZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = true := by decide +kernel
example : amtswegigZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = false := by decide +kernel
example : wahlUngueltig .ja .ja true = .ja := by decide
example : wahlUngueltig .ja .nein true = .nein := by decide
example : wahlUngueltig .ja .offen true = .offen := by decide
example : wahlUngueltig .ja .ja false = .nein := by decide

/-- § 55 Abs 3: die Landesregierung ist mindestens eine Woche vor einer Sitzung schriftlich zu verständigen (7 Tage). -/
def verstaendigungRechtzeitig (sitzung verstaendigung : Datum) : Bool :=
  decide (verstaendigung.toTag + 7 ≤ sitzung.toTag)

example : verstaendigungRechtzeitig ⟨2027, 2, 8⟩ ⟨2027, 2, 1⟩ = true := by decide +kernel
example : verstaendigungRechtzeitig ⟨2027, 2, 8⟩ ⟨2027, 2, 2⟩ = false := by decide +kernel

end AustrianLawLean.TSchischG.Aufsicht
