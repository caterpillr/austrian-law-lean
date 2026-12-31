import AustrianLawLean.Tierzucht.Strafrahmen
import AustrianLawLean.KTZG.Strafen
import AustrianLawLean.NOeTZG.Strafen
import AustrianLawLean.OoeTZG.Strafen
import AustrianLawLean.SlbgTZG.Strafen
import AustrianLawLean.TirTZG.Strafen
import AustrianLawLean.VlbgTZG.Strafen
import AustrianLawLean.WrTZG.Strafen

/-!
# Landes-Tierzuchtgesetze: Vergleich der Strafparagraphen

Sieben Strafparagraphen nebeneinander, mit den Sätzen, die die Länder unterscheiden.
Das Burgenländische Tierzuchtgesetz 2019 und das Steiermärkische Tierzuchtgesetz 2019 sind nicht erfasst und nicht gelesen.
‚Überall‘ und ‚nur‘ meinen hier die sieben erfassten Länder. Die Zahlen und Wörter
kommen aus den Dateien `<Land>/Strafen.lean`; hier wird nur gezählt und verglichen.

Ergebnis im Modell (Erwachsene, Tat ab dem Beginn der Fassung): Höchstbetrag der Geldstrafe überall 7.300 Euro. Die
Ersatzfreiheitsstrafe nennen nur Niederösterreich (3 Wochen) und Salzburg (2 Wochen); in den übrigen fünf Ländern gelten
nach § 16 Abs 2 VStG zwei Wochen. Der Versuch ist nur in Salzburg, Vorarlberg und Wien strafbar (§ 8 Abs 1 VStG). Der
Verfall steht in Kärnten und Tirol. Die Subsidiarität wiederholt nur Niederösterreich; sie gilt nach § 22 Abs 1 VStG
überall.

## Geltungsbeginn

Die Fassungen gelten je Land ab dem Tag `inkraft` des Paragraphen. Für eine frühere Tat geben die Prüfungen
`nichtGeregelt` bzw. `none` (Grenzfall: `kaernten_fassungsbeginn`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 K-TZG 2020, § 22 NÖ TZG 2020, § 20 Oö. TZG 2019, § 25 Sbg. TZG 2021, § 19 Tir. TZG 2019, § 26 Vlbg. TZG, § 19 Wr. TZG 2021 (Vergleich der Strafrahmen) | `geldstrafe_iff`, `ersatzfreiheit_iff`, `versuch_erfasst_iff`

namespace AustrianLawLean.Tierzucht

open AustrianLawLean.Grundlagen

/-- Die sieben Strafparagraphen der Länder, in alphabetischer Reihenfolge der Länder. -/
def alle : List Strafparagraph :=
  [KTZG.strafparagraph, NOeTZG.strafparagraph, OoeTZG.strafparagraph, SlbgTZG.strafparagraph,
    TirTZG.strafparagraph, VlbgTZG.strafparagraph, WrTZG.strafparagraph]

/-- **Geldstrafe:** In allen sieben Ländern ist für eine Tat ab dem Beginn der Fassung genau jede Geldstrafe bis
7.300 Euro im Rahmen. -/
theorem geldstrafe_iff : ∀ r ∈ alle, ∀ (tat : Datum) (euro : Nat), tat.lt r.inkraft = false →
    (pruefeGeldstrafe r tat euro = .innerhalbGrenze ↔ euro ≤ 7300) := by
  intro r hr tat euro h
  have alle7 : ∀ x ∈ alle, x.hoechstbetragEuro = .wert 7300 := by decide
  simp only [pruefeGeldstrafe, h, alle7 r hr]
  by_cases he : euro ≤ 7300 <;> simp [he]

/-- **Ersatzfreiheitsstrafe, Erwachsene:** Das Höchstmaß ist in Niederösterreich 21 Tage, in den anderen sechs Ländern
14 Tage (Reihenfolge wie `alle`). -/
theorem ersatzHoechstTage_alle : alle.map ersatzHoechstTage = [14, 21, 14, 14, 14, 14, 14] := by
  decide

/-- Im Rahmen ist für Erwachsene genau jede Dauer bis zum Höchstmaß. -/
theorem ersatzfreiheit_iff (r : Strafparagraph) (tat : Datum) (tage : Nat) (h : tat.lt r.inkraft = false) :
    pruefeErsatzfreiheit r tat .erwachsen tage = .innerhalbGrenze ↔ tage ≤ ersatzHoechstTage r := by
  unfold pruefeErsatzfreiheit
  by_cases ht : tage ≤ ersatzHoechstTage r <;> simp [h, ht]

/-- Ab 16 und unter 18 sind mehr als 14 Tage in jedem Land zu viel, auch in Niederösterreich (§ 58 Abs 2 VStG). -/
theorem ersatzfreiheit_jugendlich (r : Strafparagraph) (tat : Datum) (tage : Nat) (h : tat.lt r.inkraft = false)
    (ht : 14 < tage) : pruefeErsatzfreiheit r tat .ab16 tage = .ueberschritten := by
  unfold pruefeErsatzfreiheit
  have : ¬ tage ≤ Nat.min 14 (ersatzHoechstTage r) := fun hh => by
    have := Nat.le_trans hh (Nat.min_le_left _ _); omega
  simp [h, this]

/-- Anwendung: eine 16-Jährige Person in Niederösterreich, 15 Tage; eine erwachsene Person, 21 und 22 Tage. -/
example : pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand .ab16 15 = .ueberschritten ∧
    pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand .erwachsen 21 = .innerhalbGrenze ∧
    pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand .erwachsen 22 = .ueberschritten ∧
    pruefeErsatzfreiheit KTZG.strafparagraph fassungsstand .unter16 1 = .nichtGeregelt := by
  decide

/-- **Versuch:** Er unterliegt der Strafe genau dann, wenn das Land Salzburg, Vorarlberg oder Wien ist (dort erklärt
der Paragraph ihn für strafbar) und die Voraussetzungen des § 8 VStG vorliegen. -/
theorem versuch_erfasst_iff : ∀ r ∈ alle, ∀ (tat : Datum) (v a f : Bool), tat.lt r.inkraft = false →
    (versuchErfasst r tat v a f = some true ↔
      r.gesetz ∈ ["Sbg. TZG 2021", "Vlbg. TZG", "Wr. TZG 2021"] ∧ v = true ∧ a = true ∧ f = false) := by
  intro r hr tat v a f h
  simp only [alle, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    unfold versuchErfasst <;> rw [h] <;> cases v <;> cases a <;> cases f <;>
    simp [KTZG.strafparagraph, NOeTZG.strafparagraph, OoeTZG.strafparagraph,
      SlbgTZG.strafparagraph, TirTZG.strafparagraph, VlbgTZG.strafparagraph, WrTZG.strafparagraph]

/-- Anwendung: Kärnten nein, Wien ja, mit Rücktritt nein. -/
example : versuchErfasst KTZG.strafparagraph fassungsstand true true false = some false ∧
    versuchErfasst WrTZG.strafparagraph fassungsstand true true false = some true ∧
    versuchErfasst WrTZG.strafparagraph fassungsstand true true true = some false := by
  decide

/-- Der Verfall steht in Kärnten und Tirol; nur in Tirol erfasst er auch rechtmäßig verwendeten Samen mit Erbfehlern. -/
theorem verfall_erbfehler :
    alle.map (fun r => pruefeVerfall r fassungsstand .samen false true) =
      [.nichtErfasst, .nichtVorgesehen, .nichtVorgesehen, .nichtVorgesehen, .imErmessen, .nichtVorgesehen,
        .nichtVorgesehen] := by
  decide

/-- Rechtmäßig verwendete Eizellen und andere Gegenstände sind nicht erfasst; rechtswidrig verwendete Embryonen schon. -/
example : pruefeVerfall TirTZG.strafparagraph fassungsstand .eizelle false true = .nichtErfasst ∧
    pruefeVerfall KTZG.strafparagraph fassungsstand .sonstiges true false = .nichtErfasst ∧
    pruefeVerfall KTZG.strafparagraph fassungsstand .embryo true false = .imErmessen := by
  decide

/-- Die Behörde je Land (Reihenfolge wie `alle`); Salzburg nennt im Strafparagraphen keine. -/
theorem behoerde_alle :
    alle.map (fun r => match r.behoerde with | .wert b => some b | .schweigt _ => none) =
      [some .bezirksverwaltungsbehoerde, some .bezirksverwaltungsbehoerde, some .bezirksverwaltungsbehoerde, none,
        some .bezirksverwaltungsbehoerde, some .bezirkshauptmannschaft, some .magistrat] := by
  decide

/-- Vor dem Beginn der Fassung (Kärnten: 29. Juli 2020) sagt das Modell nichts; am ersten Tag gilt die Grenze. -/
theorem kaernten_fassungsbeginn :
    pruefeGeldstrafe KTZG.strafparagraph { jahr := 2020, monat := 7, tag := 28 } 7300 = .nichtGeregelt ∧
    pruefeGeldstrafe KTZG.strafparagraph { jahr := 2020, monat := 7, tag := 29 } 7300 = .innerhalbGrenze ∧
    entfaelltWegenGericht KTZG.strafparagraph { jahr := 2020, monat := 7, tag := 28 } true = none ∧
    entfaelltWegenGericht KTZG.strafparagraph { jahr := 2020, monat := 7, tag := 29 } true = some true := by
  decide

end AustrianLawLean.Tierzucht
