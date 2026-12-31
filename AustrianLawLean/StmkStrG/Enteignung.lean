import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: Straßenplanungsgebiet (§ 52)

Vorstufe der Enteignung: die Verordnung, die eine Fläche für den Straßenbau sichert, mit Bauverbot und Befristung.

Fassung: RIS, Landesrecht Steiermark, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068. Geltendes Dokument: § 52 `LST40000957`
(gültig ab 5. 7. 2008, LGBl. Nr. 60/2008).

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20000068`: § 50 (`LST40015417`), § 58b (`LST40015420`).

Fassung: RIS, Bundesrecht, Eisenbahn-Enteignungsentschädigungsgesetz, Gesetzesnummer `10001929`: § 37 (`NOR40046995`).

Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 52 Abs 1:** „Die Verordnung darf nur erlassen werden, wenn nach dem Stande der Vorbereitungsarbeiten die Einreihung als Landesstraße gemäß § 8 Abs. 1 in absehbarer Zeit zu erwarten ist und befürchtet werden muss, dass durch bauliche Veränderungen auf diesen Grundflächen der geplante Straßenbau erheblich erschwert oder wesentlich verteuert wird.“
* **§ 52 Abs 2:** „Im Straßenplanungsgebiet dürfen Neu-, Zu- und Umbauten nicht vorgenommen werden; ein Entschädigungsanspruch kann hieraus nicht abgeleitet werden. Die Landesregierung hat jedoch nach Anhörung der Straßenverwaltung mit Bescheid Ausnahmen zuzulassen, wenn diese den geplanten Straßenbau nicht erheblich erschweren oder wesentlich verteuern.“ … „Bauführungen, die in rechtlich zulässiger Weise vor der Erklärung zum Straßenplanungsgebiet begonnen worden sind, werden hiedurch nicht berührt.“
* **§ 52 Abs 3:** „Die mit der Erklärung zum Straßenplanungsgebiet verbundenen Rechtsfolgen sind auf die Dauer von höchstens zwei Jahren befristet; eine einmalige Verlängerung bis zu zwei Jahren ist zulässig. Mit der Einreihung der Straße (§ 8 Abs. 1) tritt die Verordnung über die Erklärung zum Straßenplanungsgebiet außer Kraft.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStVwG Stmk 1964 §52`): 0 Treffer. OGH nicht abgefragt.
* **VfGH 29. 9. 1992, B793/92** (VfSlg 13166, `ECLI:AT:VFGH:1992:B793.1992`, Entscheidungstext gelesen): Die Abweisung eines Antrags
  auf Rückübereignung, weil das Gesetz dieses Institut nicht kenne, verletzt das Eigentumsrecht. Nach dem Erkenntnis ist in der
  Eigentumsgarantie des Art 5 StGG auch die Rückgängigmachung der Enteignung grundgelegt, wenn der gesetzliche Enteignungszweck nicht
  verwirklicht wird. Ob die Voraussetzungen vorlagen, ließ der VfGH offen.

## Geltungsbeginn

Die Funktionen mit Stichtag (`…Am`) nehmen den Tag der Erklärung zum Planungsgebiet und sagen `none` vor dem 5. 7. 2008 (frühere Fassungen
ab 16. 7. 1964, 27. 11. 1969 und 1. 4. 2002, nicht ausgewertet).

## Befunde

* **Die Rechtsfolgen dauern höchstens vier Jahre (`hoechstens_vier_jahre`):** zwei Jahre, einmal um höchstens zwei verlängert.
* **Eine rechtmäßig begonnene Bauführung bleibt unberührt (`begonnene_bauten_unberuehrt`).**

## Nicht modelliert

* @nicht-modelliert 20000068/p52@LST40000957/abs1: Verordnungserlassung (Voraussetzungen, Anhörung), in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* Die Voraussetzungen der Verordnung (Abs 1), Anhörung und Verständigung; Bedingungen und Auflagen einer Ausnahme (Abs 2).
* @nicht-modelliert 10001929/p37: Rückübereignung nach dem EisbEG, als Anspruch in der Steiermark nicht modelliert (Lesart der Verweisung, siehe unten)
* @nicht-modelliert 20000068/p58b@LST40015420: Verweisungsbestimmung ohne eigene Rechtsfolge (Abs 2: Fassungsklausel für das EisbEG, oben ausgewertet)
* **Rückübereignung:** Das Gesetz hat keine eigene Regel; der Anspruch besteht nach dem VfGH dennoch (oben) und ist **nicht
  modelliert**: Eine Funktion gibt es nicht, und kein Ergebnis hier heißt ‚keine Rückübereignung‘. **Lesart:** § 50 Abs 1 wendet
  sinngemäß Abschnitt IV des EisbEG an, der mit § 37 die Rückübereignung regelt, und § 58b Abs 2 verweist statisch auf das EisbEG in der
  Fassung BGBl. I Nr. 111/2010, die § 37 in der heutigen Fassung (BGBl. I Nr. 112/2003) enthält. Keine Entscheidung dazu ist
  gefunden oder ausgewertet; das Erkenntnis von 1992 ist älter als diese Fassung des § 37.
* §§ 47 bis 51 (Bewilligung, Enteignung, Entschädigung, Betretung) stehen in `AustrianLawLean.StmkStrG.Enteignungsverfahren` und
  `AustrianLawLean.StmkStrG.Pflichten`.
* @nicht-modelliert 20000068/p52@LST40000957/abs2/satz3: Ermessen (‚kann‘) zu Bedingungen und Auflagen ohne Maßstab
* @nicht-modelliert 20000068/p52@LST40000957/abs3/satz3: Novellenvermerk des RIS (‚Anm‘), kein Normtext
-/

-- Modultabelle: § 52 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Straßenplanungsgebiet: Bauverbot, Ausnahmen, Befristung) | `hoechstens_vier_jahre`, `begonnene_bauten_unberuehrt`

namespace AustrianLawLean.StmkStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Tag gilt die modellierte Fassung (5. 7. 2008, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2008, 7, 5⟩

/-- **§ 52 Abs 3 Satz 1**: Höchste Dauer der Rechtsfolgen in Jahren: zwei, mit der einmaligen Verlängerung (höchstens zwei
    weitere) vier. `verlaengerungJahre` ist die verfügte Verlängerung; `none`, wenn sie über zwei Jahre ginge.
    @key 20000068/p52@LST40000957/abs3/satz1 -/
def dauerHoechstJahre (verlaengerungJahre : Nat) : Option Nat :=
  if verlaengerungJahre ≤ 2 then some (2 + verlaengerungJahre) else none

/-- **§ 52 Abs 2 und 3**: Neu-, Zu- und Umbauten sind im Planungsgebiet verboten, solange die Rechtsfolgen dauern, außer eine
    Ausnahme ist mit Bescheid zugelassen. Vor der Erklärung rechtmäßig Begonnenes bleibt unberührt; mit der Einreihung der Straße tritt
    die Verordnung außer Kraft. `true`: das Verbot steht entgegen.
    @key 20000068/p52@LST40000957/abs2/satz1
    @key 20000068/p52@LST40000957/abs2/satz4
    @key 20000068/p52@LST40000957/abs3/satz2 -/
def bauverbot (vorErklaerungBegonnen eingereiht befristungAbgelaufen ausnahmeBescheid : Bool) : Bool :=
  !(vorErklaerungBegonnen || eingereiht || befristungAbgelaufen || ausnahmeBescheid)

/-- **§ 52 Abs 2 Satz 2**: Anspruch auf eine Ausnahme, wenn der geplante Straßenbau nicht erheblich erschwert oder wesentlich
    verteuert wird (je eine Wertung; beides darf nicht vorliegen).
    @key 20000068/p52@LST40000957/abs2/satz2 -/
def ausnahmeAnspruch (erschwertErheblich verteuertWesentlich : Wertung) : Wertung :=
  Wertung.und erschwertErheblich.nicht verteuertWesentlich.nicht

/-- **Die Rechtsfolgen dauern nie über vier Jahre.** -/
theorem hoechstens_vier_jahre (v n : Nat) (h : dauerHoechstJahre v = some n) : n ≤ 4 := by
  unfold dauerHoechstJahre at h; split at h <;> simp at h <;> omega

/-- **Eine vor der Erklärung rechtmäßig begonnene Bauführung bleibt unberührt.** -/
theorem begonnene_bauten_unberuehrt (e b a : Bool) : bauverbot true e b a = false := by rfl

/-- `bauverbot` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def bauverbotAm (tag : Datum) (vorErklaerungBegonnen eingereiht befristungAbgelaufen ausnahmeBescheid : Bool) : Option Bool :=
  if tag.lt giltAb then none else some (bauverbot vorErklaerungBegonnen eingereiht befristungAbgelaufen ausnahmeBescheid)

/-- `dauerHoechstJahre` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def dauerHoechstJahreAm (tag : Datum) (verlaengerungJahre : Nat) : Option (Option Nat) :=
  if tag.lt giltAb then none else some (dauerHoechstJahre verlaengerungJahre)

example : dauerHoechstJahre 0 = some 2 ∧ dauerHoechstJahre 2 = some 4 ∧ dauerHoechstJahre 3 = none ∧
    dauerHoechstJahreAm ⟨2008, 7, 4⟩ 0 = none ∧ dauerHoechstJahreAm ⟨2008, 7, 5⟩ 1 = some (some 3) := by decide
example : (2 : Nat) + 2 ≤ 4 := hoechstens_vier_jahre 2 4 rfl
example : bauverbot false false false false = true ∧ bauverbot false true false false = false ∧ bauverbot false false true false = false ∧
    bauverbot false false false true = false ∧ bauverbotAm ⟨2025, 1, 1⟩ true false false false = some false ∧
    ausnahmeAnspruch .nein .nein = .ja ∧ ausnahmeAnspruch .ja .nein = .nein ∧ ausnahmeAnspruch .offen .nein = .offen := by decide

end AustrianLawLean.StmkStrG.Enteignung
