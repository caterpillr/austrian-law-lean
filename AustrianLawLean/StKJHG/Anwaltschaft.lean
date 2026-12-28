import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Kinder- und Jugendanwaltschaft (§§ 39, 40)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Gesetzesnummer 20001012. Dokumentnummern: § 39 `LST40017790` (ab
31. 12. 2014; davor `LST40014825`), § 40 `LST40014826` (ab 31. 12. 2013). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 39 Abs 2 (Auszug): „Sie/Er ist von der Landesregierung für die Dauer von fünf Jahren nach öffentlicher Ausschreibung zu
bestellen“. „Die Kinder- und Jugendanwältin/Der Kinder- und Jugendanwalt hat auch nach Ablauf ihrer/seiner Amtsdauer die
Geschäfte bis zur Neubestellung einer Kinder- und Jugendanwältin/eines Kinder- und Jugendanwaltes weiterzuführen.“

§ 39 Abs 3: „Das Amt der Kinder- und Jugendanwältin/des Kinder- und Jugendanwaltes endet durch Verzicht, Tod oder Abberufung
durch die Landesregierung. Die Landesregierung hat das Recht, sie/ihn aus wichtigem Grund mit Bescheid abzuberufen. Ein
wichtiger Grund liegt vor, wenn“ (Z 1) „sie/er gröblich oder wiederholt gegen ihre/seine Pflichten verstößt oder ein mit
ihrer/seiner Stellung unvereinbares Verhalten gezeigt hat oder“ (Z 2) „sie/er ihre/seine Funktion aus gesundheitlichen Gründen
nicht mehr ausüben kann oder“ (Z 3) „gegen sie/ihn rechtskräftig eine Disziplinarstrafe oder eine in die Zuständigkeit der
ordentlichen Gerichte fallende Strafe verhängt wurde.“

§ 39 Abs 7 Satz 1: „Die Kinder- und Jugendanwaltschaft kann vertraulich, anonym und kostenlos in Anspruch genommen werden.“

§ 40 Abs 3: „Die Kinder- und Jugendanwaltschaft hat in Erfüllung der in Abs. 2 umschriebenen Aufgaben das Recht auf
Akteneinsicht (§ 17 AVG).“ Abs 4: „Die Kinder- und Jugendanwaltschaft hat dem Landtag mindestens jedes zweite Jahr einen
Tätigkeitsbericht zu erstatten.“

## Rechtsprechung

* Suchen (28. 12. 2026) nach der Norm `StKJHG` (Vwgh, Lvwg, Justiz) und den Wörtern ‚Kinder- und Jugendhilfegesetz
  Steiermark‘: keine Entscheidung zu §§ 39 oder 40 unter den angezeigten Treffern.
* Auch die Suche nach der Norm `KJHG Stmk 2013` (Vwgh, Lvwg) zeigt keinen Rechtssatz zu §§ 39 oder 40.

## Lesarten

* **Wichtige Gründe.** Die drei Fälle begründen die Abberufung; ob sie abschließend sind, sagt „liegt vor, wenn“ nicht. Liegt
  keiner vor, ist die Antwort deshalb `offen`, nicht `nein`.
* **Bericht alle zwei Jahre.** Bis zum zweiten Jahrestag des letzten Berichts ist die Pflicht eingehalten; sind zwei ganze
  Kalenderjahre ohne Bericht verstrichen, nicht; dazwischen `offen` (wie bei der Überprüfung nach § 26 Abs 2).

* **Vor 2014 Bestellte.** `fuehrtGeschaefte` wendet § 39 Abs 2 am geprüften Tag auch auf Personen an, die vor dem
  31. 12. 2013 bestellt wurden; eine Übergangsregel dafür ist nicht gelesen.

## Geltungsbeginn

§§ 39 und 40 seit 31. 12. 2013. Die frühere Fassung des § 39 (`LST40014825`, bis 30. 12. 2014) wurde gelesen: Fünfjahresdauer und
Weiterführung der Geschäfte standen schon darin; neu ist nur, dass bei Wiederbestellung von der Ausschreibung abgesehen werden kann.

## Nicht modelliert

* § 39 Abs 1, 4 bis 6 (Einrichtung, Weisungsfreiheit, Aufsicht, externe Fachkräfte, Unterstützungspflicht) und § 40 Abs 1 und 2
  (Aufgabenkataloge).
-/

-- Modultabelle: §§ 39, 40 StKJHG | `stkjhg_ohne_neubestellung_weiter`

namespace AustrianLawLean.StKJHG.Anwaltschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 39 Abs 2 und 3: Führt die Person am `stichtag` die Geschäfte? Verzicht, Tod oder Abberufung (`amtBeendet`, bis zum
Stichtag eingetreten) beenden das Amt. Sonst ist sie ab der Bestellung für fünf Jahre bestellt und führt die Geschäfte danach
bis zur Neubestellung weiter. `none`, wenn der Stichtag vor der Stammfassung (31. 12. 2013) liegt. -/
def fuehrtGeschaefte (bestellt stichtag : Datum) (neubestellt amtBeendet : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none
  else some (!amtBeendet && Datum.le bestellt stichtag && (Datum.le stichtag (Datum.plusJahre bestellt 5) || !neubestellt))

/-- Gründe der Abberufung (§ 39 Abs 3 Z 1 bis 3). -/
structure Gruende where
  /-- Z 1: gröbliche oder wiederholte Pflichtverletzung oder unvereinbares Verhalten. -/
  pflichtverletzung : Wertung
  /-- Z 2: aus gesundheitlichen Gründen nicht mehr ausübbar. -/
  gesundheit : Wertung
  /-- Z 3: rechtskräftige Disziplinarstrafe oder gerichtliche Strafe. -/
  rechtskraeftigBestraft : Bool

/-- § 39 Abs 3: Liegt ein wichtiger Grund vor? Ein Fall genügt; liegt keiner vor, ist offen, ob ein anderer genügt. -/
def wichtigerGrund (g : Gruende) : Wertung :=
  Wertung.oder (Wertung.oder g.pflichtverletzung g.gesundheit) (if g.rechtskraeftigBestraft then .ja else .offen)

/-- § 39 Abs 7 Satz 1: Die Inanspruchnahme kostet nichts. -/
def entgeltZulaessig (entgeltCent : Nat) : Bool := entgeltCent == 0

/-- Aufgaben, für die § 40 Abs 3 die Akteneinsicht gewährt. -/
inductive Aufgabe where
  /-- § 40 Abs 1: allgemeine Aufgaben. -/
  | allgemein
  /-- § 40 Abs 2: besondere Aufgaben zur Wahrung des Kindeswohls. -/
  | besonders
  deriving DecidableEq, Repr

/-- § 40 Abs 3: Recht auf Akteneinsicht. Für die allgemeinen Aufgaben nennt Abs 3 keines (`none`). -/
def akteneinsicht (stichtag : Datum) (a : Aufgabe) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none
  else match a with
    | .besonders => some true
    | .allgemein => none

/-- § 40 Abs 4: Ist die Berichtspflicht am Tag `heute` eingehalten? `letzter`: Tag des letzten Berichts. Liegt `heute`
davor, `offen` (unmögliche Angabe). -/
def berichtspflichtEingehalten (letzter heute : Datum) : Wertung :=
  if Datum.lt letzter ⟨2013, 12, 31⟩ || Datum.lt heute letzter then .offen
  else if Datum.le heute (Datum.plusJahre letzter 2) then .ja
  else if letzter.jahr + 2 < heute.jahr then .nein
  else .offen

/-! ## Sätze und Beispiele -/

/-- Ohne Neubestellung und ohne Amtsende nach Abs 3 endet die Geschäftsführung nicht mit den fünf Jahren. -/
theorem stkjhg_ohne_neubestellung_weiter (bestellt tag : Datum) (h : Datum.lt tag ⟨2013, 12, 31⟩ = false)
    (v : Datum.le bestellt tag = true) : fuehrtGeschaefte bestellt tag false false = some true := by
  simp [fuehrtGeschaefte, h, v]

/-- Nach Verzicht, Tod oder Abberufung führt die Person die Geschäfte nicht mehr. -/
theorem stkjhg_amtsende_beendet (bestellt tag : Datum) (h : Datum.lt tag ⟨2013, 12, 31⟩ = false) (neubestellt : Bool) :
    fuehrtGeschaefte bestellt tag neubestellt true = some false := by
  simp [fuehrtGeschaefte, h]

example : fuehrtGeschaefte ⟨2020, 3, 1⟩ ⟨2027, 1, 1⟩ false false = some true :=
  stkjhg_ohne_neubestellung_weiter _ _ (by decide) (by decide)
example : fuehrtGeschaefte ⟨2020, 3, 1⟩ ⟨2022, 1, 1⟩ false true = some false :=
  stkjhg_amtsende_beendet _ _ (by decide) _
example : fuehrtGeschaefte ⟨2020, 3, 1⟩ ⟨2025, 3, 1⟩ true false = some true := by decide +kernel
example : fuehrtGeschaefte ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ true false = some false := by decide +kernel
example : fuehrtGeschaefte ⟨2020, 3, 1⟩ ⟨2020, 2, 29⟩ false false = some false := by decide
example : fuehrtGeschaefte ⟨2012, 1, 1⟩ ⟨2013, 12, 30⟩ false false = none := by decide
example : fuehrtGeschaefte ⟨2016, 1, 1⟩ ⟨2022, 1, 1⟩ false false = some true := by decide +kernel
example : wichtigerGrund ⟨.nein, .nein, true⟩ = .ja := by decide
example : wichtigerGrund ⟨.ja, .nein, false⟩ = .ja := by decide
example : wichtigerGrund ⟨.nein, .ja, false⟩ = .ja := by decide
example : wichtigerGrund ⟨.nein, .nein, false⟩ = .offen := by decide
example : entgeltZulaessig 0 = true := by decide
example : entgeltZulaessig 500 = false := by decide
example : akteneinsicht ⟨2026, 1, 1⟩ .besonders = some true := by decide
example : akteneinsicht ⟨2026, 1, 1⟩ .allgemein = none := by decide
example : berichtspflichtEingehalten ⟨2024, 6, 1⟩ ⟨2024, 5, 31⟩ = .offen := by decide +kernel
example : berichtspflichtEingehalten ⟨2024, 6, 1⟩ ⟨2026, 6, 1⟩ = .ja := by decide +kernel
example : berichtspflichtEingehalten ⟨2024, 6, 1⟩ ⟨2026, 6, 2⟩ = .offen := by decide +kernel
example : berichtspflichtEingehalten ⟨2024, 6, 1⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
example : berichtspflichtEingehalten ⟨2013, 12, 31⟩ ⟨2013, 12, 31⟩ = .ja := by decide +kernel
example : berichtspflichtEingehalten ⟨2013, 12, 30⟩ ⟨2014, 1, 15⟩ = .offen := by decide +kernel

end AustrianLawLean.StKJHG.Anwaltschaft
