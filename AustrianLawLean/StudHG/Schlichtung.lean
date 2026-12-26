import AustrianLawLean.StudHG.Ausnahmen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Studentenheim: Schlichtungsverfahren und kirchliche Heime (§§ 18, 20 StudHG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986,
Gesetzesnummer `10009618`, zuletzt geändert durch BGBl. I Nr. 15/2019): § 18 (`NOR40212090`), § 20 (`NOR40212091`), ab 1. 9. 2019.

Zitate:
* **§ 18 Abs 1 StudHG:** „Schlichtungsverfahren in Studentenheimen dienen der außergerichtlichen Schlichtung von Streitigkeiten
  aus dem Benützungsvertrag sowie bei Nichteinigung über das Heimstatut unter Beiziehung eines Schlichters.“
* **§ 18 Abs 2 StudHG:** „In Studentenheimen, in denen eine Heimvertretung eingerichtet ist, haben Studentenheimbetreiber und
  Heimvertretung einvernehmlich einen Schlichter für eine im Heimstatut festzulegende Funktionsperiode von höchstens zwei
  Studentenheimjahren zu bestellen. Unterbleibt die einvernehmliche Bestellung, ist diese Funktion des Schlichters von der
  Ombudsstelle für Studierende wahrzunehmen. Die Anrufung des Schlichters durch den Heimbewohner setzt in Studentenheimen, in
  denen eine Heimvertretung eingerichtet ist, voraus, dass auch unter Beiziehung der Heimvertretung keine Einigung mit dem
  Studentenheimbetreiber erzielt werden konnte.“
* **§ 18 Abs 3 StudHG:** „In Studentenheimen, in denen keine Heimvertretung eingerichtet ist, ist auf Wunsch des betroffenen
  Heimbewohners ein Schlichter anlassbezogen ohne unnötigen Aufschub zu bestellen. Können sich der Studentenheimbetreiber und der
  betroffene Heimbewohner auf keinen Schlichter einigen, ist die Funktion des Schlichters von der Ombudsstelle für Studierende
  wahrzunehmen.“
* **§ 18 Abs 5 StudHG:** „Das Schlichtungsverfahren wird in Studentenheimen, in denen ein Schlichter gemäß Abs. 2 dauerhaft
  bestellt ist, mit dem Einlangen des schriftlichen Ersuchens um Streitschlichtung beim Schlichter, im Fall der anlassbezogenen
  Bestellung eines Schlichters (Abs. 3) mit der schriftlichen Bekanntgabe des Wunsches des Heimbewohners nach Durchführung eines
  Schlichtungsverfahrens an den Studentenheimbetreiber eingeleitet.“
* **§ 18 Abs 6 Satz 1 bis 3 StudHG:** „Die Teilnahme am Verfahren ist für beide Parteien freiwillig. Das Schlichtungsverfahren
  ist für den Heimbewohner kostenlos. Der Heimbewohner kann sich im Schlichtungsverfahren durch die Heimvertretung oder eine
  andere Person seines Vertrauens (zB einem Vertreter der Österreichischen Hochschülerinnen- und Hochschülerschaft) vertreten
  lassen.“
* **§ 18 Abs 8 StudHG:** „Das Verfahren ist beendet, wenn 1. das Ersuchen um Streitschlichtung zurückgezogen wird, 2. eine der
  Parteien die Teilnahme am Verfahren verweigert, 3. eine Einigung erzielt wurde oder 4. der Einigungsversuch erfolglos verlaufen
  ist. Mit der Bestätigung des Vorliegens eines Beendigungsgrundes durch den Schlichter gilt das Verfahren als beendet.“
* **§ 18 Abs 9 StudHG:** „Das Einbringen eines Ansuchens um Streitschlichtung gemäß Abs. 5 und die gehörige Fortsetzung eines
  Verfahrens vor dem Schlichter hemmen Anfang und Fortlauf der Verjährung sowie sonstiger Fristen zur Geltendmachung der vom
  Verfahren betroffenen Rechte und Ansprüche.“
* **§ 20 StudHG:** „Sofern der Studentenheimbetreiber eine gesetzlich anerkannte Kirche oder Religionsgesellschaft oder eine
  deren Einrichtungen ist, gelten § 6 Abs. 1 sowie die §§ 7 bis 12 mit der Maßgabe, dass dadurch nicht in die gemäß Art. 15 des
  Staatsgrundgesetzes über die allgemeinen Rechte der Staatsbürger, RGBl. Nr. 142/1867, bzw. gemäß dem Konkordat zwischen dem
  Heiligen Stuhl und der Republik Österreich vom 5. Juni 1933, BGBl. II Nr. 2/1934, in der jeweils geltenden Fassung,
  eingeräumten Rechte eingegriffen wird.“

## Geltungsbeginn

§ 21 Abs 4 StudHG setzt § 18 in der Fassung der BGBl. I Nr. 15/2019 mit dem 1. September 2019 in Kraft, ohne
Übergangsbestimmung. Bis 31. August 2019 war statt eines Schlichters ein Schlichtungsausschuss zu bilden (`NOR12128408`), der
Kündigung, Räumung und Höhe des Entgelts ausdrücklich nicht entschied. Die Funktionen mit `…Am` geben für frühere Stichtage
`none`. Stichtag ist der Tag der Anrufung oder Einleitung.

Funktionen ohne `…Am` setzen voraus, dass die beurteilte Handlung ab dem 1. September 2019 liegt.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "StudHG"` (Justiz 1 Treffer, RS0133964 zu § 12; VwGH, VfGH, LVwG je 0);
Entscheidungstexte (Justiz) nach ‚Studentenheim UND Schlichtung‘ 0 Treffer. Zu §§ 18 und 20 wurde nichts gefunden.

## Lesarten

* **Ombudsstelle als Ersatz (Abs 2 und 5):** Die erste Einleitungsart nennt einen ‚gemäß Abs. 2 dauerhaft bestellt‘
  Schlichter. Ob die Ombudsstelle, die bei unterbliebener einvernehmlicher Bestellung die Funktion wahrnimmt, so bestellt ist,
  sagt der Wortlaut nicht; der Einleitungstag ist dann `none`, wenn beide Daten verschieden sind.
* **Ablauf der gehemmten Frist:** Wie der Tag der Einleitung und der Tag der Bestätigung zählen, ordnet das Gesetz nicht an. Das
  Modell gibt eine Spanne: unten das rechnerische Ende plus Zahl der Tage zwischen beiden, unverschoben; oben ein Tag mehr und
  nach `Regel.zivilrecht` (§ 903 ABGB, Art. 5 EuFrÜb) verschoben. Ob verschoben wird, hängt von der Art der Frist ab, daher offen.
* **Frühjahr 2020:** Ob die gehemmte Frist dem § 2 1. COVID-19-JuBG (`NOR40221458`, „bei einem Gericht eine Klage oder ein
  Antrag“) oder einem anderen Gesetz zum Frühjahr 2020 unterliegt, hängt von der Frist ab. Berührt sie den 22. März bis
  30. April 2020, rückt die obere Grenze um die nicht eingerechneten Tage (§ 2 1. COVID-19-JuBG). `ende` ist das Ende ohne diese
  Verlängerung.
* **Zulässige Anrufung (Abs 2 und 9):** Die Spanne setzt voraus, dass die Anrufung zulässig war (mit Heimvertretung: gescheiterte
  Einigung, `anrufungZulaessig`). Ob ein unzulässiges Ersuchen hemmt, sagt das Gesetz nicht.
* **Ende des Verfahrens (Abs 8):** Satz 1 nennt die Gründe, Satz 2 lässt das Verfahren mit der Bestätigung „als beendet“ gelten.
  Dass es ohne Bestätigung nicht beendet ist, ist Lesart.
* **Anfang der Verjährung:** Beginnt die Frist erst während des Verfahrens, ist das Modell nicht zuständig (`none`).
* **Gehörige Fortsetzung:** Wird das Verfahren nicht gehörig fortgesetzt, sagt der Text nicht, ob die Hemmung entfällt oder
  nur endet (`none`).
* **§ 20:** Welcher Eingriff in Art 15 StGG oder das Konkordat vorliegt, ist eine Wertung; die Regel nimmt nur die betroffenen
  Bestimmungen aus, soweit sie eingreifen würden.

## Befunde

* In Heimen mit Heimvertretung kann der Bewohner den Schlichter nicht sofort anrufen; erst nach gescheiterter Einigung unter
  Beiziehung der Heimvertretung (`anrufung_mit_heimvertretung`, ausgewiesen).
* Ohne gehörige Fortsetzung oder bei Einleitung nach dem rechnerischen Fristende gibt das Modell keine gehemmte Frist an
  (`hemmung_nicht_gehoerig`, `hemmung_nach_fristende`, ausgewiesen); das heißt nicht, dass die Frist nicht gehemmt ist.

## Nicht modelliert

* § 18 Abs 4 (Ziel des Schlichters), Abs 6 Satz 1 (Freiwilligkeit) und Satz 3 (Vertretung), Abs 7 (Informationen und
  Verschwiegenheit).
* Ob eine Streitigkeit „aus dem Benützungsvertrag“ ist (Tatsache der Eingabe) und was eine Vereinbarung im Vertrag
  (Schlichtungsklausel, § 5 Abs 2) daran ändert.
* Ob die Verschwiegenheit verletzt ist; die Rechtsfolgen eines Vergleichs im Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 20 StudHG | `hemmung_spanne`, `anrufung_mit_heimvertretung` (ausgewiesen)

namespace AustrianLawLean.StudHG.Schlichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel)
open AustrianLawLean.StudHG.Ausnahmen (inFassung)

/-! ## Bestellung und Anrufung (§ 18 Abs 2 und 3) -/

/-- Wer die Funktion des Schlichters wahrnimmt. -/
inductive Schlichter where
  /-- Einvernehmlich bestellt. -/
  | bestellt
  /-- Ombudsstelle für Studierende (Ersatz). -/
  | ombudsstelle
  deriving DecidableEq, Repr

/-- § 18 Abs 2 Satz 1 und 2, Abs 3 Satz 2: Einigen sich die Beteiligten (mit Heimvertretung: Betreiber und Heimvertretung,
    sonst Betreiber und Heimbewohner), ist es der bestellte Schlichter, sonst die Ombudsstelle. -/
def schlichter (einigung : Bool) : Schlichter := if einigung then .bestellt else .ombudsstelle

/-- Ausgewiesen: Ohne Einigung fällt die Funktion an die Ombudsstelle, mit Einigung nicht. -/
theorem schlichter_beispiele : schlichter false = .ombudsstelle ∧ schlichter true = .bestellt := by decide

/-- § 18 Abs 2 Satz 1: Die im Heimstatut festgelegte Funktionsperiode darf höchstens zwei Studentenheimjahre betragen. -/
def funktionsperiodeZulaessig (studentenheimjahre : Nat) : Bool := decide (studentenheimjahre ≤ 2)

/-- Grenze: zwei Jahre ja, drei nein. -/
theorem funktionsperiode_grenze : funktionsperiodeZulaessig 2 = true ∧ funktionsperiodeZulaessig 3 = false := by decide

/-- § 18 Abs 2 Satz 3 und Abs 3 Satz 1: Darf der Heimbewohner den Schlichter anrufen? Mit Heimvertretung erst, wenn auch unter
    Beiziehung der Heimvertretung keine Einigung erzielt wurde (`einigungGescheitertMitVertretung`); ohne Heimvertretung genügt
    der Wunsch. -/
def anrufungZulaessig (heimvertretung einigungGescheitertMitVertretung wunsch : Bool) : Bool :=
  if heimvertretung then einigungGescheitertMitVertretung && wunsch else wunsch

/-- **Satz:** Mit Heimvertretung setzt die Anrufung das Scheitern der Einigung voraus. Ausgewiesen. -/
theorem anrufung_mit_heimvertretung (g w : Bool) (h : anrufungZulaessig true g w = true) : g = true := by
  cases g
  · simp [anrufungZulaessig] at h
  · rfl

/-- Beide Seiten. -/
theorem anrufung_beispiele :
    anrufungZulaessig true false true = false ∧ anrufungZulaessig true true true = true ∧
    anrufungZulaessig false false true = true ∧ anrufungZulaessig false false false = false := by decide

/-- Anrufung nach § 18 in der heutigen Fassung ab 1. 9. 2019; davor `none` (Schlichtungsausschuss). -/
def anrufungAm (stichtag : Datum) (heimvertretung gescheitert wunsch : Bool) : Option Bool :=
  if inFassung stichtag then some (anrufungZulaessig heimvertretung gescheitert wunsch) else none

/-- Grenztag. -/
theorem anrufung_stichtag :
    anrufungAm ⟨2019, 8, 31⟩ false false true = none ∧ anrufungAm ⟨2019, 9, 1⟩ false false true = some true := by decide

/-! ## Einleitung (§ 18 Abs 5) -/

/-- Die Lage des Heims für die Einleitung. -/
inductive Lage where
  /-- Ein nach Abs 2 dauerhaft bestellter Schlichter. -/
  | dauerschlichter
  /-- Anlassbezogene Bestellung nach Abs 3. -/
  | anlassbezogen
  /-- Heimvertretung ohne einvernehmliche Bestellung: Ombudsstelle (Abs 2 Satz 2). -/
  | ombudsstelleErsatz
  deriving DecidableEq, Repr

/-- § 18 Abs 5: Tag der Einleitung. `einlangen`: Einlangen des schriftlichen Ersuchens beim Schlichter; `bekanntgabe`:
    schriftliche Bekanntgabe des Wunsches an den Betreiber. Für die Ombudsstelle als Ersatz nur, wenn beide Tage gleich sind. -/
def einleitungstag (l : Lage) (einlangen bekanntgabe : Datum) : Option Datum :=
  match l with
  | .dauerschlichter => some einlangen
  | .anlassbezogen => some bekanntgabe
  | .ombudsstelleErsatz => if einlangen = bekanntgabe then some einlangen else none

/-- Die drei Lagen. -/
theorem einleitung_beispiele_studhg :
    einleitungstag .dauerschlichter ⟨2027, 3, 5⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 5⟩ ∧
    einleitungstag .anlassbezogen ⟨2027, 3, 5⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    einleitungstag .ombudsstelleErsatz ⟨2027, 3, 5⟩ ⟨2027, 3, 1⟩ = none ∧
    einleitungstag .ombudsstelleErsatz ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ := by decide

/-! ## Kosten (§ 18 Abs 6) -/

/-- Parteien des Verfahrens. -/
inductive Partei where
  | heimbewohner
  | betreiber
  deriving DecidableEq, Repr

/-- § 18 Abs 6 Satz 2: Kostenlos ist das Verfahren für den Heimbewohner; über den Betreiber sagt das Gesetz nichts (`none`). -/
def kostenlos : Partei → Option Bool
  | .heimbewohner => some true
  | .betreiber => none

/-- Ausgewiesen: Die Kostenfreiheit ist nur dem Heimbewohner zugesagt. -/
theorem kosten_nur_heimbewohner : kostenlos .heimbewohner = some true ∧ kostenlos .betreiber = none := ⟨rfl, rfl⟩

/-! ## Beendigung (§ 18 Abs 8) -/

/-- Die vier Beendigungsgründe. -/
inductive Grund where
  | zurueckgezogen
  | teilnahmeVerweigert
  | einigung
  | erfolglos
  deriving DecidableEq, Repr

/-- § 18 Abs 8: Beendet ist das Verfahren erst mit der Bestätigung eines Beendigungsgrundes durch den Schlichter. -/
def beendet (grund : Option Grund) (bestaetigt : Bool) : Bool := grund.isSome && bestaetigt

/-- **Satz:** Ohne Bestätigung ist das Verfahren nicht beendet, auch nicht bei einer Einigung. -/
theorem ohne_bestaetigung_nicht_beendet (g : Option Grund) : beendet g false = false := by
  cases g <;> rfl

/-- Beispiel: Einigung mit Bestätigung beendet, ohne Grund nichts. -/
theorem beendet_beispiele_studhg : beendet (some .einigung) true = true ∧ beendet none true = false := by decide

/-! ## Hemmung (§ 18 Abs 9) -/

/-- § 18 Abs 9: Ende einer laufenden Frist nach einem Schlichtungsverfahren, als Spanne. Unten: rechnerisches Ende plus die Tage
    zwischen `einleitung` (`einleitungstag`) und `bestaetigung` (Bestätigung der Beendigung), unverschoben; oben: ein Tag mehr und
    nach `Regel.zivilrecht` mit dem Kalender `k` verschoben. `beginn` und `ende`: rechnerischer Beginn und Ende der Frist ohne
    das Verfahren und ohne eine Verlängerung wegen des Frühjahrs 2020 (dann rückt die obere Grenze); `gehoerig`: Das Verfahren wurde gehörig fortgesetzt. Vorausgesetzt ist eine zulässige Anrufung. `none` („weiß
    das Modell nicht“): Einleitung nach dem rechnerischen Ende oder vor dem Beginn, unmögliche Daten, nicht gehörig
    fortgesetzt oder Beginn vor dem Jahr 2000 (die Tageszählung reicht nicht weiter zurück). -/
def gehemmtesEnde (k : Fristkalender) (beginn ende einleitung bestaetigung : Datum) (gehoerig : Bool) : Option (Datum × Datum) :=
  if beginn.gueltig && ende.gueltig && einleitung.gueltig && bestaetigung.gueltig && gehoerig && decide (2000 ≤ beginn.jahr) && Datum.le beginn einleitung && Datum.le einleitung ende && Datum.le einleitung bestaetigung then
    let roh := Datum.toTag ende + (Datum.toTag bestaetigung - Datum.toTag einleitung)
    let oben := Datum.ofTag (roh + 1)
    let oben := if GrundverkehrFrist.beruehrt2020 beginn oben then GrundverkehrFrist.verlaengertAntrag beginn oben else oben
    some (Datum.ofTag roh, Datum.ofTag (Regel.zivilrecht.ende k oben.toTag).spaet)
  else none

/-- **Satz:** Liegt die Einleitung nach dem rechnerischen Fristende, gibt das Modell kein gehemmtes Ende an. Ausgewiesen. -/
theorem hemmung_nach_fristende (k : Fristkalender) (b e i s : Datum) (g : Bool) (h : Datum.le i e = false) :
    gehemmtesEnde k b e i s g = none := by
  simp [gehemmtesEnde, h]

/-- Ein unmögliches Datum (31. Februar 2027) gibt kein Ergebnis. -/
theorem hemmung_unmoegliches_datum :
    gehemmtesEnde {} ⟨2024, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 2, 31⟩ ⟨2027, 3, 31⟩ true = none := by decide +kernel

/-- **Satz:** Ohne gehörige Fortsetzung gibt das Modell kein Ende an. Ausgewiesen. -/
theorem hemmung_nicht_gehoerig (k : Fristkalender) (b e i s : Datum) : gehemmtesEnde k b e i s false = none := by
  simp [gehemmtesEnde]

/-- Beispiel: Frist bis 30. 4. 2027, Ersuchen am 1. 3. 2027, Bestätigung am 31. 3. 2027 (30 Tage): das Ende liegt zwischen dem
    30. 5. (Sonntag) und dem 31. 5. 2027; bei Bestätigung am 30. 3. reicht die Spanne vom 29. 5. (Samstag) bis zum 31. 5. -/
theorem hemmung_spanne :
    gehemmtesEnde { karfreitagNotifiziert := .nein } ⟨2024, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ true
      = some (⟨2027, 5, 30⟩, ⟨2027, 5, 31⟩) ∧
    gehemmtesEnde { karfreitagNotifiziert := .nein } ⟨2024, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ true
      = some (⟨2027, 5, 29⟩, ⟨2027, 5, 31⟩) := by decide +kernel

/-- Frist bis 30. April 2020, Ersuchen am 2. März, Bestätigung am 31. März 2020: die obere Grenze rückt um die 40 Tage des
    Frühjahrs 2020 (bis 9. Juli), die untere bleibt am 29. Mai. -/
theorem hemmung_fruehjahr_2020 :
    gehemmtesEnde { karfreitagNotifiziert := .nein } ⟨2017, 4, 30⟩ ⟨2020, 4, 30⟩ ⟨2020, 3, 2⟩ ⟨2020, 3, 31⟩ true
      = some (⟨2020, 5, 29⟩, ⟨2020, 7, 9⟩) := by decide +kernel

/-- Beide Seiten: am rechnerisch letzten Tag eingelangt gibt es ein Ergebnis, einen Tag später keines. -/
theorem hemmung_grenze_studhg :
    (gehemmtesEnde {} ⟨2024, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 4, 30⟩ true).isSome = true ∧
    gehemmtesEnde {} ⟨2024, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 5, 1⟩ ⟨2027, 5, 1⟩ true = none := by decide +kernel

/-- Hemmung nach § 18 Abs 9 in der heutigen Fassung ab 1. 9. 2019 (Tag der Einleitung); davor `none`. -/
def gehemmtesEndeAm (k : Fristkalender) (beginn ende einleitung bestaetigung : Datum) (gehoerig : Bool) :
    Option (Datum × Datum) :=
  if inFassung einleitung then gehemmtesEnde k beginn ende einleitung bestaetigung gehoerig else none

/-- Grenztag. -/
theorem hemmung_stichtag :
    gehemmtesEndeAm {} ⟨2019, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2019, 8, 31⟩ ⟨2019, 9, 30⟩ true = none ∧
    (gehemmtesEndeAm {} ⟨2019, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2019, 9, 1⟩ ⟨2019, 9, 30⟩ true).isSome = true := by decide +kernel

/-! ## Kirchliche Heime (§ 20) -/

/-- Die Bestimmungen, die § 20 nennt. -/
inductive Regelung where
  | paragraf6Abs1
  | paragraf7
  | paragraf8
  | paragraf9
  | paragraf10
  | paragraf11
  | paragraf12
  /-- Jede andere Bestimmung des StudHG. -/
  | andere
  deriving DecidableEq, Repr

/-- § 20: Gilt die Regelung uneingeschränkt? Für kirchliche Betreiber (und deren Einrichtungen) gelten die genannten nur, soweit
    sie nicht in die Rechte nach Art 15 StGG oder dem Konkordat eingreifen (`eingriff`, Voreinstellung offen). -/
def giltUneingeschraenkt (kirchlich : Bool) (r : Regelung) (eingriff : Wertung := .offen) : Wertung :=
  if kirchlich && r != .andere then Wertung.nicht eingriff else .ja

/-- **Satz:** Andere Bestimmungen als die genannten berührt § 20 nicht. -/
theorem andere_unberuehrt (k : Bool) (e : Wertung) : giltUneingeschraenkt k .andere e = .ja := by
  cases k <;> rfl

/-- Beispiele: ohne Kirche uneingeschränkt; mit Kirche und Eingriff nicht; ohne Feststellung offen. -/
theorem kirchlich_beispiele :
    giltUneingeschraenkt false .paragraf12 .ja = .ja ∧ giltUneingeschraenkt true .paragraf12 .ja = .nein ∧
    giltUneingeschraenkt true .paragraf12 .nein = .ja ∧ giltUneingeschraenkt true .paragraf7 = .offen := by decide

end AustrianLawLean.StudHG.Schlichtung
