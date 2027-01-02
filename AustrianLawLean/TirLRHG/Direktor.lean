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
  Geht das Monat oder Jahr der Vollendung auseinander, ist das Ende `offen`.
* Die Funktion endet „mit dem Ablauf des Monats“: am letzten Tag des Monats ist der Direktor noch im Amt; am folgenden Tag nicht mehr.
* Lit d des Abs 2 („in den letzten fünf Jahren war“): Lesart, dass die Frist vom Ende der Mitgliedschaft an rückwärts läuft;
  die Grenze selbst (genau fünf Jahre) ist `offen`.
* `nein` in `ausAltersGrund` heißt nur ‚die Altersregel beendet die Funktion noch nicht‘; Verzicht, Abberufung und der Wegfall anderer
  Voraussetzungen sind nicht gerechnet.

## Nicht modelliert

@nicht-modelliert p9/abs1: Ausschreibung der Funktion; Verfahren ohne Frist und ohne Altersregel.
@nicht-modelliert p9/abs2/lita: fachliche Vorbildung und Erfahrung; Tatsachen der Person (Eingabe), keine Rechenregel.
@nicht-modelliert p9/abs2/litb: Wählbarkeit zum Tiroler Landtag; Tatsache (Eingabe).
@nicht-modelliert p9/abs2/litc: keine Zugehörigkeit zu einem allgemeinen Vertretungskörper; Tatsache (Eingabe).
@nicht-modelliert p9/abs2/lite: keine Leitung von Unternehmen, die der Kontrolle unterliegen; Tatsache (Eingabe).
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

/-- Der letzte Tag des Monats, in dem das 65. Lebensjahr vollendet wird. `none`, wenn die zwei Lesarten verschiedene Monate ergeben. -/
def monatsEnde (geburt : Datum) : Option Datum :=
  (Vollendung.eindeutig (fun l =>
      ((Vollendung.tag l geburt 65).jahr, (Vollendung.tag l geburt 65).monat))).map
    (fun p => ⟨p.1, p.2, Datum.tageImMonat p.1 p.2⟩)

/-- § 9 Abs 7 lit d: `ja`, wenn der Stichtag nach dem Monatsende der Vollendung des 65. Lebensjahres liegt;
`nein`, wenn nicht (nur für diesen Grund); `offen` bei Vollendung vor dem 25. März 2023 oder bei zwei Monaten.
@key p9/abs7/litd -/
def ausAltersGrund (geburt stichtag : Datum) : Wertung :=
  if Datum.le fassungAb (Vollendung.tag .ablaufVortag geburt 65) then
    match monatsEnde geburt with
    | some e => if Datum.lt e stichtag then .ja else .nein
    | none => .offen
  else
    .offen

/-- § 9 Abs 2 lit d: „ist oder in den letzten fünf Jahren war“ (Gegenstand: Regierungsmitglied). `ende` ist das Ende der letzten Mitgliedschaft,
`none`, wenn die Person derzeit Mitglied ist. Ergebnis `ja`: kein Hindernis nach lit d; `nein`: Hindernis; `offen` genau fünf Jahre nach dem Ende.
@key p9/abs2/litd -/
def vorigeMitgliedschaftFrist (ende : Option Datum) (wahl : Datum) : Wertung :=
  match ende with
  | none => .nein
  | some e =>
    if Datum.lt wahl (Datum.plusJahre e 5) then .nein
    else if wahl = Datum.plusJahre e 5 then .offen
    else .ja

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

/-- Geboren am 1. Mai 1960: die Lesarten ergeben April oder Mai 2025, also `offen`. -/
theorem tirLRH_direktor_lesarten_offen :
    ausAltersGrund ⟨1960, 5, 1⟩ ⟨2025, 6, 1⟩ = .offen := by
  decide

/-- Vollendung am 14. oder 15. März 2023, vor dem 25. März 2023: `offen` (keine Übergangsregel im Text). -/
theorem tirLRH_direktor_vor_fassung :
    ausAltersGrund ⟨1958, 3, 15⟩ ⟨2024, 1, 1⟩ = .offen := by
  decide

theorem tirLRH_mitgliedschaft_grenze :
    vorigeMitgliedschaftFrist (some ⟨2020, 1, 1⟩) ⟨2024, 12, 31⟩ = .nein ∧
    vorigeMitgliedschaftFrist (some ⟨2020, 1, 1⟩) ⟨2025, 1, 1⟩ = .offen ∧
    vorigeMitgliedschaftFrist (some ⟨2020, 1, 1⟩) ⟨2025, 1, 2⟩ = .ja := by
  decide

theorem tirLRH_mitgliedschaft_derzeit :
    vorigeMitgliedschaftFrist none ⟨2025, 1, 2⟩ = .nein := rfl

end AustrianLawLean.TirLRHG.Direktor
