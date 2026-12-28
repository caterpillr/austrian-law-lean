import AustrianLawLean.SbgSSchG.Strafen
import AustrianLawLean.SbgSSchG.Betrieb

/-!
# Salzburger Schischulgesetz: Befugnisse der Kontrollorgane (§ 32 Abs 4 Z 3 bis 5)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10001085, § 32 `LSB40017787` (in Kraft seit 19. 11. 2015).

* **§ 32 Abs 4 Z 3 SSchG:** Kontrollorgane dürfen „gegenüber Personen, die auf frischer Tat bei der Begehung einer Verwaltungsübertretung
  nach diesem Gesetz betreten werden, im Interesse der Sicherheit und des Schutzes der zu betreuenden Gruppe ohne vorausgehendes Verfahren
  mit sofortiger Wirkung die Einstellung der Tätigkeit“ verfügen.
* **Z 4:** vorläufige Sicherheit bei solchen Personen, wenn „a) der Betretene dem Kontrollorgan unbekannt ist, sich nicht ausweist und seine
  Identität auch sonst nicht sofort feststellbar ist; b) begründeter Verdacht besteht, dass er sich der Strafverfolgung zu entziehen suchen
  werde; c) die Strafverfolgung oder die Strafvollstreckung erheblich erschwert sein könnte; oder d) die Strafverfolgung oder die
  Strafvollstreckung einen Aufwand verursachen könnte, der gemessen an der Bedeutung des strafrechtlich geschützten Rechtsgutes und der
  Intensität seiner Beeinträchtigung durch die Tat unverhältnismäßig wäre.“ Sie „darf das Höchstmaß der angedrohten Geldstrafe nicht
  übersteigen.“ „Leistet der Betretene in den Fällen der lit c oder d die vorläufige Sicherheit nicht“, kann das Organ verwertbare Sachen,
  „die dem Anschein nach dem Betretenen gehören“ und deren Wert das Höchstmaß nicht übersteigt, beschlagnahmen. Die Sicherheit „wird frei,
  wenn das Verfahren eingestellt wird, die gegen den Beschuldigten verhängte Strafe vollzogen ist oder nicht binnen zwölf Monaten der Verfall
  ausgesprochen wird.“
* **Z 5:** Festnahme auf frischer Tat zur Vorführung, „wenn a) die Voraussetzungen nach Z 4 lit a oder b vorliegen und der Betretene keine
  vorläufige Sicherheit erlegt oder b) der Betretene trotz Abmahnung in der Fortsetzung der strafbaren Handlung verharrt oder sie zu
  wiederholen sucht.“

## Geltungsbeginn

§ 32 gilt in der heutigen Fassung seit 19. 11. 2015; davor geben die Funktionen `none`. Die Sätze zum Höchstmaß der vorläufigen Sicherheit
und zum Freiwerden nach zwölf Monaten standen schon in den Fassungen seit 1998.

## Rechtsprechung

Zu § 32 Abs 4 Z 3 bis 5 wurde in den gelesenen Entscheidungen keine Aussage gefunden. Abfragen im RIS am 28. 12. 2026: VwGH, Norm »Slbg SchischulG 1989«, 21 Einträge zu 8 Geschäftszahlen (gelesen: die
Entscheidungen ab 2002). LVwG Salzburg 405-10/134/1/6-2017, Rechtssatz 1, nennt § 32 Abs 4, betrifft aber eine Auskunft über Personen
(Z 2), die hier nicht modelliert ist.

## Befunde

* **Beschlagnahme nur in zwei der vier Fälle** (`beschlagnahme_nur_c_d`): Ist nur die Identität unbekannt oder Fluchtgefahr gegeben, darf
  das Organ keine Sachen beschlagnahmen; festnehmen darf es nach Z 5 auf frischer Tat, solange keine Sicherheit erlegt ist
  (`sbg_festnahme_flucht`, `sbg_schi_festnahme_faelle`).

## Nicht modelliert

* Z 1 und 2 (Anhalten, Auskünfte), die Bescheinigung, der Verfall selbst (wenn feststeht, dass Verfolgung oder Vollstreckung unmöglich ist:
  Tatsache), die sinngemäße Geltung der §§ 17, 36 und 37 Abs 4 VStG.
* Das Geleiten der Gruppe ins Tal (Z 3) wird nicht gerechnet.
* Ob eine Tat im Sinn der Z 3 das Interesse der Sicherheit und den Schutz der Gruppe berührt, ist Eingabe.
* Die zwölf Monate laufen nach dem Modell ab der Einhebung (**Lesart**; der Satz nennt keinen Beginn).

@nicht-modelliert 10001085/p32/abs1: Aufsicht und Überprüfung durch den Verband; Befugnisse und Berichtspflichten.
@nicht-modelliert 10001085/p32/abs2: Bestellung der Kontrollorgane zur Überwachung, Bericht und Anzeige.
@nicht-modelliert 10001085/p32/abs3: Bestellung der Kontrollorgane und sinngemäße Geltung eines anderen Gesetzes.
@nicht-modelliert 10001085/p32/abs4/z1: Anhalten zur Feststellung der Identität.
@nicht-modelliert 10001085/p32/abs4/satz1: Einleitungssatz zu den Befugnissen der Kontrollorgane.
@nicht-modelliert 10001085/p32/abs4/z2: Auskunftsrecht.
@nicht-modelliert 10001085/p32/abs5: Pflicht, den Aufforderungen nachzukommen; Strafe in § 33.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 32 Abs 4 Salzburger Schischulgesetz (Einstellung, vorläufige Sicherheit, Beschlagnahme, Festnahme) | `beschlagnahme_nur_c_d`

namespace AustrianLawLean.SbgSSchG.Kontrolle

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgSSchG.Strafen
open AustrianLawLean.SbgSSchG.Betrieb (bisEndeOffen beruehrtCovid2020)

/-- Inkrafttreten der Fassung des § 32 Abs 4 (die Gesamtfassung nennt für § 32 den 19. 11. 2015). -/
def inkraft2015 : Datum := ⟨2015, 11, 19⟩

/-- Die vier Gründe der vorläufigen Sicherheit (§ 32 Abs 4 Z 4 lit a bis d). -/
structure Gruende where
  /-- lit a: unbekannt, weist sich nicht aus, Identität nicht sofort feststellbar. -/
  unbekannt : Bool
  /-- lit b: begründeter Verdacht, sich der Strafverfolgung zu entziehen. -/
  fluchtverdacht : Wertung
  /-- lit c: Verfolgung oder Vollstreckung könnte erheblich erschwert sein. -/
  erschwert : Wertung
  /-- lit d: unverhältnismäßiger Aufwand. -/
  aufwand : Wertung

/-- § 32 Abs 4 Z 3: Darf das Organ die Einstellung der Tätigkeit sofort verfügen? Auf frischer Tat und im Interesse der Sicherheit und des
    Schutzes der Gruppe. `none` vor dem 19. 11. 2015.

    @key 10001085/p32/abs4/z3 -/
def einstellung (tag : Datum) (frischeTat : Bool) (sicherheitsinteresse : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft2015 then none else some (und (ofBool frischeTat) sicherheitsinteresse)

/-- § 32 Abs 4 Z 4 Satz 1: Darf eine vorläufige Sicherheit eingehoben werden? Auf frischer Tat und ein Grund der lit a bis d.

    @key 10001085/p32/abs4/z4 -/
def sicherheitZulaessig (tag : Datum) (frischeTat : Bool) (g : Gruende) : Option Wertung :=
  if Datum.lt tag inkraft2015 then none
  else some (und (ofBool frischeTat) (oder (ofBool g.unbekannt) (oder g.fluchtverdacht (oder g.erschwert g.aufwand))))

/-- § 32 Abs 4 Z 4: Liegt der Betrag (in Cent) innerhalb des Höchstmaßes der für die Tat angedrohten Geldstrafe? `none`, wenn das Modell
    keinen Strafrahmen kennt (Tat vor dem 19. 11. 2015 oder keine Strafbestimmung). -/
def betragZulaessig (tat : Datum) (t : Tat) (cent : Nat) : Option Bool :=
  (strafrahmen tat t).map fun r => cent ≤ r.geldstrafeBis

/-- § 32 Abs 4 Z 4: Darf das Organ Sachen beschlagnahmen? Nur gegenüber auf frischer Tat Betretenen in den Fällen der lit c oder d, wenn die Sicherheit nicht geleistet wird, die
    Sachen verwertbar sind, dem Anschein nach dem Betretenen gehören und ihr Wert das Höchstmaß nicht übersteigt. `none` wie `betragZulaessig`.

    @key 10001085/p32/abs4/z4 -/
def beschlagnahme (tat : Datum) (t : Tat) (frischeTat : Bool) (g : Gruende) (geleistet gehoert verwertbar : Bool) (wertCent : Nat) :
    Option Wertung :=
  if Datum.lt tat inkraft2015 then none
  else (betragZulaessig tat t wertCent).map fun innerhalb =>
    und (oder g.erschwert g.aufwand) (ofBool (frischeTat && !geleistet && gehoert && verwertbar && innerhalb))

/-- § 32 Abs 4 Z 4: Ist die Sicherheit am `tag` frei geworden? Bei eingestelltem Verfahren oder vollzogener Strafe sofort, sonst wenn nicht
    binnen zwölf Monaten ab der Einhebung `eingehoben` der Verfall ausgesprochen wurde (`verfallAm`). Am freien Tag nach dem Ende `offen`.
    `none` vor dem 19. 11. 2015 und, wenn es auf die zwölf Monate ankommt, wenn diese den Zeitraum vom 22. März bis 30. April 2020
    berühren (COVID-19-Fristenrecht des Bundes, nicht modelliert).

    @key 10001085/p32/abs4/z4 -/
def sicherheitFrei (eingehoben tag : Datum) (eingestellt strafeVollzogen : Bool) (verfallAm : Option Datum) : Option Wertung :=
  if Datum.lt eingehoben inkraft2015 then none
  else if eingestellt || strafeVollzogen then some ja
  else if beruehrtCovid2020 eingehoben (eingehoben.plusMonate 12) then none
  else
    let fristEnde := eingehoben.plusMonate 12
    let ohneVerfall : Wertung := match verfallAm with
      | none => nicht (bisEndeOffen fristEnde tag)
      | some v => und (nicht (bisEndeOffen fristEnde v)) (nicht (bisEndeOffen fristEnde tag))
    some ohneVerfall

/-- § 32 Abs 4 Z 5: Darf das Organ festnehmen? Auf frischer Tat, und (lit a oder b der Z 4 ohne erlegte Sicherheit) oder Verharren trotz
    Abmahnung.

    @key 10001085/p32/abs4/z5 -/
def festnahme (tag : Datum) (frischeTat : Bool) (g : Gruende) (sicherheitErlegt verharrtTrotzAbmahnung : Bool) : Option Wertung :=
  if Datum.lt tag inkraft2015 then none
  else some (und (ofBool frischeTat)
    (oder (und (oder (ofBool g.unbekannt) g.fluchtverdacht) (ofBool (!sicherheitErlegt))) (ofBool verharrtTrotzAbmahnung)))

/-! ## Sätze und Beispiele -/

/-- Gründe nur wegen unbekannter Identität. -/
def beispielUnbekannt : Gruende := { unbekannt := true, fluchtverdacht := nein, erschwert := nein, aufwand := nein }

/-- Ohne lit c und d gibt es keine Beschlagnahme, auch wenn die Sicherheit nicht geleistet wird. -/
theorem beschlagnahme_nur_c_d (tat : Datum) (t : Tat) (f : Bool) (g : Gruende) (geleistet gehoert v : Bool) (wert : Nat) (w : Wertung)
    (hc : g.erschwert = nein) (hd : g.aufwand = nein) (h : beschlagnahme tat t f g geleistet gehoert v wert = some w) : w = nein := by
  unfold beschlagnahme at h
  split at h
  · exact absurd h (by simp)
  · rw [hc, hd] at h
    cases hb : betragZulaessig tat t wert with
    | none => rw [hb] at h; exact absurd h (by simp)
    | some b =>
      rw [hb] at h
      rw [← Option.some.inj h]
      cases (f && !geleistet && gehoert && v && b) <;> rfl

example : beschlagnahme ⟨2026, 1, 1⟩ .ohneBewilligung true beispielUnbekannt false true true 50000 = some nein := by decide

/-- Ausgewiesen (folgt aus der Definition): Eine Sicherheit, die nach dem Modell zulässig hoch ist, übersteigt die angedrohte Höchststrafe
    nicht. -/
theorem sicherheit_nie_ueber_hoechststrafe (tat : Datum) (t : Tat) (cent : Nat) (r : Rahmen) (hr : strafrahmen tat t = some r) :
    betragZulaessig tat t cent = some true ↔ cent ≤ r.geldstrafeBis := by
  simp [betragZulaessig, hr]

example : betragZulaessig ⟨2026, 1, 1⟩ .ohneBewilligung 1000000 = some true :=
  (sicherheit_nie_ueber_hoechststrafe _ _ _ ⟨1000000, 7⟩ (by decide)).2 (by decide)

theorem sicherheit_grenzen :
    betragZulaessig ⟨2026, 1, 1⟩ .ohneBewilligung 1000001 = some false ∧
    betragZulaessig ⟨2026, 1, 1⟩ .ohneAnzeigeOderQualifikation 500000 = some true ∧
    betragZulaessig ⟨2026, 1, 1⟩ .ohneAnzeigeOderQualifikation 500001 = some false ∧
    sicherheitZulaessig ⟨2026, 1, 1⟩ true beispielUnbekannt = some ja ∧
    sicherheitZulaessig ⟨2026, 1, 1⟩ false beispielUnbekannt = some nein ∧
    sicherheitZulaessig ⟨2026, 1, 1⟩ true { beispielUnbekannt with unbekannt := false } = some nein ∧
    sicherheitZulaessig ⟨2026, 1, 1⟩ true { beispielUnbekannt with unbekannt := false, aufwand := offen } = some offen ∧
    sicherheitZulaessig ⟨2015, 11, 18⟩ true beispielUnbekannt = none := by
  decide

theorem beschlagnahme_grenzen :
    beschlagnahme ⟨2026, 1, 1⟩ .ohneBewilligung true { beispielUnbekannt with erschwert := ja } false true true 1000000 = some ja ∧
    beschlagnahme ⟨2026, 1, 1⟩ .ohneBewilligung true { beispielUnbekannt with erschwert := ja } false true true 1000001 = some nein ∧
    beschlagnahme ⟨2026, 1, 1⟩ .ohneBewilligung true { beispielUnbekannt with aufwand := ja } true true true 100 = some nein ∧
    beschlagnahme ⟨2026, 1, 1⟩ .ohneBewilligung true { beispielUnbekannt with aufwand := ja } false false true 100 = some nein ∧
    beschlagnahme ⟨2015, 11, 18⟩ .ohneBewilligung true { beispielUnbekannt with aufwand := ja } false true true 100 = none := by
  decide

/-- Zwölf Monate ab dem 3. März 2026: am 3. März 2027 noch nicht frei, am Tag danach schon; ein rechtzeitiger Verfall hält die
    Sicherheit fest. -/
theorem freiwerden_grenze :
    sicherheitFrei ⟨2026, 3, 3⟩ ⟨2027, 3, 3⟩ false false none = some nein ∧
    sicherheitFrei ⟨2026, 3, 3⟩ ⟨2027, 3, 4⟩ false false none = some ja ∧
    sicherheitFrei ⟨2026, 3, 3⟩ ⟨2027, 3, 4⟩ false false (some ⟨2027, 3, 3⟩) = some nein ∧
    sicherheitFrei ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ true false none = some ja ∧
    sicherheitFrei ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ false true none = some ja ∧
    sicherheitFrei ⟨2015, 3, 3⟩ ⟨2026, 4, 1⟩ false false none = none ∧
    sicherheitFrei ⟨2019, 6, 1⟩ ⟨2021, 1, 1⟩ false false none = none ∧ sicherheitFrei ⟨2019, 6, 1⟩ ⟨2021, 1, 1⟩ true false none = some ja := by
  decide

theorem sbg_schi_festnahme_faelle :
    festnahme ⟨2026, 1, 1⟩ true beispielUnbekannt false false = some ja ∧
    festnahme ⟨2026, 1, 1⟩ true beispielUnbekannt true false = some nein ∧
    festnahme ⟨2026, 1, 1⟩ true beispielUnbekannt true true = some ja ∧
    festnahme ⟨2026, 1, 1⟩ false beispielUnbekannt false true = some nein ∧
    festnahme ⟨2026, 1, 1⟩ true { beispielUnbekannt with unbekannt := false, erschwert := ja } false false = some nein ∧
    einstellung ⟨2026, 1, 1⟩ true ja = some ja ∧ einstellung ⟨2026, 1, 1⟩ false ja = some nein ∧
    einstellung ⟨2026, 1, 1⟩ true offen = some offen ∧ einstellung ⟨2015, 11, 18⟩ true ja = none := by
  decide

/-- Bei feststehender Fluchtgefahr darf auf frischer Tat ohne erlegte Sicherheit festgenommen werden. -/
theorem sbg_festnahme_flucht (g : Gruende) (h : g.fluchtverdacht = ja) :
    festnahme ⟨2026, 1, 1⟩ true g false false = some ja := by
  cases hu : g.unbekannt <;> simp [festnahme, hu, h] <;> decide

end AustrianLawLean.SbgSSchG.Kontrolle
