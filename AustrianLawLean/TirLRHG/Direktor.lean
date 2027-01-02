import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Tiroler Landesrechnungshofgesetz: Direktor, Wählbarkeit und Ende mit dem 65. Lebensjahr (§ 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer `20000274`, Stand 2. Jänner 2027. § 9 `LTI40049092` gilt ab 25. März 2023 (LGBl. Nr. 25/2023).
Vorfassung `LTI40035105` (24. Mai 2013 bis 24. März 2023). Lit d des Abs 2 ist in beiden gleich; lit e des Abs 2 hat die Fassung von 2023 erweitert,
das ist nicht gerechnet (Tatsache).

## Geltungsbeginn

Gelesen: § 12 Abs 1 (Inkrafttreten 1. März 2003). Für das Ende mit dem 65. Lebensjahr gilt die Fassung ab 25. März 2023
(„Ablauf des Monats, in dem der Direktor sein 65. Lebensjahr vollendet“). Vorher lautete die Regel „Ablauf des 31. Dezember des Jahres, in dem …“;
der Text enthält keine Übergangsregel dafür. Die Funktion sagt deshalb für Vollendungen vor dem 25. März 2023 `offen`.

Lesarten:
* Der Tag der Vollendung des 65. Lebensjahres hängt an einer Lesart (`Grundlagen/Vollendung`: Tag vor dem Geburtstag oder Geburtstag).
* Liegt das Ende zwischen zwei Monatsenden (die Lesarten ergeben verschiedene Monate), ist nur der Stichtag zwischen den beiden `offen`:
  bis zum früheren Monatsende `nein`, nach dem späteren `ja`.
* Die Funktion endet „mit dem Ablauf des Monats“: am letzten Tag des Monats ist der Direktor noch im Amt; am folgenden Tag nicht mehr.
* Lit d des Abs 2 („in den letzten fünf Jahren war“): Lesart, dass die Frist vom Ende der Mitgliedschaft an rückwärts läuft;
  die Grenze selbst (genau fünf Jahre) ist `offen`. Vor dem 24. Mai 2013 (Beginn der gelesenen Fassung von lit d) sagt die Funktion `offen`.
* `nein` in `ausAltersGrund` heißt nur ‚die Altersregel beendet die Funktion noch nicht‘; Verzicht, Abberufung und der Wegfall anderer
  Voraussetzungen sind nicht gerechnet.

## Nicht modelliert

@nicht-modelliert p9/abs1: Ausschreibung der Funktion; Verfahren ohne Frist und ohne Altersregel.
@nicht-modelliert p9/abs2/satz1: Einleitung; die Voraussetzungen stehen in lit a bis e.
@nicht-modelliert p9/abs7/satz1: Einleitung; die Gründe stehen in lit a bis d.
@nicht-modelliert p9/abs2/lita: fachliche Vorbildung und Erfahrung; Tatsachen der Person (Eingabe), keine Rechenregel.
@nicht-modelliert p9/abs2/litb: Wählbarkeit zum Tiroler Landtag; Tatsache (Eingabe).
@nicht-modelliert p9/abs2/litc: keine Zugehörigkeit zu einem allgemeinen Vertretungskörper; Tatsache (Eingabe).
@nicht-modelliert p9/abs2/lite: keine Leitung und Verwaltung von Unternehmen, die der Kontrolle unterliegen, oder sonstiger auf Gewinn gerichteter Unternehmen; Tatsache (Eingabe).
@nicht-modelliert p9/abs3: Gelöbnis vor dem Landtagspräsidenten; keine Frist.
@nicht-modelliert p9/abs4: privatrechtliches Dienstverhältnis, das mit der Funktion endet; kein Rechenergebnis.
@nicht-modelliert p9/abs5: Dienstklasse und Verwendungszulage nach Landesbeamten- oder Landesbedienstetengesetz; Gehaltstabellen, keine Rechnung im Modell.
@nicht-modelliert p9/abs6: Vertretung des Landesrechnungshofes nach außen; Zuständigkeit ohne Rechenregel.
@nicht-modelliert p9/abs7/lita: Verzicht, wirksam mit dem Einlangen der schriftlichen Erklärung; Eingabe.
@nicht-modelliert p9/abs7/litb: Wegfall einer Voraussetzung nach Abs 2 lit b bis e; Tatsache (Eingabe).
@nicht-modelliert p9/abs7/litc: Abberufung durch Beschluss des Landtages; Beschluss (Eingabe).
@nicht-modelliert p9/abs8: Leitung des Landesrechnungshofes und Vorgesetztenstellung; keine Rechenregel.
@nicht-modelliert p9/abs9: Stellvertretung mit Zustimmung des Landtagspräsidenten; keine Frist.

-/

namespace AustrianLawLean.TirLRHG.Direktor

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der geltenden Fassung von § 9 Abs 7 lit d (LGBl. Nr. 25/2023). -/
def fassungAb : Datum := ⟨2023, 3, 25⟩

/-- Der Monat, in dem das 65. Lebensjahr nach einer Lesart vollendet wird, mit dem letzten Tag dieses Monats als Ende. -/
def vollendungsMonatsEnde (l : Vollendung.Lesart) (geburt : Datum) : Datum :=
  let t := Vollendung.tag l geburt 65
  ⟨t.jahr, t.monat, Datum.tageImMonat t.jahr t.monat⟩

/-- § 9 Abs 7 lit d: `nein`, wenn der Stichtag bis zum frühesten möglichen Monatsende liegt; `ja`, wenn er nach dem spätesten liegt;
sonst `offen`. Bei Vollendung vor dem 25. März 2023 `offen` (keine Übergangsregel im Text).
@key p9/abs7/litd -/
def ausAltersGrund (geburt stichtag : Datum) : Wertung :=
  if Datum.le fassungAb (Vollendung.tag .ablaufVortag geburt 65) then
    let frueh := vollendungsMonatsEnde .ablaufVortag geburt
    let spaet := vollendungsMonatsEnde .geburtstag geburt
    if Datum.le stichtag frueh then .nein
    else if Datum.lt spaet stichtag then .ja
    else .offen
  else
    .offen

/-- Beginn der gelesenen Fassung von § 9 Abs 2 lit d (unverändert gegenüber 2013 bis heute). -/
def fassungAbLitD : Datum := ⟨2013, 5, 24⟩

/-- Mitgliedschaft in einer Regierung, soweit § 9 Abs 2 lit d nach ihr fragt. -/
inductive Mitgliedschaft where
  /-- Die Person war nie Mitglied. -/
  | nie
  /-- Die Person ist derzeit Mitglied. -/
  | derzeit
  /-- Die letzte Mitgliedschaft endete an diesem Tag. -/
  | beendet (ende : Datum)

/-- § 9 Abs 2 lit d: „ist oder in den letzten fünf Jahren war“ (Regierungsmitglied). `ja`: Nach lit d besteht kein Hindernis;
`nein`: Hindernis; `offen` genau fünf Jahre nach dem Ende und vor dem 24. Mai 2013.
@key p9/abs2/litd -/
def vorigeMitgliedschaftFrist (m : Mitgliedschaft) (wahl : Datum) : Wertung :=
  if Datum.le fassungAbLitD wahl then
    match m with
    | .nie => .ja
    | .derzeit => .nein
    | .beendet e =>
      if Datum.lt wahl (Datum.plusJahre e 5) then .nein
      else if wahl = Datum.plusJahre e 5 then .offen
      else .ja
  else
    .offen

/-! ## Beispiele -/

/-- Geboren am 10. Mai 1960: Vollendung am 9. oder 10. Mai 2025 (beide Lesarten im Mai). Ende am 31. Mai 2025. -/
theorem tirLRH_direktor_monatsende :
    ausAltersGrund ⟨1960, 5, 10⟩ ⟨2025, 5, 31⟩ = .nein ∧
    ausAltersGrund ⟨1960, 5, 10⟩ ⟨2025, 6, 1⟩ = .ja := by
  decide

/-- Geboren am 2. Mai 1960: Vollendung am 1. oder 2. Mai 2025, beide im Mai; das Ende am 31. Mai 2025 gilt. -/
theorem tirLRH_direktor_zweiter_mai :
    ausAltersGrund ⟨1960, 5, 2⟩ ⟨2025, 5, 31⟩ = .nein ∧
    ausAltersGrund ⟨1960, 5, 2⟩ ⟨2025, 6, 1⟩ = .ja := by
  decide

/-- Geboren am 1. Mai 1960: die Lesarten ergeben April oder Mai 2025. Bis 30. April 2025 `nein`, ab 1. Juni 2025 `ja`,
dazwischen `offen` (nur die Tage im Mai, an denen die Lesarten auseinandergehen). -/
theorem tirLRH_direktor_lesarten_offen :
    ausAltersGrund ⟨1960, 5, 1⟩ ⟨2025, 4, 30⟩ = .nein ∧
    ausAltersGrund ⟨1960, 5, 1⟩ ⟨2025, 5, 15⟩ = .offen ∧
    ausAltersGrund ⟨1960, 5, 1⟩ ⟨2025, 6, 1⟩ = .ja := by
  decide

/-- Vollendung am 14. oder 15. März 2023, vor dem 25. März 2023: `offen` (keine Übergangsregel im Text). -/
theorem tirLRH_direktor_vor_fassung :
    ausAltersGrund ⟨1958, 3, 15⟩ ⟨2024, 1, 1⟩ = .offen := by
  decide

theorem tirLRH_mitgliedschaft_grenze :
    vorigeMitgliedschaftFrist (.beendet ⟨2020, 1, 1⟩) ⟨2024, 12, 31⟩ = .nein ∧
    vorigeMitgliedschaftFrist (.beendet ⟨2020, 1, 1⟩) ⟨2025, 1, 1⟩ = .offen ∧
    vorigeMitgliedschaftFrist (.beendet ⟨2020, 1, 1⟩) ⟨2025, 1, 2⟩ = .ja := by
  decide

theorem tirLRH_mitgliedschaft_derzeit :
    vorigeMitgliedschaftFrist .derzeit ⟨2025, 1, 2⟩ = .nein ∧ vorigeMitgliedschaftFrist .nie ⟨2025, 1, 2⟩ = .ja := ⟨rfl, rfl⟩

theorem tirLRH_mitgliedschaft_vor_2013 :
    vorigeMitgliedschaftFrist .derzeit ⟨2010, 1, 1⟩ = .offen := rfl

end AustrianLawLean.TirLRHG.Direktor
