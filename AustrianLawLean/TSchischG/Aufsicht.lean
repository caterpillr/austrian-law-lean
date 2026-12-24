import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.TSchischG.Ausflugsverkehr

/-!
# Tiroler Schischulgesetz 1995: Aufsichtsorgane und Aufsicht über den Verband (§§ 52, 54, 55)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 24. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183).
Dokumentnummern (§ 51 Abs 1a aus der Gesamtfassung): § 52 `LTI40049897`, § 54 `LTI40034882`, § 55 `LTI40029433`.

* **§ 52 Abs 1 TSchischG:** bestellt werden dürfen nur Personen, die unter anderem „weder die Schischulbewilligung besitzen noch in dem der
  Bestellung unmittelbar vorangegangenen Jahr eine solche Bewilligung besessen haben.“
* **§ 51 Abs 1a TSchischG:** für die zur Unterstützung der Bezirksverwaltungsbehörde bestellten Personen gelten §§ 53 und 54 (ohne Abs 2 lit e)
  sinngemäß, und der Verband hat im Widerrufsverfahren keine Parteistellung.
* **§ 54 Abs 3 TSchischG:** „Im Verfahren zum Widerruf der Bestellung nach Abs. 2 kommt dem Tiroler Schilehrerverband, in den Fällen des Abs. 2
  lit. a bis d auch dem Aufsichtsorgan, Parteistellung zu.“
* **§ 54 Abs 4 TSchischG:** der Verzicht „wird mit dem Einlangen der Verzichtserklärung bei der Landesregierung unwiderruflich und, sofern in der
  Verzichtserklärung nicht ein späterer Zeitpunkt angegeben ist, wirksam.“
* **§ 55 Abs 5 TSchischG:** „Die Landesregierung hat Beschlüsse, die diesem Gesetz widersprechen, innerhalb von sechs Wochen nach dem Einlangen der
  Mitteilung aufzuheben. Erfolgt keine Aufhebung, so wird der Beschluß mit dem Ablauf dieser Frist rechtswirksam.“
* **§ 55 Abs 7 TSchischG:** „Ein solcher Antrag muß binnen zwei Wochen nach der Durchführung der Wahl bei der Landesregierung eingebracht werden.
  Eine Aufhebung der Wahl von Amts wegen ist nach dem Ablauf von zwei Monaten nach ihrer Durchführung nicht mehr zulässig.“

## Geltungsbeginn

§ 52 gilt seit dem 1. Jänner 2024, § 54 seit dem 1. Jänner 2014, § 55 seit dem 3. Februar 1995. `fassungAb` ist der 1. Jänner 2024;
`Bewerber.bestellbarAm` gibt für frühere Bestellungen `offen`. Übergangsbestimmungen zu diesen Paragraphen stehen in § 58 nicht.

## Rechtsprechung

Für §§ 52, 54 und 55 wurde die Rechtsprechung nicht abgefragt.

## Befunde

* **Ein Jahr Abstand zur eigenen Schischule** (`ohneFruehereBewilligung`): ‚Das vorangegangene Jahr‘ kann die zwölf Monate vor der Bestellung oder das
  Kalenderjahr davor meinen. Wo beide verschieden ausgehen, ist das Ergebnis offen.
* **Bei Widerruf auf Antrag des Verbandes ist das Organ nicht Partei** (`antrag_ohne_parteistellung`).

## Nicht modelliert

* Die Aufgaben und Befugnisse der Kontrollorgane (§ 51; von Abs 1a nur die Parteistellung, `verbandIstPartei`), Angelobung und Dienstausweis (§ 53), die Befangenheit (§ 52 Abs 3), das Erlöschen durch
  Tod (§ 54 Abs 1) und die Widerrufsgründe als Wertungen.
* § 55 Abs 2, 4, 6 und 8 (Teilnahme, Auskunft, Ersatzvornahme) und die Pflicht zur Aufhebung nach Abs 5 Satz 2.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 54, 55 Tiroler Schischulgesetz 1995, Aufsichtsorgane und Verbandsaufsicht | `bewilligungsinhaber_nicht_bestellbar`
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

/-- § 52 Abs 1 lit d: „in dem der Bestellung unmittelbar vorangegangenen Jahr“ keine Bewilligung: die zwölf Monate, die am Tag der Bestellung enden
    oder das Kalenderjahr davor (**zwei Lesarten**, beide werden gerechnet; bei Abweichung offen). Liegt das Ende der Bewilligung auf den Tag
    genau ein Jahr zurück, ist auch in der ersten Lesart offen, ob dieser Tag noch in das Jahr fällt. Annahme: Eine im laufenden Jahr beendete
    Bewilligung bestand schon im Vorjahr. -/
def ohneFruehereBewilligung (bestellung : Datum) : Option Datum → Wertung
  | none => .ja
  | some ende =>
      if Datum.lt (ende.plusJahre 1) bestellung then (if ende.jahr + 1 < bestellung.jahr then .ja else .offen)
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
/- Bewilligung bis 4. Jänner 2026: am 3. Jänner 2027 gesperrt, am 4. und 5. Jänner 2027 offen (Kalenderjahr 2026), 2028 frei. -/
example : ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 3⟩ = .nein := by decide +kernel
example : ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 4⟩ = .offen := by decide +kernel
example : ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 5⟩ = .offen := by decide +kernel
example : ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2028, 1, 1⟩ = .ja := by decide +kernel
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

/-- § 54 Abs 3: dem Aufsichtsorgan des Verbandes kommt Parteistellung nur in den Fällen lit a bis d zu. -/
def organIstPartei : Widerrufsgrund → Bool
  | .antragDesVerbandes => false
  | _ => true

/-- Ausgewiesen (entfaltet die Definition): Beim Widerruf auf Antrag des Verbandes aus sonstigen Gründen hat das betroffene Organ keine Parteistellung. -/
theorem antrag_ohne_parteistellung (g : Widerrufsgrund) : organIstPartei g = false ↔ g = .antragDesVerbandes := by
  cases g <;> decide

example : organIstPartei .bewilligungErteilt = true := by decide
example : organIstPartei .antragDesVerbandes = false := (antrag_ohne_parteistellung _).2 rfl

/-- § 54 Abs 3 und § 51 Abs 1a: ob dem Tiroler Schilehrerverband im Widerrufsverfahren Parteistellung zukommt. Bei den Aufsichtsorganen des
    Verbandes ja; bei den zur Unterstützung der Bezirksverwaltungsbehörde bestellten Personen (`fuerBehoerde`) nein, und dort gilt lit e nicht
    (§ 51 Abs 1a nennt nur § 54 Abs 2 lit a bis d; `none` für diesen Grund). -/
def verbandIstPartei (fuerBehoerde : Bool) (g : Widerrufsgrund) : Option Bool :=
  if fuerBehoerde then (if g = .antragDesVerbandes then none else some false) else some true

example : verbandIstPartei false .antragDesVerbandes = some true := by decide
example : verbandIstPartei true .bewilligungErteilt = some false := by decide
example : verbandIstPartei true .antragDesVerbandes = none := by decide

/-- § 54 Abs 4: der Verzicht wird mit dem Einlangen bei der Landesregierung wirksam, oder zu dem in der Erklärung angegebenen späteren Zeitpunkt. -/
def verzichtWirksam (einlangen : Datum) (angegeben : Option Datum) : Datum :=
  match angegeben with
  | some a => if Datum.lt einlangen a then a else einlangen
  | none => einlangen

example : verzichtWirksam ⟨2027, 1, 4⟩ none = ⟨2027, 1, 4⟩ := by decide
example : verzichtWirksam ⟨2027, 1, 4⟩ (some ⟨2027, 4, 30⟩) = ⟨2027, 4, 30⟩ := by decide
example : verzichtWirksam ⟨2027, 1, 4⟩ (some ⟨2026, 12, 1⟩) = ⟨2027, 1, 4⟩ := by decide

/-! ## Aufsicht über den Verband (§ 55) -/

/-- § 55 Abs 5: die sechs Wochen ab dem Einlangen der Mitteilung (42 Tage). Es ist eine Höchstfrist der Behörde; ob ein Ende an einem freien Tag auf
    den nächsten Werktag rückt, sagt der Text nicht (**Lesart** offen: zwischen dem rechnerischen und dem nach § 33 Abs 2 AVG verschobenen Tag). -/
def aufhebungsfrist (einlangen : Datum) : Ende :=
  let t := einlangen.plusTage 42
  if einlangen.jahr < 2000 then .offen 0 0
  else Ende.aus t.toTag (fristendeAvg33 t).toTag

/-- § 55 Abs 5 Satz 3: ob ein mitgeteilter Beschluss über die Satzung oder den Mitgliedsbeitrag am Tag `stichtag` rechtswirksam ist: „Erfolgt keine
    Aufhebung, so wird der Beschluß mit dem Ablauf dieser Frist rechtswirksam.“ `aufhebung` ist der Tag einer Aufhebung; eine Aufhebung innerhalb
    der Frist schließt die Wirksamkeit aus, eine spätere nicht (**Lesart**). Vor dem Jahr 2000 `offen`. -/
def beschlussWirksam (einlangen stichtag : Datum) (aufhebung : Option Datum) : Wertung :=
  if einlangen.jahr < 2000 ∨ stichtag.jahr < 2000 then .offen
  else
    let aufgehobenInFrist := match aufhebung with
      | none => .nein
      | some a => (aufhebungsfrist einlangen).rechtzeitig a.toTag
    Wertung.und (Wertung.nicht ((aufhebungsfrist einlangen).rechtzeitig stichtag.toTag)) (Wertung.nicht aufgehobenInFrist)

example : beschlussWirksam ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ none = .nein := by decide +kernel
example : beschlussWirksam ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ none = .ja := by decide +kernel
example : beschlussWirksam ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ (some ⟨2027, 2, 15⟩) = .nein := by decide +kernel
example : beschlussWirksam ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ (some ⟨2027, 2, 16⟩) = .ja := by decide +kernel
/- 42 Tage nach Freitag, dem 13. November 2026, ist der 25. Dezember (Feiertag, verschoben auf den 28.): dazwischen offen. -/
example : beschlussWirksam ⟨2026, 11, 13⟩ ⟨2026, 12, 25⟩ none = .nein := by decide +kernel
example : beschlussWirksam ⟨2026, 11, 13⟩ ⟨2026, 12, 26⟩ none = .offen := by decide +kernel
example : beschlussWirksam ⟨2026, 11, 13⟩ ⟨2026, 12, 29⟩ none = .ja := by decide +kernel

/-- § 55 Abs 7 Satz 3: der Antrag, eine Wahl als ungültig zu erklären, muss binnen zwei Wochen nach ihrer Durchführung eingebracht werden. -/
def wahlanfechtungBis (wahl : Datum) : Datum := fristendeAvg33 (wahl.plusTage 14)

/-- § 55 Abs 7 Satz 2: ob eine Wahl als ungültig zu erklären ist: „auf Antrag eines bei der Wahl anwesenden Wahlberechtigten oder von Amts wegen“,
    wenn die Rechtswidrigkeit des Verfahrens erwiesen und von Einfluss auf das Ergebnis ist. `antragRechtzeitig`: ein solcher Antrag wurde binnen
    zwei Wochen eingebracht; `amtswegig`: die Aufhebung von Amts wegen ist noch zulässig (`amtswegigZulaessig`). -/
def wahlUngueltig (rechtswidrigErwiesen einflussAufErgebnis : Wertung) (antragRechtzeitig amtswegig : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (antragRechtzeitig || amtswegig)) (Wertung.und rechtswidrigErwiesen einflussAufErgebnis)

/-- § 55 Abs 7 letzter Satz: von Amts wegen ist eine Aufhebung nach dem Ablauf von zwei Monaten nach der Durchführung nicht mehr zulässig. Das
    Ende der zwei Monate ist eine Höchstfrist der Behörde; am rechnerischen Tag bleibt sie stehen (**Lesart**: die Frist bindet die Behörde; die
    Gegenlesart verschöbe sie an einem freien Tag auf den nächsten Werktag, § 33 Abs 2 AVG). -/
def amtswegigZulaessig (wahl stichtag : Datum) : Bool := Datum.le stichtag (wahl.plusMonate 2)

example : wahlanfechtungBis ⟨2027, 1, 4⟩ = ⟨2027, 1, 18⟩ := by decide +kernel
example : amtswegigZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = true := by decide +kernel
example : amtswegigZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = false := by decide +kernel
example : wahlUngueltig .ja .ja true false = .ja := by decide
example : wahlUngueltig .ja .ja false true = .ja := by decide
example : wahlUngueltig .ja .nein true true = .nein := by decide
example : wahlUngueltig .ja .offen true false = .offen := by decide
example : wahlUngueltig .ja .ja false false = .nein := by decide

/-- § 55 Abs 3: die Landesregierung ist mindestens eine Woche vor einer Sitzung schriftlich zu verständigen (7 Tage zurück). -/
def verstaendigungRechtzeitig (sitzung verstaendigung : Datum) : Wertung := Ausflugsverkehr.vorherRechtzeitig sitzung 7 verstaendigung

example : verstaendigungRechtzeitig ⟨2027, 2, 8⟩ ⟨2027, 2, 1⟩ = .ja := by decide +kernel
example : verstaendigungRechtzeitig ⟨2027, 2, 8⟩ ⟨2027, 2, 2⟩ = .nein := by decide +kernel

/-! ## Stand der Fassung -/

/-- Die modellierten Fassungen gelten seit dem 1. Jänner 2024: § 52 seit 1. Jänner 2024, § 54 seit 1. Jänner 2014, § 55 seit 3. Februar 1995. -/
def fassungAb : Datum := ⟨2024, 1, 1⟩

/-- § 52 Abs 1 für eine Bestellung am Tag `stichtag`: vor `fassungAb` offen (ältere Fassung, nicht modelliert). -/
def Bewerber.bestellbarAm (b : Bewerber) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungAb then .offen else b.bestellbar stichtag

example : musterBewerber.bestellbarAm ⟨2023, 12, 31⟩ = .offen := by decide +kernel
example : musterBewerber.bestellbarAm ⟨2024, 1, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.TSchischG.Aufsicht
