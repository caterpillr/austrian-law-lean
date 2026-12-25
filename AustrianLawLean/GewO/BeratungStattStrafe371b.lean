import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Strafen366
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Beraten statt strafen (§§ 371b und 371c GewO 1994)

Übersteigt jemand mit freien Gewerben den Umfang seiner Gewerbelizenz, fordert die Behörde schriftlich auf, die Anzeige binnen drei Wochen nachzuholen. Bei Verstößen rund um
Betriebsanlagen, die wenig wiegen und wenig Verschulden tragen, muss sie zuerst beraten und eine Frist zur Behebung setzen. Wer die Frist einhält, wird wegen der behobenen Taten nicht mehr verfolgt.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 371b (`NOR40194341`), seit 1. Mai 2018; § 371c (`NOR40194342`), seit
18. Juli 2017. Vor diesen Tagen gibt das Modul keine Antwort.

**Verhältnis zu § 33a VStG (`NOR40205663`, Gesetzesnummer `10005770`):** Gleicher Aufbau. § 33a gilt, ‚soweit die Verwaltungsvorschriften nicht anderes bestimmen‘; er verlangt ‚geringes‘ Verschulden
(§ 371c: ‚leicht‘), und seine Ausschlüsse sind zum Teil anders gefasst. Ein eigenes Modul für § 33a VStG gibt es nicht; `UWG.KennzeichnungUndZoll` rechnet Geoblocking mit § 33d UWG, der auf § 371c
verweist, und lässt Fälle der Ausnahmen dort offen.

Zitate:
* **§ 371b GewO 1994:**
  * § 371b Satz 1: „Stellt die Behörde fest, dass die Tätigkeiten im Bereich freier Gewerbe das von der Gewerbelizenz umfasste Ausmaß angezeigter Gewerbe samt der dem Gewerbetreibenden zustehenden Nebenrechte überschreiten, so hat die Behörde den Gewerbetreibenden schriftlich unter Angabe des festgestellten Sachverhalts aufzufordern, innerhalb einer Frist von drei Wochen die erforderliche Anzeige zu erstatten.“
  * § 371b Satz 2: „Die schriftliche Aufforderung gilt als Verfolgungshandlung gemäß § 32 Abs. 2 und 3 VStG.“
  * § 371b Satz 3: „Wird der schriftlichen Aufforderung innerhalb der von der Behörde festgelegten oder erstreckten Frist entsprochen, dann ist die weitere Verfolgung einer Person wegen der festgestellten überschreitenden Ausübungen, betreffend welche der den Rechtsvorschriften und behördlichen Verfügungen entsprechende Zustand hergestellt worden ist, unzulässig.“
* **§ 371c GewO 1994:**
  * § 371c Abs 1 Satz 1: „Stellt die Behörde eine Übertretung gemäß § 366 Abs. 1 Z 2, 3, 3a, § 367 Z 24a bis 26 oder § 368, sofern die Übertretung gemäß § 368 gewerbliche Betriebsanlagen betrifft, fest und sind die Bedeutung des strafrechtlich geschützten Rechtsgutes und die Intensität seiner Beeinträchtigung durch die Tat gering und ist das Verschulden des Gewerbetreibenden leicht, so hat die Behörde den Gewerbetreibenden mit dem Ziel einer möglichst wirksamen Beendigung des strafbaren Verhaltens oder der strafbaren Tätigkeiten zu beraten und den Gewerbetreibenden schriftlich unter Angabe der festgestellten Sachverhalte aufzufordern, innerhalb einer angemessenen Frist den den Rechtsvorschriften und behördlichen Verfügungen entsprechenden Zustand herzustellen.“
  * § 371c Abs 1 Satz 2: „Die schriftliche Aufforderung gilt als Verfolgungshandlung gemäß § 32 Abs. 2 und 3 VStG.“
  * § 371c Abs 2: „Wird der schriftlichen Aufforderung innerhalb der von der Behörde festgelegten oder erstreckten Frist entsprochen, dann ist die weitere Verfolgung einer Person wegen jener Übertretungen, betreffend welche der den Rechtsvorschriften und behördlichen Verfügungen entsprechende Zustand hergestellt worden ist, unzulässig.“
  * § 371c Abs 3: „Die Intensität der Beeinträchtigung des strafrechtlich geschützten Rechtsgutes ist jedenfalls nicht gering, wenn die Übertretung nachteilige Auswirkungen auf Personen oder Sachgüter bewirkt hat oder das Auftreten solcher Auswirkungen bei auch nur kurzem Andauern des strafbaren Verhaltens oder der strafbaren Tätigkeiten zu erwarten ist.“
  * § 371c Abs 4: „Die Intensität der Beeinträchtigung des strafrechtlich geschützten Rechtsgutes gilt als gering, wenn geringfügige Abweichungen von technischen Maßen festgestellt wurden und keine im Abs. 3 genannten Umstände vorliegen.“
  * § 371c Abs 5 Satz 1: „Abs. 1 und 2 sind jedenfalls nicht anzuwenden auf“
  * § 371c Abs 5 Z 1: „Übertretungen von Verwaltungsvorschriften, die zur Strafbarkeit vorsätzliches Verhalten erfordern;“
  * § 371c Abs 5 Z 2: „Übertretungen, die innerhalb der letzten drei Jahre vor Feststellung der Übertretung bereits Gegenstand einer Beratung und schriftlichen Aufforderung durch die Behörde waren oder zu denen einschlägige noch nicht getilgte Verwaltungsvorstrafen bei der Behörde aufscheinen;“
  * § 371c Abs 5 Z 3: „Übertretungen, die Anlass zu behördlichen Maßnahmen gemäß § 360 Abs. 4 geben;“
  * § 371c Abs 5 Z 4: „Übertretungen, für welche die Verwaltungsvorschriften die Maßnahme der Entziehung der Gewerbeberechtigung vorsehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssätze, abgefragt nach der Norm: § 371b 0 Treffer, § 371c 0 Treffer. Entscheidungstexte und Verwaltungsgerichte nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob die drei Wochen des § 371b eine verfahrensrechtliche Frist sind, für die § 33 Abs 2 AVG das Ende vom Wochenende auf den nächsten Werktag verschiebt, ist nicht entschieden. Das Modell gibt für die
  freien Tage offen.
* § 371c Abs 5 Z 2 sagt ‚Verwaltungsvorstrafen‘, § 33a VStG ‚Verwaltungsstrafen‘.

## Befunde

* **Beraten wird nur, wenn alle drei Bedingungen erfüllt sind (`drei_bedingungen`).**
* **Nachteilige Auswirkungen schließen ‚gering‘ aus, auch wenn nur technische Maße abweichen (`auswirkungen_vor_massabweichung`).**
* **Die Verfolgung endet nur für die Taten, bei denen der Zustand hergestellt ist (`verfolgung_je_tat`).**

## Annahmen

* Die drei Wochen zählen als 21 Tage ab Zustellung; eine Erstreckung durch die Behörde ersetzt das Ende.
* ‚Innerhalb der letzten drei Jahre vor Feststellung‘: eine Beratung genau drei Jahre vor der Feststellung zählt noch.

## Nicht modelliert

* @nicht-modelliert 10007517/p371b/t1/satz2: Die schriftliche Aufforderung ist Verfolgungshandlung nach § 32 Abs 2 und 3 VStG; die Verjährung rechnet `VStG.Verjaehrung`.
* @nicht-modelliert 10007517/p371c/abs1/satz2: wie oben, für § 371c.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 371b, 371c GewO (Beraten statt strafen, Frist zur Anzeige, Ausschlüsse) | `drei_bedingungen`, `auswirkungen_vor_massabweichung`, `verfolgung_je_tat`, `drei_wochen`

namespace AustrianLawLean.GewO.BeratungStattStrafe371b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Strafen366 (Z366 Z367)

/-- Beginn der gelesenen Fassung des § 371b. -/
def fassung371b : Datum := ⟨2018, 5, 1⟩
/-- Beginn der gelesenen Fassung des § 371c. -/
def fassung371c : Datum := ⟨2017, 7, 18⟩

/-! ## § 371b: Überschreitung der Gewerbelizenz -/

/-- **§ 371b Satz 1:** Muss die Behörde schriftlich auffordern? Wenn sie feststellt, dass die Tätigkeiten im Bereich freier Gewerbe den Umfang der Gewerbelizenz samt Nebenrechten überschreiten.
    * @key 10007517/p371b/t1/satz1 -/
def aufforderungNoetig371b (tag : Datum) (festgestellt freieGewerbe ueberschreitet : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung371b tag (if festgestellt && freieGewerbe && ueberschreitet then .gilt true else .nichtGeregelt)

/-- Die gesetzliche Frist: drei Wochen ab Zustellung. -/
def fristDreiWochen (zugestellt : Datum) : Datum := Datum.plusTage zugestellt 21

/-- **§ 371b Satz 3:** Wurde der Aufforderung innerhalb der festgelegten oder erstreckten Frist entsprochen? `erstreckt` ersetzt das gesetzliche Ende.
    * @key 10007517/p371b/t1/satz3 -/
def fristgerecht371b (zugestellt entsprochen : Datum) (erstreckt : Option Datum) : Option Wertung :=
  seit fassung371b zugestellt (rechtzeitigMitOderOhneVerschiebung (erstreckt.getD (fristDreiWochen zugestellt)) entsprochen)

/-- Ist die weitere Verfolgung einer Person wegen dieser Tat unzulässig? Nur, wenn fristgerecht entsprochen und für diese Tat der rechtmäßige Zustand hergestellt ist (§ 371b Satz 3, § 371c Abs 2).
    * @key 10007517/p371c/abs2 -/
def verfolgungUnzulaessig (fristgerecht : Wertung) (zustandFuerDieseTatHergestellt : Bool) : Wertung :=
  Wertung.und fristgerecht (Wertung.ofBool zustandFuerDieseTatHergestellt)

/-! ## § 371c: Betriebsanlagen -/

/-- Die festgestellte Übertretung. -/
inductive Uebertretung where
  | nach366 (z : Z366)
  | nach367 (z : Z367)
  | nach368 (betrifftBetriebsanlage : Bool)
  | andere
  deriving DecidableEq, Repr

/-- **§ 371c Abs 1 Satz 1:** Gehört die Übertretung zu den genannten? § 366 Abs 1 Z 2, 3, 3a, § 367 Z 24a bis 26, § 368 bei gewerblichen Betriebsanlagen.
    * @key 10007517/p371c/abs1/satz1 -/
def erfasst : Uebertretung → Bool
  | .nach366 z => z == .z2 || z == .z3 || z == .z3a
  | .nach367 z => z == .z24a || z == .z24b || z == .z24c || z == .z24d || z == .z25 || z == .z25a || z == .z26
  | .nach368 b => b
  | .andere => false

/-- **§ 371c Abs 3 und 4:** Ist die Intensität der Beeinträchtigung gering? Nachteilige Auswirkungen auf Personen oder Sachgüter (auch erwartbare) schließen das aus; sonst gelten
    geringfügige Abweichungen von technischen Maßen als gering.
    * @key 10007517/p371c/abs3
    * @key 10007517/p371c/abs4 -/
def intensitaetGering (auswirkungenEingetretenOderZuErwarten : Wertung) (nurGeringfuegigeMassabweichung : Bool) (sonstigeEinschaetzung : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht auswirkungenEingetretenOderZuErwarten) (if nurGeringfuegigeMassabweichung then .ja else sonstigeEinschaetzung)

/-- Die Ausschlussgründe des § 371c Abs 5 an einem Fall. -/
structure Ausschluss where
  /-- Z 1: die Vorschrift verlangt Vorsatz. -/
  vorsatzNoetig : Bool
  /-- Z 2: Tag der letzten Beratung und Aufforderung wegen dieser Übertretung. -/
  letzteBeratung : Option Datum
  /-- Z 2: einschlägige, noch nicht getilgte Verwaltungsvorstrafe scheint auf. -/
  ungetilgteVorstrafe : Bool
  /-- Z 3: Anlass zu Maßnahmen nach § 360 Abs 4. -/
  anlass360Abs4 : Bool
  /-- Z 4: die Verwaltungsvorschriften sehen die Entziehung der Gewerbeberechtigung vor. -/
  entziehungVorgesehen : Bool

/-- **§ 371c Abs 5:** Sind die Abs 1 und 2 ausgeschlossen? `feststellung` ist der Tag der Feststellung.
    * @key 10007517/p371c/abs5/satz1
    * @key 10007517/p371c/abs5/z1
    * @key 10007517/p371c/abs5/z2
    * @key 10007517/p371c/abs5/z3
    * @key 10007517/p371c/abs5/z4 -/
def ausgeschlossen (feststellung : Datum) (a : Ausschluss) : Bool :=
  a.vorsatzNoetig ||
    (match a.letzteBeratung with | some f => Datum.le feststellung (Datum.plusJahre f 3) | none => false) ||
    a.ungetilgteVorstrafe || a.anlass360Abs4 || a.entziehungVorgesehen

/-- **§ 371c Abs 1 Satz 1:** Muss beraten und zur Behebung aufgefordert werden? Erfasste Übertretung, Bedeutung des Rechtsgutes gering, Intensität gering, Verschulden leicht, kein Ausschluss.
    * @key 10007517/p371c/abs1/satz1 -/
def beratungNoetig (tag : Datum) (u : Uebertretung) (bedeutungRechtsgutGering intensitaet verschuldenLeicht : Wertung) (a : Ausschluss) : Option Wertung :=
  seit fassung371c tag
    (Wertung.und (Wertung.ofBool (erfasst u && !ausgeschlossen tag a))
      (Wertung.und bedeutungRechtsgutGering (Wertung.und intensitaet verschuldenLeicht)))

/-! ## Sätze -/

/-- Muster: kein Ausschlussgrund. -/
def ohneAusschluss : Ausschluss := ⟨false, none, false, false, false⟩

theorem drei_bedingungen :
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .ja .ja ohneAusschluss = some .ja ∧
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .nein .ja .ja ohneAusschluss = some .nein ∧
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .nein .ja ohneAusschluss = some .nein ∧
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .ja .nein ohneAusschluss = some .nein ∧
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .offen .ja ohneAusschluss = some .offen := by decide

theorem erfasste_uebertretungen :
    erfasst (.nach366 .z2) = true ∧ erfasst (.nach366 .z3) = true ∧ erfasst (.nach366 .z3a) = true ∧ erfasst (.nach366 .z3b) = false ∧
    erfasst (.nach366 .z1) = false ∧ erfasst (.nach367 .z24a) = true ∧ erfasst (.nach367 .z24b) = true ∧ erfasst (.nach367 .z24c) = true ∧ erfasst (.nach367 .z24d) = true ∧ erfasst (.nach367 .z25) = true ∧ erfasst (.nach367 .z25a) = true ∧ erfasst (.nach367 .z26) = true ∧ erfasst (.nach367 .z24) = false ∧
    erfasst (.nach367 .z27) = false ∧ erfasst (.nach368 true) = true ∧ erfasst (.nach368 false) = false ∧ erfasst .andere = false := by decide

theorem auswirkungen_vor_massabweichung :
    intensitaetGering .ja true .ja = .nein ∧
    intensitaetGering .nein true .nein = .ja ∧
    intensitaetGering .nein false .nein = .nein ∧
    intensitaetGering .offen true .ja = .offen := by decide

theorem ausschluesse :
    ausgeschlossen ⟨2027, 3, 1⟩ ⟨false, some ⟨2024, 3, 1⟩, false, false, false⟩ = true ∧
    ausgeschlossen ⟨2027, 3, 2⟩ ⟨false, some ⟨2024, 3, 1⟩, false, false, false⟩ = false ∧
    ausgeschlossen ⟨2026, 12, 25⟩ ⟨true, none, false, false, false⟩ = true ∧
    ausgeschlossen ⟨2026, 12, 25⟩ ⟨false, none, true, false, false⟩ = true ∧
    ausgeschlossen ⟨2026, 12, 25⟩ ⟨false, none, false, true, false⟩ = true ∧
    ausgeschlossen ⟨2026, 12, 25⟩ ⟨false, none, false, false, true⟩ = true ∧
    ausgeschlossen ⟨2026, 12, 25⟩ ohneAusschluss = false := by decide +kernel

theorem ausschluss_sticht :
    beratungNoetig ⟨2026, 12, 25⟩ (.nach366 .z2) .ja .ja .ja ⟨false, none, false, true, false⟩ = some .nein := by decide

theorem lizenz_ueberschritten :
    aufforderungNoetig371b ⟨2026, 12, 25⟩ true true true = some (.gilt true) ∧
    aufforderungNoetig371b ⟨2026, 12, 25⟩ true false true = some .nichtGeregelt ∧
    aufforderungNoetig371b ⟨2026, 12, 25⟩ true true false = some .nichtGeregelt ∧
    aufforderungNoetig371b ⟨2026, 12, 25⟩ false true true = some .nichtGeregelt ∧
    aufforderungNoetig371b ⟨2018, 4, 30⟩ true true true = none := by decide

/-- Zustellung Freitag, 4. Juni 2027: die drei Wochen enden am Freitag, 25. Juni. -/
theorem drei_wochen :
    fristgerecht371b ⟨2027, 6, 4⟩ ⟨2027, 6, 25⟩ none = some .ja ∧
    fristgerecht371b ⟨2027, 6, 4⟩ ⟨2027, 6, 26⟩ none = some .nein ∧
    fristgerecht371b ⟨2027, 6, 4⟩ ⟨2027, 7, 9⟩ (some ⟨2027, 7, 9⟩) = some .ja ∧
    fristgerecht371b ⟨2027, 6, 5⟩ ⟨2027, 6, 28⟩ none = some .offen ∧
    fristgerecht371b ⟨2027, 6, 5⟩ ⟨2027, 6, 29⟩ none = some .nein := by decide +kernel

theorem verfolgung_je_tat :
    verfolgungUnzulaessig .ja true = .ja ∧ verfolgungUnzulaessig .ja false = .nein ∧ verfolgungUnzulaessig .nein true = .nein ∧ verfolgungUnzulaessig .offen true = .offen := by decide

/-- Jede Antwort beginnt mit der gelesenen Fassung: am Vortag keine, am Stichtag eine. -/
theorem fassungsgrenzen_371b :
    (aufforderungNoetig371b ⟨2018, 4, 30⟩ true true true).isNone = true ∧
    (aufforderungNoetig371b ⟨2018, 5, 1⟩ true true true).isSome = true ∧
    (fristgerecht371b ⟨2018, 4, 30⟩ ⟨2018, 4, 30⟩ none).isNone = true ∧
    (fristgerecht371b ⟨2018, 5, 1⟩ ⟨2018, 5, 1⟩ none).isSome = true ∧
    (beratungNoetig ⟨2017, 7, 17⟩ .andere .ja .ja .ja ohneAusschluss).isNone = true ∧
    (beratungNoetig ⟨2017, 7, 18⟩ .andere .ja .ja .ja ohneAusschluss).isSome = true := by decide +kernel

end AustrianLawLean.GewO.BeratungStattStrafe371b
