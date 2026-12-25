import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landes-Polizeistrafrecht: gemeinsame Typen der Tatbestände (Verfall, sichergestellte Sachen)

Gemeinsames für die Tatbestands-Module von `WLSG`, `OoePolStG` und `StLSG`. Die Fundstellen der Landesgesetze stehen dort.

Fassung: RIS, Landesrecht, Stand 25. Dezember 2026. Wien § 1 Abs 5 `LWI40003089`, § 2 Abs 2 `LWI40003090`, Steiermark § 2 Abs 7
`LST40011222`, § 4 Abs 5 `LST40034594`, Oberösterreich § 10 Abs 5 `LOO40017866`.

Zitate:
* **§ 1 Abs 5 WLSG** (Auszug): „Wird ein Verlangen (Abs. 3) nicht binnen sechs Monaten gestellt oder unterläßt es der innerhalb dieser Zeit
  nachweislich hiezu aufgeforderte Berechtigte (Abs. 3 Z 1 oder 2), die Sachen von der Behörde abzuholen, so gelten sie als verfallen.“
* **§ 2 Abs 7 StLSG** (Auszug): „Wird ein Verlangen (Abs. 5) nicht binnen sechs Monaten gestellt“, „so gelten sie als verfallen.“

## Geltungsbeginn

Beide Regeln stehen in Fassungen ab 1. Jänner 2014; `verlangenFristende` liefert für einen früheren Beginn `none`.

## Befunde

* `verfall_drei_laender`: Geld, das durch verbotene Bettelei erworben wurde, **kann** in Wien und Oberösterreich für verfallen
  erklärt werden, in der Steiermark **muss** es.

## Nicht modelliert

* Ab wann die sechs Monate laufen, sagt keines der beiden Gesetze. **Lesart:** ab dem Tag der Sicherstellung, der hier als
  Eingabe kommt. Dass das Ende nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, ist ebenfalls Lesart (das Verlangen ist ein
  Anbringen an die Behörde).
* Die Verwertung oder Vernichtung der verfallenen Sachen und der Anspruch auf den Erlös.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 5 WLSG, § 2 Abs 7 StLSG (Frist für die Ausfolgung sichergestellter Sachen), Verfall von Bettelgeld | `verlangenFristende`, `verfall_drei_laender`

namespace AustrianLawLean.Landespolizeistrafrecht.Tatbestaende

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende

/-- Ob durch verbotene Bettelei erworbenes Geld für verfallen erklärt werden kann oder muss. -/
inductive Verfall where
  | kann
  | muss
  deriving DecidableEq, Repr

/-- § 2 Abs 2 WLSG („können für verfallen erklärt werden“).

@key 20000160/p2/abs2 -/
def verfallWien : Verfall := .kann

/-- § 10 Abs 5 Oö. PolStG („in Betracht“).

@key 10000161/p10/abs5 -/
def verfallOoe : Verfall := .kann

/-- § 4 Abs 5 StLSG („sind für verfallen zu erklären“).

@key 20000211/p4/abs5 -/
def verfallStmk : Verfall := .muss

/-- Nur die Steiermark ordnet den Verfall zwingend an. -/
theorem verfall_drei_laender : verfallWien = .kann ∧ verfallOoe = .kann ∧ verfallStmk = .muss := by decide

/-- Beispiel: Wien und Steiermark unterscheiden sich. -/
example : verfallWien ≠ verfallStmk := by decide

/-- § 1 Abs 5 WLSG, § 2 Abs 7 StLSG: Letzter Tag für das Verlangen nach Ausfolgung sichergestellter Sachen: sechs Monate ab dem
Tag der Sicherstellung (*Lesart*), nach § 33 Abs 2 AVG verschoben. `none` für eine Sicherstellung vor dem 1. Jänner 2014 und,
wenn die sechs Monate in die Zeit vom 22. März bis 30. April 2020 reichen (mögliche Unterbrechung durch das COVID-19-Recht, nicht
modelliert).

@key 20000160/p1/abs5
@key 20000211/p2/abs7

@nicht-modelliert 20000211/p2/abs5: an wen und unter welchen Bedingungen ausgefolgt wird, ist nicht gerechnet; modelliert sind nur Frist und Verfall
@nicht-modelliert 20000211/p2/abs6: an wen das Verlangen vor der Übergabe an die Behörde gerichtet werden kann, ändert Frist und Verfall nicht -/
def verlangenFristende (sichergestellt : Datum) : Option Datum :=
  if Datum.lt sichergestellt ⟨2014, 1, 1⟩ then none
  else if Datum.le sichergestellt ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (Datum.plusMonate sichergestellt 6) then none
  else some (fristendeAvg33 (Datum.plusMonate sichergestellt 6))

/-- § 1 Abs 5 WLSG, § 2 Abs 7 StLSG: verfallen, wenn das Verlangen nicht fristgerecht kam **oder** der innerhalb der Frist
nachweislich dazu Aufgeforderte die Sachen nicht abholt. `verlangt` ist der Tag des Verlangens (`none`: keines), `stichtag` der Tag,
an dem gefragt wird. **Lesart:** Für das Abholen nennt das Gesetz keinen eigenen Endtag; vor Ablauf der sechs Monate ist nichts
verfallen, danach gelten die Sachen eines Aufgeforderten, der sie nicht abgeholt hat, als verfallen. **Annahme:** `abgeholt` heißt
rechtmäßig, nämlich auf fristgerechtes Verlangen, ausgefolgt und abgeholt; für eine Ausfolgung nach verspätetem Verlangen gilt die
Funktion nicht.

@key 20000160/p1/abs5
@key 20000211/p2/abs7 -/
def verfallen (sichergestellt : Datum) (verlangt : Option Datum) (nachweislichAufgefordert abgeholt : Bool) (stichtag : Datum) :
    Option Bool :=
  (verlangenFristende sichergestellt).map fun ende =>
    let zuSpaet := match verlangt with
      | some v => Datum.lt ende v
      | none => true
    Datum.lt ende stichtag && !abgeholt && (zuSpaet || nachweislichAufgefordert)

/-- Sichergestellt am 10. Februar 2026: Die sechs Monate enden am Montag, 10. August 2026. -/
example : verlangenFristende ⟨2026, 2, 10⟩ = some ⟨2026, 8, 10⟩ := by decide +kernel

/-- Ende am Samstag, 11. April 2026 (Sicherstellung am 11. Oktober 2025): rückt auf Montag, 13. April 2026. -/
example : verlangenFristende ⟨2025, 10, 11⟩ = some ⟨2026, 4, 13⟩ := by decide +kernel

/-- Am letzten Tag nichts verfallen, am Tag danach schon; ein rechtzeitiges Verlangen verhindert den Verfall, außer der
Aufgeforderte holt nicht ab. -/
example : verfallen ⟨2026, 2, 10⟩ none false false ⟨2026, 8, 10⟩ = some false ∧
    verfallen ⟨2026, 2, 10⟩ none false false ⟨2026, 8, 11⟩ = some true ∧
    verfallen ⟨2026, 2, 10⟩ (some ⟨2026, 8, 10⟩) false false ⟨2026, 9, 1⟩ = some false ∧
    verfallen ⟨2026, 2, 10⟩ (some ⟨2026, 8, 11⟩) false false ⟨2026, 9, 1⟩ = some true ∧
    verfallen ⟨2026, 2, 10⟩ (some ⟨2026, 3, 1⟩) true false ⟨2026, 9, 1⟩ = some true ∧
    verfallen ⟨2026, 2, 10⟩ (some ⟨2026, 3, 1⟩) true true ⟨2026, 9, 1⟩ = some false ∧
    verfallen ⟨2013, 1, 1⟩ none false false ⟨2026, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.Landespolizeistrafrecht.Tatbestaende
