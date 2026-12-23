import AustrianLawLean.AussStrG.AbhandlungUnterbleiben
import AustrianLawLean.AussStrG.ZahlungsStatt
import AustrianLawLean.AussStrG.Inventar
import AustrianLawLean.AussStrG.Einantwortung

/-!
# Gesamtausgang der Abhandlung

Ein Gesamtmodell, ob die Abhandlung unterbleibt, die Aktiven an Zahlungs statt überlassen werden oder eingeantwortet wird. Jeder Teil rechnet in seinem eigenen Modul:
`AbhandlungUnterbleiben` (§ 153), `ZahlungsStatt` (§§ 154, 155), `Inventar` (§§ 165 bis 170) und `Einantwortung` (§§ 176 bis 180, mit § 177 als Schlussprüfung). Die übrigen
Teile der §§ 143 bis 185 stehen in `Todesfallverfahren`, `Nachlasssicherung`, `Erbantrittsverfahren`, `Erbrechtsfeststellung`, `VertretungVerlassenschaft`,
`Erbteilungsuebereinkommen` und `NachEinantwortung`.

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`). Gilt ab: §§ 153 und 154 nach den Modulen, aus denen der
Gesamtausgang rechnet (Todesfälle ab 2005); § 177 nach `Einantwortung`.

Zitate:
* **§ 177 AußStrG:** „Stehen die Erben und ihre Quoten fest und ist die Erfüllung der übrigen
  Voraussetzungen nachgewiesen, so hat das Gericht den Erben die Verlassenschaft einzuantworten
  (§ 797 ABGB).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Der Gesamtausgang antwortet offen**, wenn eine Voraussetzung der Einantwortung offen ist (§ 177 nach `einantwortung177`).
* **Eintragungen schließen das Unterbleiben aus** (Lesart von § 153 Abs 1, `AbhandlungUnterbleiben.unterbleiben153`): Dann läuft das Verfahren weiter.

**Annahmen:** Beträge in Cent (5 000 Euro = 500 000 Cent). Die Reihenfolge der Ausgänge in `ausgang` (Unterbleiben vor Überlassung vor Einantwortung) ist eine Modellentscheidung, das Gesetz ordnet die Fälle nicht.
Ohne Angaben zur Einantwortung läuft das Verfahren.

## Nicht modelliert

* Die Rechtsmittel, die Kosten des Verfahrens und die Gebühren des Gerichtskommissärs; Bewertung der Aktiven.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 153, 154, 177 AußStrG (Gesamtausgang der Abhandlung) | `ausgang_alle_ausgaenge`, `ausstr_inventar_vor_einantwortung`

namespace AustrianLawLean.AussStrG.Verlassenschaftsverfahren

open ABGB
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AussStrG.AbhandlungUnterbleiben (unterbleiben153)
open AustrianLawLean.AussStrG.ZahlungsStatt (ueberlassung154)
open AustrianLawLean.AussStrG.Einantwortung (Einantwortungslage einantwortung177 musterLage)

/-! ## Ausgang des Verfahrens (Modell) -/

/-- Ausgang des Verfahrens. -/
inductive Ausgang where
  | abhandlungUnterbleibt
  | ueberlassungAnZahlungsStatt
  | einantwortung
  | verfahrenLaeuft
  /-- Offen, weil eine Voraussetzung der Einantwortung offen ist (§ 177). -/
  | offen
  deriving DecidableEq, Repr

/-- Lage der Verlassenschaft. -/
structure Lage where
  /-- Todestag: bestimmt die Fassung der §§ 153 und 154. -/
  todestag : Datum
  aktiven : Nat
  /-- Sind Eintragungen in die öffentlichen Bücher erforderlich (etwa eine Liegenschaft)? -/
  eintragungNoetig : Bool
  passiven : Nat := 0
  oesterreichischesRecht : Bool := true
  vonGesetzesWegen : Bool := false
  /-- Antrag auf Fortsetzung von jemandem, der dazu berechtigt ist (OGH 2 Ob 21/26s, `unterbleiben153`). -/
  fortsetzungsantrag : Bool := false
  glaeubigerantrag : Bool := false
  unbedingteErbantritt : Bool := false
  antragErblos : Bool := false
  insolvenz : Bool := false
  /-- Die Lage vor der Einantwortung (`none`: noch nicht erhoben). -/
  einantwortung : Option Einantwortungslage
  deriving DecidableEq, Repr

/-- Modell: Unterbleiben (§ 153 Abs 1, `unterbleiben153`), sonst Überlassung (§ 154, `ueberlassung154`), sonst Einantwortung (§ 177, `einantwortung177`), sonst läuft das Verfahren weiter. Die Reihenfolge ist
    Modellentscheidung. Ohne Ergebnis für Todesfälle vor 2005. -/
def ausgang (l : Lage) : Option Ausgang :=
  match unterbleiben153 l.todestag l.aktiven l.vonGesetzesWegen l.eintragungNoetig l.fortsetzungsantrag with
  | none => none
  | some .ja => some .abhandlungUnterbleibt
  | some _ =>
    some (if ueberlassung154 l.todestag l.glaeubigerantrag l.aktiven l.passiven l.unbedingteErbantritt l.antragErblos l.oesterreichischesRecht l.insolvenz = some .besteht then
        .ueberlassungAnZahlungsStatt
      else match l.einantwortung with
        | none => .verfahrenLaeuft
        | some e => match einantwortung177 e with
          | .ja => .einantwortung
          | .nein => .verfahrenLaeuft
          | .offen => .offen)

/-! ## Sätze -/

/-- Alle Ausgänge des Verfahrens kommen vor: kleiner Nachlass (Unterbleiben), mit Liegenschaft auch unter der Grenze kein Unterbleiben, überschuldet auf Gläubigerantrag (Überlassung), werthaltig und reif (Einantwortung),
    werthaltig und nicht reif oder ohne Angaben (läuft), Voraussetzung der Einantwortung offen, Todesfall vor 2005 ohne Antwort. -/
theorem ausgang_alle_ausgaenge :
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 480000, eintragungNoetig := false, einantwortung := none } = some .abhandlungUnterbleibt ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 480000, eintragungNoetig := true, einantwortung := none } = some .verfahrenLaeuft ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false, passiven := 5000000, glaeubigerantrag := true, einantwortung := none } = some .ueberlassungAnZahlungsStatt ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false, einantwortung := some musterLage } = some .einantwortung ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false, einantwortung := none } = some .verfahrenLaeuft ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false, einantwortung := some { musterLage with erbenUndQuotenStehenFest := false } } = some .verfahrenLaeuft ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false, einantwortung := some { musterLage with uebrigeVoraussetzungen := .offen } } = some .offen ∧
    ausgang { todestag := ⟨2004, 12, 31⟩, aktiven := 2000000, eintragungNoetig := false, einantwortung := none } = none := by
  decide

/-- Der Ausgang bei werthaltigem Nachlass, wenn die Inventarfrage aus den Anlässen des § 165 gerechnet wird. -/
private def ausgangNachAnlass (anlass : Inventar.Anlass165) (errichtet : Bool) : Option Ausgang :=
  let inventar := ((Inventar.umfang165 ⟨2026, 1, 1⟩ anlass).map Inventar.inventarErforderlich).getD .offen
  ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false,
            einantwortung := some { musterLage with inventarErforderlich := inventar, inventarErrichtetUndZugestellt := errichtet } }

/-- **§§ 165, 177:** Eine bedingte Erbantrittserklärung verlangt ein Inventar, ohne errichtetes und zugestelltes Inventar gibt es keine Einantwortung; ohne Anlass braucht es
    keines; ist offen, ob der Nachlass erblos zufallen könnte, ist der Ausgang offen. -/
theorem ausstr_inventar_vor_einantwortung :
    ausgangNachAnlass { Inventar.musterAnlass with bedingteErklaerung := true } false = some .verfahrenLaeuft ∧
    ausgangNachAnlass { Inventar.musterAnlass with bedingteErklaerung := true } true = some .einantwortung ∧
    ausgangNachAnlass Inventar.musterAnlass false = some .einantwortung ∧
    ausgangNachAnlass { Inventar.musterAnlass with koennteErblosZufallen := .offen } false = some .offen := by
  decide

end AustrianLawLean.AussStrG.Verlassenschaftsverfahren
