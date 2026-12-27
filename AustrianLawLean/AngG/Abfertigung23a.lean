import AustrianLawLean.AngG.AbfertigungAlt
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Abfertigung alt: Selbstkündigung, Eltern, Raten und Anrechnungen (§§ 23, 23a AngG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AngG (Gesetzesnummer `10008069`): Art. 1 § 23 (`NOR40052739`), Art. 1 § 23a (`NOR40210630`). Ergänzt `AngG.AbfertigungAlt` (Dienstverhältnisse mit vereinbartem Beginn vor dem 1. Jänner 2003).

Zitate:
* **§ 23 Abs 3 AngG:** „obwohl ihm der Erwerber die Fortsetzung des Dienstverhältnisses unter den bisherigen Bedingungen angeboten“
* **§ 23 Abs 5 AngG:** „dürfen in die Abfertigung nur insoweit eingerechnet werden, als sie die gesetzlichen Mindestleistungen übersteigen.“
* **§ 23a Abs 1 AngG:** „durch Kündigung seitens des Dienstnehmers endet.“
* **§ 23a Abs 2 AngG:** „Eine Rate darf die Hälfte des der Bemessung der Abfertigung zugrundeliegenden Monatsentgeltes nicht unterschreiten.“
* **§ 23a Abs 5 AngG:** „nachdem der gemeinsame Haushalt mit dem Kind aufgehoben oder die überwiegende Betreuung des Kindes beendet wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zur Zählung ‚drei Monate vor Ende der Karenz‘ wurde am 27. Dezember 2026 keine Entscheidung gefunden (Rechtssätze zu
§ 23a AngG). RS0028145 und RS0028133 (ECLI:AT:OGH0002:1975:RS0028145, ECLI:AT:OGH0002:1975:RS0028133) behandeln nur das
Zählen von Kündigungsfristen des AngG nach § 902 ABGB. Zu den übrigen hier gerechneten Stellen wurde nichts abgefragt.

## Befunde

* **Befund:** Die zehn Jahre verlangt § 23a Abs 1 nur für Alter und Alterspension. Wer wegen geminderter Arbeitsfähigkeit kündigt, braucht trotzdem drei Jahre: Nach § 23a Abs 7 gilt § 23 sinngemäß, und dort beginnt die Abfertigung erst mit drei Jahren (`angg_selbstkuendigung`).

**Annahmen:** Monate werden mit Kalendermonaten gerechnet; bei Monatsenden wird auf den letzten Tag gekürzt. Die Mindestdauer des § 23 Abs 1 (drei Jahre) wird über § 23a Abs 7 auch für § 23a Abs 1 Z 2 bis 4 verlangt. Beim Entgelt nach § 23a Abs 4a werden die letzten sechzig Monate genommen und die Karenzmonate darin ausgelassen.
‚Drei Monate vor Ende der Karenz‘ kann vom letzten Tag oder vom Tag danach zurück gezählt werden; dazwischen bleibt es
offen (`MSchG.Mutterschutz.vorEndeRechtzeitig`, wie beim Austritt nach § 15r MSchG).

## Nicht modelliert

* @nicht-modelliert 10008069/art1p23/abs2: Wegfall bei Auflösung des Unternehmens nach Zumutbarkeit: Billigkeitsurteil auch über die Höhe.
* @nicht-modelliert 10008069/art1p23a/abs6: Anrechnungsvereinbarungen über Versorgungsleistungen gelten auch für diese Ansprüche (Verweis auf § 23).
* @nicht-modelliert 10008069/art1p23a/abs7: Im Übrigen gilt § 23 sinngemäß.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 23a AngG: Abfertigung bei Selbstkündigung, Elternaustritt, Raten | `angg_selbstkuendigung`, `angg_eltern`, `angg_raten`

namespace AustrianLawLean.AngG.Abfertigung23a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion)

/-! ## Ergänzungen zu § 23 -/

/-- § 23 Abs 1a: geringfügige Beschäftigung nach VKG, MSchG oder gleichartigen Vorschriften zählt bei den Dienstjahren nicht.
    @key art1p23/abs1a -/
def dienstjahreOhneGeringfuegige (jahre geringfuegigInKarenz : Nat) : Nat := jahre - geringfuegigInKarenz

/-- § 23 Abs 3: Bei Unternehmensübergang kein Anspruch, wenn der Angestellte die angebotene Fortsetzung unter den bisherigen Bedingungen mit
    Anrechnung der Dienstzeit ablehnt. `none`: § 23 Abs 3 nimmt den Anspruch nicht weg.
    @key art1p23/abs3 -/
def ausschluss23Abs3 (angeboten alteBedingungen dienstzeitAngerechnet abgelehnt : Bool) : Option Bool :=
  if angeboten && alteBedingungen && dienstzeitAngerechnet && abgelehnt then some true else none

/-- § 23 Abs 5: Aus öffentlich-rechtlicher Versicherung darf nur der Teil über der gesetzlichen Mindestleistung eingerechnet werden (Cent).
    @key art1p23/abs5 -/
def abzugAbs5 (bezugCent mindestleistungCent : Nat) : Nat := bezugCent - mindestleistungCent

/-- § 23 Abs 8: Bei Ende während einer Teilzeit (Kündigung durch den Dienstgeber, unverschuldete Entlassung, begründeter Austritt, Einvernehmen)
    gilt das Entgelt der früheren Normalarbeitszeit.
    @key art1p23/abs8 -/
def entgeltAbs8 (dienstgeberseitigOderEinvernehmlich : Bool) (normalCent teilzeitCent : Nat) : Nat :=
  if dienstgeberseitigOderEinvernehmlich then normalCent else teilzeitCent

theorem angg_abfertigung_ergaenzungen :
    dienstjahreOhneGeringfuegige 7 2 = 5 ∧ ausschluss23Abs3 true true true true = some true ∧ ausschluss23Abs3 true true false true = none ∧
    ausschluss23Abs3 false true true true = none ∧ abzugAbs5 100000 80000 = 20000 ∧ abzugAbs5 70000 80000 = 0 ∧
    entgeltAbs8 true 300000 150000 = 300000 ∧ entgeltAbs8 false 300000 150000 = 150000 := by decide

/-! ## Selbstkündigung (§ 23a Abs 1) -/

/-- Der Grund, aus dem die angestellte Person kündigt. -/
inductive Grund where
  /-- Z 1 lit a: Altersgrenze (Männer 65, Frauen 60). -/
  | alter (alter : Nat) (frau : Bool)
  /-- Z 1 lit b: vorzeitige Alterspension bei langer Versicherungsdauer. -/
  | vorzeitigeAlterspension
  /-- Z 1 lit c und d: Alterspension nach § 4 Abs 2 oder Abs 3 APG. -/
  | alterspensionApg
  /-- Z 2: Pension aus geminderter Arbeitsfähigkeit. -/
  | invaliditaetspension
  /-- Z 3: festgestellte Berufsunfähigkeit oder Invalidität von mindestens sechs Monaten. -/
  | festgestellteUnfaehigkeit
  /-- Z 4: nach Ende von Entgeltfortzahlung und Krankengeld während eines Leistungsstreitverfahrens. -/
  | verfahrenNachKrankengeld
  deriving DecidableEq, Repr

/-- § 23a Abs 1: besteht trotz Kündigung durch die angestellte Person der Anspruch? Die Höhe richtet sich nach § 23.
    @key art1p23a/abs1 -/
def anspruch23a (kuendigtSelbst : Bool) (dienstjahre : Nat) (g : Grund) : Bool :=
  kuendigtSelbst && match g with
    | .alter a f => AbfertigungAlt.selbstkuendigungMitAnspruch dienstjahre a f
    | .vorzeitigeAlterspension | .alterspensionApg => decide (10 ≤ dienstjahre)
    | .invaliditaetspension | .festgestellteUnfaehigkeit | .verfahrenNachKrankengeld => decide (3 ≤ dienstjahre)

theorem angg_selbstkuendigung :
    anspruch23a true 10 (.alter 65 false) = true ∧ anspruch23a true 10 (.alter 64 false) = false ∧ anspruch23a true 10 (.alter 60 true) = true ∧
    anspruch23a true 9 .vorzeitigeAlterspension = false ∧ anspruch23a true 10 .alterspensionApg = true ∧
    anspruch23a true 3 .invaliditaetspension = true ∧ anspruch23a true 3 .festgestellteUnfaehigkeit = true ∧
    anspruch23a true 3 .verfahrenNachKrankengeld = true ∧ anspruch23a true 2 .invaliditaetspension = false ∧
    anspruch23a true 2 .festgestellteUnfaehigkeit = false ∧ anspruch23a true 2 .verfahrenNachKrankengeld = false ∧
    anspruch23a false 30 .invaliditaetspension = false := by decide

/-! ## Raten (§ 23a Abs 2) -/

/-- § 23a Abs 2 Satz 3: Höchste Zahl gleicher Raten, sodass keine unter dem halben Monatsentgelt liegt (mindestens eine).
    @key art1p23a/abs2/satz1, art1p23a/abs2/satz3 -/
def hoechstRaten (gesamtCent monatsentgeltCent : Nat) : Nat := max 1 (gesamtCent / ((monatsentgeltCent + 1) / 2))

/-- § 23a Abs 2 Satz 2: Die Zahlung beginnt am Ersten des Monats nach dem Ende des Dienstverhältnisses.
    @key art1p23a/abs2/satz2 -/
def ratenBeginn (ende : Datum) : Datum :=
  let n := ende.plusMonate 1
  ⟨n.jahr, n.monat, 1⟩

theorem angg_raten :
    hoechstRaten 900000 300000 = 6 ∧ hoechstRaten 100000 300000 = 1 ∧ hoechstRaten 150000 300000 = 1 ∧ hoechstRaten 300000 300000 = 2 ∧
    hoechstRaten 450002 300001 = 2 ∧ hoechstRaten 450003 300001 = 3 := by decide

theorem angg_ratenbeginn : ratenBeginn ⟨2027, 1, 31⟩ = ⟨2027, 2, 1⟩ ∧ ratenBeginn ⟨2027, 12, 15⟩ = ⟨2028, 1, 1⟩ := by decide +kernel

/-! ## Austritt nach Geburt oder Annahme eines Kindes (§ 23a Abs 3 bis 5) -/

/-- § 23a Abs 3 Z 2: Austritt innerhalb von acht Wochen nach Annahme oder Übernahme. Fällt das Ende auf einen freien Tag, gilt der nächste Werktag
    (`Grundlagen.MaterielleFrist.inFrist`), für den Karfreitag bleibt das offen.
    @key art1p23a/abs3/z2 -/
def fristAnnahme (annahme erklaerung : Datum) : Wertung :=
  if !Datum.le annahme erklaerung then .nein
  else Grundlagen.MaterielleFrist.inFrist (argKalender .offen) (annahme.plusTage 56) erklaerung

/-- Der Anlass des Austritts nach § 23a Abs 3 ohne Karenz. -/
inductive Anlass where
  /-- Z 1: nach der Geburt eines Kindes, innerhalb der Schutzfrist (§ 5 Abs 1 MSchG, `MSchG.Schutzfristen`). -/
  | geburt (lebendGeboren : Bool) (inSchutzfrist : Wertung)
  /-- Z 2: nach Annahme oder Pflegeübernahme eines Kindes unter zwei Jahren. -/
  | annahme (unterZweiJahren : Bool) (annahmeTag erklaerung : Datum)

/-- § 23a Abs 3 Z 1 und 2: Ist der Anlass gegeben und rechtzeitig erklärt?
    @key art1p23a/abs3/z1 -/
def anlassRechtzeitig : Anlass → Wertung
  | .geburt lebend frist => if lebend then frist else .nein
  | .annahme unterZwei a e => if unterZwei then fristAnnahme a e else .nein

/-- § 23a Abs 3 und 4: Bei Karenz spätestens drei Monate vor deren Ende erklären, bei Karenz unter drei Monaten zwei Monate vor Ende. Zurückgerechnet:
    Ob vom letzten Tag oder vom Tag danach zurück gezählt wird, ist offen; an einem Sonn- oder Feiertag auch, ob der Werktag davor
    gilt. `offen` auch für Daten vor 2000.
    @key art1p23a/abs3/s1/satz2, art1p23a/abs4/satz1, art1p23a/abs4/satz2 -/
def fristKarenz (karenzBeginn karenzEnde erklaerung : Datum) : Wertung :=
  let kurz := Datum.lt karenzEnde (Datum.vortag (karenzBeginn.plusMonate 3))
  let monate := if kurz then 2 else 3
  if (Grundlagen.DatumZurueck.monateZurueck karenzEnde monate).jahr < 2000 then .offen
  else MSchG.Mutterschutz.vorEndeRechtzeitig monate karenzEnde erklaerung

/-- Wer austritt. -/
inductive Elternteil where
  | frau
  | mann
  deriving DecidableEq, Repr

/-- § 23a Abs 3 bis 5: Ob der Austritt Abfertigung gibt: fünf Jahre, rechtzeitig erklärt (`anlassRechtzeitig`, bei Karenz `fristKarenz`), beim Mann eine Karenz
    und kein vorher aufgehobener Haushalt oder beendete überwiegende Betreuung.
    @key art1p23a/abs3/satz1, art1p23a/abs3/s1/satz1, art1p23a/abs5 -/
def elternaustritt (e : Elternteil) (dienstjahre : Nat) (rechtzeitig : Wertung) (karenz haushaltOderBetreuungBeendet : Bool) : Wertung :=
  if decide (5 ≤ dienstjahre) && (e == .frau || (karenz && !haushaltOderBetreuungBeendet)) then rechtzeitig else .nein

/-- § 23a Abs 3 Satz 3 (geringfügige Zeiten) zählt nicht.
    @key art1p23a/abs3/s1/satz3 -/
def dienstjahreOhneGeringfuegige23a (jahre geringfuegig : Nat) : Nat := jahre - geringfuegig

/-- § 23a Abs 4a Satz 1: Abfertigung nach Abs 3 und 4 auch bei Kündigung durch die angestellte Person während einer Elternteilzeit; Satz 2:
    Monatsentgelt nach dem Durchschnitt der Arbeitszeit der letzten fünf Jahre ohne Karenzzeiten, mal dem Stundensatz. `minutenJeMonat` beginnt mit dem
    jüngsten Monat, `none` ist ein Karenzmonat. `none` als Ergebnis: nicht dieser Fall oder keine gezählten Monate.
    @key art1p23a/abs4a/satz1, art1p23a/abs4a/satz2 -/
def entgeltAbs4a (kuendigtInTeilzeit : Bool) (minutenJeMonat : List (Option Nat)) (centJeStunde : Nat) : Option Nat :=
  let gezaehlt := (minutenJeMonat.take 60).filterMap id
  if kuendigtInTeilzeit && !gezaehlt.isEmpty then some (gezaehlt.sum * centJeStunde / (60 * gezaehlt.length)) else none

theorem angg_eltern :
    elternaustritt .frau 5 .ja false false = .ja ∧ elternaustritt .frau 4 .ja false false = .nein ∧
    elternaustritt .frau 5 .offen false false = .offen ∧ elternaustritt .mann 5 .ja true false = .ja ∧
    elternaustritt .mann 5 .ja false false = .nein ∧ elternaustritt .mann 5 .ja true true = .nein ∧
    anlassRechtzeitig (.geburt true .ja) = .ja ∧ anlassRechtzeitig (.geburt false .ja) = .nein ∧
    anlassRechtzeitig (.geburt true .offen) = .offen ∧
    dienstjahreOhneGeringfuegige23a 6 1 = 5 := by decide

/-- 30 Monate voll (173 Stunden) und 30 in Teilzeit (87 Stunden) zu 20 € die Stunde geben 2 600 € im Monat. -/
theorem angg_eltern_entgelt :
    entgeltAbs4a true (List.replicate 30 (some 5220) ++ List.replicate 30 (some 10380)) 2000 = some 260000 ∧
    entgeltAbs4a true (List.replicate 12 none ++ List.replicate 60 (some 6000)) 2000 = some 200000 ∧
    entgeltAbs4a true [some 6000, none, some 3000] 2000 = some 150000 ∧
    entgeltAbs4a true (List.replicate 60 (some 6000) ++ [some 60000]) 2000 = some 200000 ∧
    entgeltAbs4a false [some 6000] 2000 = none ∧ entgeltAbs4a true [none] 2000 = none ∧ entgeltAbs4a true [] 2000 = none := by decide

theorem angg_eltern_fristen :
    fristAnnahme ⟨2027, 1, 1⟩ ⟨2027, 2, 26⟩ = .ja ∧ fristAnnahme ⟨2027, 1, 1⟩ ⟨2027, 2, 27⟩ = .nein ∧
    fristAnnahme ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ = .ja ∧ fristAnnahme ⟨2027, 1, 2⟩ ⟨2027, 3, 2⟩ = .nein ∧ fristAnnahme ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    fristAnnahme ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = .nein ∧ fristAnnahme ⟨2027, 1, 29⟩ ⟨2027, 3, 29⟩ = .offen ∧
    anlassRechtzeitig (.annahme true ⟨2027, 1, 1⟩ ⟨2027, 2, 26⟩) = .ja ∧ anlassRechtzeitig (.annahme false ⟨2027, 1, 1⟩ ⟨2027, 2, 26⟩) = .nein ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 9, 30⟩ = .ja ∧ fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 10, 1⟩ = .offen ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 10, 2⟩ = .nein ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ ⟨2026, 12, 28⟩ = .ja ∧ fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ ⟨2026, 12, 29⟩ = .offen ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 1, 2⟩ = .nein ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 1, 1⟩ = .offen ∧ fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 3, 30⟩ ⟨2027, 1, 29⟩ = .ja ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 3, 30⟩ ⟨2027, 1, 30⟩ = .ja ∧ fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 3, 30⟩ ⟨2027, 1, 31⟩ = .offen ∧ fristKarenz ⟨2027, 1, 1⟩ ⟨2027, 3, 30⟩ ⟨2027, 2, 1⟩ = .nein ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2028, 1, 31⟩ ⟨2027, 10, 29⟩ = .ja ∧ fristKarenz ⟨2027, 1, 1⟩ ⟨2028, 1, 31⟩ ⟨2027, 10, 31⟩ = .offen ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2028, 1, 31⟩ ⟨2027, 11, 2⟩ = .nein ∧
    fristKarenz ⟨2027, 1, 1⟩ ⟨2028, 3, 30⟩ ⟨2027, 12, 30⟩ = .ja ∧ fristKarenz ⟨1998, 1, 1⟩ ⟨1998, 12, 31⟩ ⟨1998, 9, 30⟩ = .offen ∧
    fristKarenz ⟨1999, 1, 1⟩ ⟨2000, 3, 31⟩ ⟨1999, 12, 30⟩ = .offen ∧
    fristKarenz ⟨2000, 1, 1⟩ ⟨2000, 12, 31⟩ ⟨2000, 9, 29⟩ = .ja := by
  decide +kernel

end AustrianLawLean.AngG.Abfertigung23a
