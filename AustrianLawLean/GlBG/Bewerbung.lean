import AustrianLawLean.GlBG.Fristen

/-!
# Gleichbehandlungsgesetz: Klagefrist nach abgelehnter Bewerbung oder Beförderung (§ 15 Abs 1, § 29 Abs 1 GlBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gleichbehandlungsgesetz (GlBG), BGBl. I Nr. 66/2004,
Gesetzesnummer `20003395`: § 15 (`NOR40151377`), § 29 (`NOR40100145`).

Zitate:
* **§ 15 Abs 1 Satz 1 und 2 GlBG:** „Ansprüche nach § 12 Abs. 1 und 5 sind binnen sechs Monaten gerichtlich geltend zu machen. Die Frist zur
  Geltendmachung der Ansprüche nach § 12 Abs. 1 und 5 beginnt mit der Ablehnung der Bewerbung oder Beförderung.“
* **§ 29 Abs 1 Satz 1 und 2 GlBG:** „Ansprüche nach § 26 Abs. 1 und 5 sind binnen sechs Monaten gerichtlich geltend zu machen. Die Frist zur
  Geltendmachung der Ansprüche nach § 26 Abs. 1 und 5 beginnt mit der Ablehnung der Bewerbung oder Beförderung.“
* **§ 15 Abs 2 GlBG:** „Die Einbringung eines Antrages auf Prüfung der Verletzung des Gleichbehandlungsgebotes oder ein amtswegiges Tätigwerden der
  Kommission zur Prüfung der Verletzung des Gleichbehandlungsgebotes bewirken die Hemmung der Fristen zur gerichtlichen Geltendmachung.“
* **§ 15 Abs 3 Satz 2 GlBG:** „Nach der Zustellung steht dem/der Arbeitnehmer/in zur Erhebung der Klage zumindest noch eine Frist von drei Monaten
  offen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz, Rechtssätze zu ‚GlBG §15‘ (5 Treffer) und ‚GlBG §29‘ (2 Treffer), mit Text zu § 15.

* **OGH RS0128508** (`ECLI:AT:OGH0002:2013:RS0128508`): »Den allgemeinen schadenersatzrechtlichen Vorschriften des bürgerlichen Rechts wird durch die Bestimmungen des Gleichbehandlungsgesetzes derogiert. Dies gilt auch für die Klagefristen nach §§ 15 und 29 GlBG, die die allgemeinen Verjährungsvorschriften des ABGB verdrängen.«

## Befunde

* **Befund:** Sechs Monate ab der Ablehnung (`klagefrist_bewerbung_grenze`). Ein Ende an einem freien Tag rückt wie bei Klagefristen im Zivilrecht (Regel als
  Parameter).
* **Befund:** Sechs Monate sind nicht das Ende: Läuft ein Verfahren vor der Kommission, ist das Ende offen; nach dessen Ende bleiben mindestens drei
  Monate (`klagefrist_mit_verfahren`).

## Nicht modelliert

* Die Schlichtung bei Behinderung (§ 15 Abs 4, § 29 Abs 4, § 7k BEinstG) und die Fristen im öffentlichen Dienst (§ 20 B-GlBG, Landesrecht); die
  übrigen Fristen der §§ 15 und 29.
* @nicht-modelliert p15/abs1/satz3: Frist wegen Belästigung, siehe `GlBG.Fristen`.
* @nicht-modelliert p15/abs1/satz4: Verjährung der übrigen Ansprüche, siehe `GlBG.Fristen`.
* @nicht-modelliert p15/abs1a: Anfechtung von Kündigung, Entlassung und Auflösung der Probezeit, siehe `GlBG.Fristen`.
* @nicht-modelliert p15/abs4: Zusammentreffen mit einer Diskriminierung wegen Behinderung.
* @nicht-modelliert p29/abs1/satz3: Frist wegen Belästigung, siehe `GlBG.Fristen`.
* @nicht-modelliert p29/abs1/satz4: Verjährung der übrigen Ansprüche, siehe `GlBG.Fristen`.
* @nicht-modelliert p29/abs1a: Anfechtung von Kündigung, Entlassung und Auflösung der Probezeit, siehe `GlBG.Fristen`.
* @nicht-modelliert p29/abs4: Zusammentreffen mit einer Diskriminierung wegen Behinderung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 29 GlBG (Klagefrist nach abgelehnter Bewerbung) | `klagefrist_bewerbung_grenze`, `klagefrist_mit_verfahren`

namespace AustrianLawLean.GlBG.Bewerbung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (tagNr)

/-- § 15 Abs 1, § 29 Abs 1 GlBG: ‚binnen sechs Monaten‘ gerichtlich geltend zu machen.
    @key 20003395/p15/abs1/satz1, 20003395/p29/abs1/satz1 -/
def klagefristMonate : Nat := 6

/-- § 15 Abs 1 Satz 2, § 29 Abs 1 Satz 2: Die Frist beginnt mit der Ablehnung; letzter Tag der Klage. Ein freier letzter Tag rückt nach der Regel `r`.
    @key 20003395/p15/abs1/satz2, 20003395/p29/abs1/satz2 -/
def klagefristEnde (ablehnung : Datum) (r : Regel := .zivilrecht) (k : Fristkalender := argKalender) : Ende :=
  r.ende k (Datum.plusMonate ablehnung klagefristMonate).toTag

/-- **Befund (Grenze):** Absage am 10. März 2026: Die sechs Monate enden am 10. September 2026 (Donnerstag). Eine Absage am 12. März 2026
    endet rechnerisch am 12. September 2026, einem Samstag, und rückt auf Montag, den 14. September. -/
theorem klagefrist_bewerbung_grenze :
    klagefristEnde ⟨2026, 3, 10⟩ = .am (tagNr 2026 9 10) ∧ klagefristEnde ⟨2026, 3, 12⟩ = .am (tagNr 2026 9 14) := by
  decide +kernel

/-- Stand eines Verfahrens vor der Gleichbehandlungskommission. -/
inductive Verfahren
  | keines
  | anhaengig
  | beendet (antragTag zustellTag : AustrianLawLean.AVG.Fristen.Tag)

/-- § 15 Abs 2 und 3, § 29 Abs 2 und 3: letzter Tag der Klage unter Berücksichtigung des Verfahrens. `none`: Solange es läuft, steht kein Ende
    fest. Die Rechnung der Hemmung ist die Lesart von `GlBG.Fristen.endeMitHemmung`.
    @key 20003395/p15/abs2, 20003395/p15/abs3, 20003395/p29/abs2, 20003395/p29/abs3 -/
def klageEndeMitVerfahren (ablehnung : Datum) (v : Verfahren) (r : Regel := .zivilrecht) (k : Fristkalender := argKalender) : Option Ende :=
  match v with
  | .keines => some (klagefristEnde ablehnung r k)
  | .anhaengig => none
  | .beendet a z => some (AustrianLawLean.GlBG.Fristen.endeMitHemmung r k (.monate klagefristMonate) ablehnung a z)

/-- **Befund:** Absage am 1. März 2027: ohne Verfahren 1. September 2027. Antrag am 1. Juli, Ergebnis zugestellt am 1. September: 1. Dezember 2027.
    Antrag am 31. August, Zustellung am 1. März 2028: Trotz eines einzigen Resttags bleiben drei Monate, bis 1. Juni 2028. -/
theorem klagefrist_mit_verfahren :
    klageEndeMitVerfahren ⟨2027, 3, 1⟩ .keines = some (.am (tagNr 2027 9 1)) ∧
    klageEndeMitVerfahren ⟨2027, 3, 1⟩ .anhaengig = none ∧
    klageEndeMitVerfahren ⟨2027, 3, 1⟩ (.beendet (tagNr 2027 7 1) (tagNr 2027 9 1)) = some (.am (tagNr 2027 12 1)) ∧
    klageEndeMitVerfahren ⟨2027, 3, 1⟩ (.beendet (tagNr 2027 8 31) (tagNr 2028 3 1)) = some (.am (tagNr 2028 6 1)) := by
  decide +kernel

end AustrianLawLean.GlBG.Bewerbung
