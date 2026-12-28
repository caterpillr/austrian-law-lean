import AustrianLawLean.StmkFwG.Mitglieder
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Feuerwehrgesetz: Betriebsfeuerwehr-Quote, Verständigungsfristen, Ämterzahl, Ersatzwahlfristen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Feuerwehrgesetz – StFWG (LGBl. Nr. 13/2012; Gesetzesnummer 20000048), abgerufen am
28. Dezember 2026. Dokumente: § 8 `LST40036514`, § 10 `LST40036521`, § 12 `LST40036523`, § 26 `LST40036534`,
§ 29 `LST40000599`, § 30 `LST40036537`, § 31 `LST40036538`, § 40 `LST40036542`, § 41 `LST40036543`,
§ 10a `LST40022576`, § 50a `LST40036546`.

## Geltungsbeginn

§§ 8, 10, 12, 26, 30, 31, 40 und 41 in der modellierten Fassung seit 20. August 2026 (§ 50a Abs 6, LGBl.
Nr. 79/2026); § 29 seit 18. Februar 2012. § 30 Abs 3 wurde zusätzlich in der Fassung vom 18. Februar 2012 bis 19. August 2026
(`LST40000600`) gelesen. Die Funktionen mit Stichtag geben für frühere Tage `none`; die früheren
Fassungen sind nicht gelesen. Für laufende Funktionsperioden ordnet das Gesetz nichts an.

**§ 8 Abs 5 Satz 1 StFWG:** „Dem Bürgermeister ist der Zeitpunkt der Sitzung des Feuerwehrausschusses mindestens drei
Tage sowie der Zeitpunkt der Wehrversammlung mindestens 14 Tage vorher, jeweils schriftlich unter Anführung der
Tagesordnung, bekannt zu geben.“
**§ 8 Abs 8 Satz 3 StFWG:** „Die Funktion der Zugs- und Gruppenkommandanten endet jedenfalls mit Vollendung des
65. Lebensjahres.“
**§ 10 Abs 3 Sätze 1 und 2 StFWG:** „Für das Zahlenverhältnis gemäß Abs. 2 Z 3 gilt grundsätzlich eine Untergrenze der
Anzahl der Mitglieder nach §10a Abs. 1 Z 1 und 3 von 50 %.“ „In begründeten Ausnahmenfällen kann dieser Prozentsatz auf
ein Mindestmaß von 30 % verringert werden.“
**§ 10 Abs 8 Satz 1 StFWG (Auszug):** „… für einen Zeitraum von maximal 3 Jahren mit der örtlichen Feuerwehr einen
Vertrag zur Erfüllung der Pflichten gem. Abs. 2 …“
**§ 26 Abs 1 Sätze 4 und 5 StFWG:** „Feuerwehrmitglieder dürfen höchstens zwei gewählte Funktionen ausüben.“
„Feuerwehrmitglieder, die bereits zwei gewählte Funktionen ausüben und zu einer dritten Funktion gewählt werden sollen,
haben vor der Wahl die Erklärung abzugeben, welche Funktion sie für den Fall ihrer Wahl zurücklegen.“
**§ 29 Satz 4 StFWG:** „Wird die Genehmigung nicht innerhalb von drei Monaten von der Landesregierung versagt, gilt sie
als erteilt.“
**§ 31 Abs 3 Satz 2 StFWG:** „Der Betriebsinhaber hat binnen drei Wochen eine Zustimmungserklärung abzugeben oder eine
Ernennung vorzunehmen.“

## Lesarten

* **Quote:** Sie gilt nur für die mit Bescheid vorgeschriebene Betriebsfeuerwehr (§ 10 Abs 2 Z 3). Maßgebend ist das im
  Verpflichtungsbescheid festgelegte Zahlenverhältnis, hier als Anteil in Prozent aller Mitglieder. Ohne diese Angabe ist
  das Ergebnis `offen`, unter 30 % aber in jedem Fall `nein` (§ 10 Abs 3). Ein Bescheid unter 30 % ist keine
  modellierte Eingabe (`none`). Ein Bescheid zwischen 30 und 50 % gilt, ohne dass der Ausnahmefall nochmals geprüft
  wird.
* **Rückwärtsfristen (§§ 8 Abs 5 und 6, 12 Abs 5 und 6):** wie in `StmkFwG.Mitglieder.rueckwaerts`: nicht verschoben;
  liegt die Bekanntgabe zwischen dem vorangehenden Werktag und dem rechnerischen Tag, ist das Ergebnis `offen`.
* **Freie Tage (§§ 29, 31 Abs 3, 41 Abs 2):** Ob das Ende nach § 33 Abs 2 AVG rückt, ist nicht entschieden: `offen`.
* **Genehmigungsfiktion (§ 29):** Beginn der drei Monate nennt der Text nicht; das Modell nimmt die Vorlage an die
  Landesregierung. Am Tag des Ablaufs ist die Versagung noch möglich.
* **Drei Wochen (§ 31 Abs 3):** Beginn nennt der Text nicht; das Modell nimmt den Wahltag an.
* **Lehrgangsfrist (§ 30 Abs 3 Z 4):** zwei Jahre ab der ersten Wahl; die Funktion erlischt mit Ablauf des letzten Tages.

## Nicht modelliert

* § 26 Abs 6 Satz 3 (Ausschluss vom passiven Wahlrecht nach Nichtannahme in derselben Wahlperiode): eine reine Tatsache
  ohne eigene Rechnung.
* Die weiteren Aufgaben der §§ 8 Abs 1 bis 3 und 12 Abs 1 bis 3, die Vertretungsreihenfolge (Abs 7), § 10 Abs 2
  Z 1, 2 und 4 (Inhalt des Verpflichtungsbescheids) und die Genehmigungsverfahren der Abs 6 und 8.
* Die Höhe der Funktionsgebühren (§ 40 Abs 2, Dienstordnung) und des Aufwandsersatzes.
* § 41 Abs 2 im Übrigen (Entlassungsgründe, Zuständigkeit, Frist des Landesverwaltungsgerichts als Behördenfrist), darunter das Kandidaturverbot der entlassenen Person bei der
  Ersatzwahl (Satz 4).

## Rechtsprechung

Abfragen im RIS am 25. und 28. Dezember 2026 (siehe `StmkFwG.Mitglieder`); keine Entscheidung zu den hier modellierten
Sätzen bekannt. Das Modell folgt dem Wortlaut.

## Befunde

* **Der Bescheid entscheidet (`quote_grenzen`):** Ab 30 % eigener Beschäftigter sagt erst der Verpflichtungsbescheid,
  ob die Quote erfüllt ist; er kann auch mehr als 50 % verlangen. Unter 30 % ist sie nie erfüllt.
-/

-- Modultabelle: §§ 8, 10, 12, 26, 29, 30, 31, 40, 41 StFWG (Betriebsfeuerwehr-Quote, Fristen, Ämterzahl, Funktionsgebühren) | `quote_grenzen`, `ersatzwahl_nach_entlassung`

namespace AustrianLawLean.StmkFwG.Funktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkFwG.Mitglieder

def giltAb2012 : Datum := ⟨2012, 2, 18⟩

/-! ## Verständigungen (§§ 8 und 12) -/

inductive Sitzung where
  | ausschuss
  | wehrversammlung
  | wahlversammlung
  deriving DecidableEq, Repr

/-- §§ 8 Abs 5 und 12 Abs 5: Vorlauf der Bekanntgabe in Tagen. -/
def vorlaufTage : Sitzung → Nat
  | .ausschuss => 3
  | .wehrversammlung => 14
  | .wahlversammlung => 14

/-- §§ 8 Abs 5 und 6, 12 Abs 5 und 6: rechtzeitige schriftliche Bekanntgabe (§ 8 Abs 6 nennt nur Wehr- und
Wahlversammlung, je 14 Tage). `inhaltVollstaendig` heißt: alles, was die Bestimmung für den Empfänger verlangt (für die
Wahlversammlung gegenüber Bürgermeister und Betriebsinhaber nach § 8 Abs 5 bzw. § 12 Abs 5 nur der Zeitpunkt; gegenüber den
in Abs 6 genannten Kommandanten auch Tagesordnung und Ort);
die Empfänger sind nicht geprüft. Vor dem 20. August 2026 `none`. -/
def bekanntgabeRechtzeitig (s : Sitzung) (schriftlich inhaltVollstaendig : Bool) (bekanntgabe sitzung : Datum) : Option Wertung :=
  if Datum.lt sitzung giltAbNovelle2026 then none
  else some (Wertung.und (Wertung.ofBool (schriftlich && inhaltVollstaendig)) (rueckwaerts (vorlaufTage s) sitzung bekanntgabe))

/-- § 8 Abs 8 Satz 3 und § 12 Abs 8 Satz 3: ob die Altersgrenze erreicht ist (vollendet mit Beginn des Geburtstags,
§ 902 Abs 2 ABGB; 29. Februar: am 28.). `nein` heißt nicht, dass die Funktion fortbesteht (Satz 2). Die Funktion der
Zugs- und Gruppenkommandanten endet jedenfalls mit
Vollendung des 65. Lebensjahres. Vor dem 20. August 2026 `none`. -/
def zugskommandantEnde (geburt tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAbNovelle2026 then none
  else some (Wertung.ofBool (Datum.vollendetAmAnfang geburt tag 65))

/-! ## Betriebsfeuerwehr (§ 10) -/

/-- § 10 Abs 2 Z 3 und Abs 3: erfüllt eine mit Bescheid vorgeschriebene Betriebsfeuerwehr das Zahlenverhältnis?
`bescheidProzent` ist der im Verpflichtungsbescheid festgelegte Mindestanteil der Mitglieder nach § 10a Abs 1 Z 1 und 3
in Prozent (`none`: nicht angegeben). Ohne Bescheid sagt nur die Untergrenze von 30 % etwas: darunter `nein`, sonst
`offen`. `none` für eine nicht verpflichtete Betriebsfeuerwehr, bei unmöglichen Zahlen, bei einem Bescheid unter 30 %
oder über 100 % und vor dem 20. August 2026. -/
def quoteErfuellt (verpflichtet : Bool) (nachZ1oder3 gesamt : Nat) (bescheidProzent : Option Nat) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2026 || !verpflichtet || gesamt = 0 || gesamt < nachZ1oder3 then none
  else match bescheidProzent with
    | none => some (if 10 * nachZ1oder3 < 3 * gesamt then .nein else .offen)
    | some q =>
      if q < 30 || 100 < q then none
      else some (Wertung.ofBool (decide (q * gesamt ≤ 100 * nachZ1oder3)))

/-- § 10 Abs 8: ein Vertrag eines nach Abs 2 verpflichteten Betriebs mit der örtlichen Feuerwehr: nur wenn er die
Verpflichtungen (Abs 2 Z 3) nicht erfüllen kann und ein Vertrag nach Abs 6 nicht möglich ist, für höchstens drei Jahre, mit einer
Beitragsleistung nicht über den Errichtungskosten. Ob ein Ausnahmefall vorliegt und ob Ausrüstung und Einsatzstärke der
örtlichen Feuerwehr reichen (sonst ist die Genehmigung zu versagen), sind Wertungen. Die Genehmigung selbst wird nicht
geprüft; die Dauer zählt in begonnenen Monaten. Vor dem 20. August 2026 `none`. -/
def ortsfeuerwehrVertragZulaessig (verpflichtet kannNichtErfuellen abs6VertragNichtMoeglich : Bool)
    (dauerMonate beitragCent errichtungskostenCent : Nat) (ausnahmefall kapazitaetReicht : Wertung)
    (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2026 then none
  else some (Wertung.und (Wertung.ofBool (verpflichtet && kannNichtErfuellen && abs6VertragNichtMoeglich &&
    decide (dauerMonate ≤ 36) && decide (beitragCent ≤ errichtungskostenCent)))
    (Wertung.und ausnahmefall kapazitaetReicht))

/-! ## Ämter, Ausschluss von der Wahl, Wahlordnung (§§ 26, 29, 30) -/

/-- § 26 Abs 1 Sätze 4, 5 und 7: wer schon zwei gewählte Funktionen ausübt (der vom Betriebsinhaber bestimmte
Betriebsfeuerwehrkommandant zählt wie eine gewählte), braucht für die dritte vorher die Erklärung, welche er
zurücklegt. -/
def dritteFunktionZulaessig (gewaehlteFunktionen : Nat) (erklaerungAbgegeben : Bool) (stichtag : Datum) :
    Option Bool :=
  if Datum.lt stichtag giltAbNovelle2026 || 2 < gewaehlteFunktionen then none
  else some (decide (gewaehlteFunktionen < 2) || erklaerungAbgegeben)

/-- § 29 Satz 4: die Genehmigung der Wahlordnung gilt als erteilt, wenn die Landesregierung sie nicht innerhalb von
drei Monaten ab der Vorlage (Lesart) versagt. Fällt das Ende auf einen freien Tag, ist offen, ob es nach § 33 Abs 2 AVG
rückt. -/
def wahlordnungGiltAlsGenehmigt (vorlage heute : Datum) (versagtFristgerecht : Bool) : Option Wertung :=
  if Datum.lt vorlage giltAb2012 then none
  else some (Wertung.und (Wertung.ofBool (!versagtFristgerecht))
    (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vorlage 3) heute)))

/-- § 30 Abs 3 Z 4 Satz 3 (bis 19. August 2026: Z 5 Satz 3, gleichen Inhalts): wer die Lehrgänge nicht innerhalb von
zwei Jahren nach der ersten Wahl besucht, verliert die Organfunktion mit Ablauf des letzten Tages der Frist.
`fristgerechtBesucht` heißt: innerhalb dieser Frist. Fällt das Ende auf einen freien Tag, ist offen, ob es nach § 33 Abs 2 AVG
rückt. `none` für eine erste Wahl vor dem 18. Februar 2012. -/
def funktionErloschenOhneLehrgang (ersteWahl tag : Datum) (fristgerechtBesucht : Bool) : Option Wertung :=
  if Datum.lt ersteWahl giltAb2012 then none
  else some (Wertung.und (Wertung.ofBool (!fristgerechtBesucht))
    (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ersteWahl 24) tag)))

/-! ## Betriebsinhaber und Entlassung (§§ 31, 41) -/

/-- § 31 Abs 3 Satz 2: Zustimmungserklärung oder Ernennung binnen drei Wochen; als Beginn nimmt das Modell den Wahltag
(Lesart, der Text nennt keinen). Bei einem Ende an einem freien Tag ist offen, ob es nach § 33 Abs 2 AVG rückt. Vor dem
20. August 2026 `none`. -/
def zustimmungRechtzeitig (wahltag erklaerung : Datum) : Option Wertung :=
  if Datum.lt wahltag giltAbNovelle2026 then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage wahltag 21) erklaerung)

/-- § 41 Abs 2 Satz 4: die Wahlversammlung zur Ersatzwahl ist innerhalb von vier Wochen ab Rechtskraft der Entlassung
einzuberufen; Ende wie oben. `none` vor dem 20. August 2026 und für eine Einberufung vor der Rechtskraft. -/
def ersatzwahlEinberufungRechtzeitig (rechtskraft einberufung : Datum) : Option Wertung :=
  if Datum.lt rechtskraft giltAbNovelle2026 || Datum.lt einberufung rechtskraft then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage rechtskraft 28) einberufung)

/-! ## Funktionsgebühren (§ 40) -/

inductive Funktion where
  | landesfeuerwehrkommandant
  | landesfeuerwehrkommandantStellvertreter
  | bereichsfeuerwehrkommandant
  | bereichsfeuerwehrkommandantStellvertreter
  | abschnittsfeuerwehrkommandant
  | feuerwehrkommandant
  deriving DecidableEq, Repr

/-- § 40 Abs 1 Satz 2: Anspruch auf angemessene Funktionsgebühren gegenüber dem Landesfeuerwehrverband. Die
Bestimmung nennt nur Landes- und Bereichsfeuerwehrkommandanten samt Stellvertretern (`ja`). Für Abschnitts- und
Feuerwehrkommandanten sagt sie zu Funktionsgebühren nichts (`offen`). -/
def funktionsgebuehrAnspruch (f : Funktion) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2026 then none
  else some (match f with
    | .landesfeuerwehrkommandant | .landesfeuerwehrkommandantStellvertreter
    | .bereichsfeuerwehrkommandant | .bereichsfeuerwehrkommandantStellvertreter => .ja
    | .abschnittsfeuerwehrkommandant | .feuerwehrkommandant => .offen)

/-! ## Sätze -/

theorem funktionsgebuehren :
    funktionsgebuehrAnspruch .landesfeuerwehrkommandant ⟨2026, 9, 1⟩ = some .ja ∧
    funktionsgebuehrAnspruch .bereichsfeuerwehrkommandantStellvertreter ⟨2026, 9, 1⟩ = some .ja ∧
    funktionsgebuehrAnspruch .abschnittsfeuerwehrkommandant ⟨2026, 9, 1⟩ = some .offen ∧
    funktionsgebuehrAnspruch .feuerwehrkommandant ⟨2026, 9, 1⟩ = some .offen ∧
    funktionsgebuehrAnspruch .feuerwehrkommandant ⟨2026, 8, 19⟩ = none := by decide +kernel

/-- Unter 30 % eigener Beschäftigter ist die Quote auch mit Bescheid nie erfüllt. -/
theorem quote_unter_dreissig (e g : Nat) (b : Option Nat) (d : Datum) (w : Wertung) (h : 10 * e < 3 * g)
    (hw : quoteErfuellt true e g b d = some w) : w = .nein := by
  unfold quoteErfuellt at hw
  split at hw
  · cases hw
  · cases b with
    | none => simpa [h] using hw.symm
    | some q =>
      simp only at hw
      split at hw
      · cases hw
      · rename_i hq
        simp only [Bool.or_eq_true, decide_eq_true_eq, not_or, Nat.not_lt] at hq
        have h30 : 30 * g ≤ q * g := Nat.mul_le_mul_right g hq.1
        have : ¬ q * g ≤ 100 * e := by omega
        simpa [Wertung.ofBool, this] using hw.symm

theorem quote_grenzen :
    quoteErfuellt true 10 20 none ⟨2026, 9, 1⟩ = some .offen ∧
    quoteErfuellt true 6 20 none ⟨2026, 9, 1⟩ = some .offen ∧
    quoteErfuellt true 5 20 none ⟨2026, 9, 1⟩ = some .nein ∧
    quoteErfuellt true 8 20 (some 40) ⟨2026, 9, 1⟩ = some .ja ∧
    quoteErfuellt true 8 20 (some 50) ⟨2026, 9, 1⟩ = some .nein ∧
    quoteErfuellt true 10 20 (some 60) ⟨2026, 9, 1⟩ = some .nein ∧
    quoteErfuellt true 12 20 (some 60) ⟨2026, 9, 1⟩ = some .ja ∧
    quoteErfuellt true 8 20 (some 29) ⟨2026, 9, 1⟩ = none ∧
    quoteErfuellt true 6 20 (some 30) ⟨2026, 9, 1⟩ = some .ja ∧
    quoteErfuellt true 20 20 (some 100) ⟨2026, 9, 1⟩ = some .ja ∧
    quoteErfuellt true 20 20 (some 101) ⟨2026, 9, 1⟩ = none ∧
    quoteErfuellt false 5 20 none ⟨2026, 9, 1⟩ = none ∧
    quoteErfuellt true 0 0 none ⟨2026, 9, 1⟩ = none ∧
    quoteErfuellt true 21 20 none ⟨2026, 9, 1⟩ = none ∧
    quoteErfuellt true 10 20 (some 50) ⟨2026, 8, 19⟩ = none := by decide +kernel

theorem vertrag_grenzen :
    ortsfeuerwehrVertragZulaessig true true true 36 100 100 .ja .ja ⟨2026, 9, 1⟩ = some .ja ∧
    ortsfeuerwehrVertragZulaessig true true true 37 100 100 .ja .ja ⟨2026, 9, 1⟩ = some .nein ∧
    ortsfeuerwehrVertragZulaessig true true true 36 101 100 .ja .ja ⟨2026, 9, 1⟩ = some .nein ∧
    ortsfeuerwehrVertragZulaessig false true true 12 1 100 .ja .ja ⟨2026, 9, 1⟩ = some .nein ∧
    ortsfeuerwehrVertragZulaessig true false true 12 1 100 .ja .ja ⟨2026, 9, 1⟩ = some .nein ∧
    ortsfeuerwehrVertragZulaessig true true false 12 1 100 .ja .ja ⟨2026, 9, 1⟩ = some .nein ∧
    ortsfeuerwehrVertragZulaessig true true true 12 1 100 .ja .nein ⟨2026, 9, 1⟩ = some .nein ∧
    ortsfeuerwehrVertragZulaessig true true true 12 1 100 .offen .ja ⟨2026, 9, 1⟩ = some .offen := by decide +kernel

theorem aemter_und_wahl :
    dritteFunktionZulaessig 1 false ⟨2026, 9, 1⟩ = some true ∧ dritteFunktionZulaessig 2 false ⟨2026, 9, 1⟩ = some false ∧
    dritteFunktionZulaessig 2 true ⟨2026, 9, 1⟩ = some true ∧ dritteFunktionZulaessig 3 true ⟨2026, 9, 1⟩ = none := by decide +kernel

/-- Die Sitzung am Montag, 14. September 2026: der Feuerwehrausschuss braucht die Bekanntgabe bis Freitag, 11. September
(3 Tage), die Wehrversammlung bis 31. August. -/
theorem bekanntgabe_grenzen :
    bekanntgabeRechtzeitig .ausschuss true true ⟨2026, 9, 11⟩ ⟨2026, 9, 14⟩ = some .ja ∧
    bekanntgabeRechtzeitig .ausschuss true true ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ = some .nein ∧
    bekanntgabeRechtzeitig .wehrversammlung true true ⟨2026, 8, 31⟩ ⟨2026, 9, 14⟩ = some .ja ∧
    bekanntgabeRechtzeitig .wahlversammlung true true ⟨2026, 9, 1⟩ ⟨2026, 9, 14⟩ = some .nein ∧
    bekanntgabeRechtzeitig .wahlversammlung false true ⟨2026, 8, 31⟩ ⟨2026, 9, 14⟩ = some .nein ∧
    bekanntgabeRechtzeitig .ausschuss true false ⟨2026, 9, 11⟩ ⟨2026, 9, 14⟩ = some .nein ∧
    bekanntgabeRechtzeitig .ausschuss true true ⟨2026, 8, 1⟩ ⟨2026, 8, 19⟩ = none := by decide +kernel

/-- 15. April 2026 ist ein Mittwoch; der 11. April 2026 ein Samstag. -/
theorem wahlordnung_und_lehrgang :
    wahlordnungGiltAlsGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ false = some .nein ∧
    wahlordnungGiltAlsGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ false = some .ja ∧
    wahlordnungGiltAlsGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ true = some .nein ∧
    wahlordnungGiltAlsGenehmigt ⟨2026, 1, 11⟩ ⟨2026, 4, 12⟩ false = some .offen ∧
    funktionErloschenOhneLehrgang ⟨2027, 2, 1⟩ ⟨2029, 2, 1⟩ false = some .nein ∧
    funktionErloschenOhneLehrgang ⟨2027, 2, 1⟩ ⟨2029, 2, 2⟩ false = some .ja ∧
    funktionErloschenOhneLehrgang ⟨2027, 2, 1⟩ ⟨2029, 2, 2⟩ true = some .nein ∧
    funktionErloschenOhneLehrgang ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ false = some .ja ∧
    funktionErloschenOhneLehrgang ⟨2027, 2, 3⟩ ⟨2029, 2, 4⟩ false = some .offen ∧
    funktionErloschenOhneLehrgang ⟨2027, 2, 3⟩ ⟨2029, 2, 6⟩ false = some .ja ∧
    funktionErloschenOhneLehrgang ⟨2012, 2, 17⟩ ⟨2029, 1, 1⟩ false = none := by decide +kernel

/-- Der 31. Jänner 2027 ist ein Sonntag, der 29. März 2027 der Ostermontag. -/
theorem ersatzwahl_nach_entlassung :
    zustimmungRechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 1, 31⟩ = some .ja ∧
    zustimmungRechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ = some .offen ∧
    zustimmungRechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 2, 2⟩ = some .nein ∧
    zustimmungRechtzeitig ⟨2026, 8, 19⟩ ⟨2026, 9, 1⟩ = none ∧
    ersatzwahlEinberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some .ja ∧
    ersatzwahlEinberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .offen ∧
    ersatzwahlEinberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    ersatzwahlEinberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧
    ersatzwahlEinberufungRechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 30⟩ = none := by decide +kernel

theorem zugskommandant_grenzen :
    zugskommandantEnde ⟨1961, 9, 10⟩ ⟨2026, 9, 9⟩ = some .nein ∧
    zugskommandantEnde ⟨1961, 9, 10⟩ ⟨2026, 9, 10⟩ = some .ja ∧
    zugskommandantEnde ⟨1961, 9, 10⟩ ⟨2026, 8, 19⟩ = none := by decide +kernel

end AustrianLawLean.StmkFwG.Funktionen
