import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Ehegesetzes (§ 0 EheG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, Ehegesetz (EheG, dRGBl. I S 807/1938, Gesetzesnummer `10001871`):
§ 0 (`NOR11001894`, Kopfdokument mit Inkrafttreten 1. 8. 1938).

Zitate:
* **§ 0 EheG (Kopfdokument), Titel:** „Gesetz zur Vereinheitlichung des Rechts der Eheschließung und der Ehescheidung im Lande
  Österreich und im übrigen Reichsgebiet. Vom 6. Juli 1938.“
* **§ 0 EheG, Stammfassung:** „StF: dRGBl. I S 807/1938“.
* **§ 0 EheG, jüngste genannte Novelle:** „BGBl. I Nr. 46/2025“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Das Gesetz trat nach dem Tag seines Titeldatums in Kraft (`ehegKopfInkrafttretenNachBeschluss`):** Der Titel nennt den 6. Juli 1938, der
  Kopf das Inkrafttreten am 1. 8. 1938.
* Der Titelteil „im Lande Österreich und im übrigen Reichsgebiet“ ist nach dem Vermerk „Beachte“ des RIS durch die staatsrechtlichen
  Veränderungen derogiert.

**Annahme:** Das Datum des Inkrafttretens ist aus dem im RIS angezeigten Kopf gelesen.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge. Modelliert sind nur die Daten; die einzelnen Novellen sind nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 EheG (Kopf: Stammfassung, Titeldatum, Inkrafttreten, jüngste Novelle) | `ehegKopfInkrafttretenNachBeschluss`, `ehegKopfNovelleNachStammfassung`, `ehegKopfDaten`

namespace AustrianLawLean.EheG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Jahr der Stammfassung (§ 0, „StF: dRGBl. I S 807/1938“). -/
def stammfassungJahr : Nat := 1938

/-- Titeldatum („Vom 6. Juli 1938“). -/
def beschluss : Datum := ⟨1938, 7, 6⟩

/-- Inkrafttreten laut Kopfdokument. -/
def inkrafttreten : Datum := ⟨1938, 8, 1⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 46/2025“): Nummer und Jahr. -/
def juengsteNovelleBgbl : Nat × Nat := (46, 2025)

/-- Befund (§ 0): Das Inkrafttreten liegt nach dem Titeldatum. -/
theorem ehegKopfInkrafttretenNachBeschluss : Datum.lt beschluss inkrafttreten = true := by decide

/-- Befund (§ 0): Das Jahr der jüngsten genannten Novelle liegt nach dem Jahr der Stammfassung. -/
theorem ehegKopfNovelleNachStammfassung : stammfassungJahr < juengsteNovelleBgbl.2 := by decide

/-- § 0: die Daten des Kopfes: Stammfassung 1938, Titeldatum 6. Juli, Inkrafttreten 1. August, jüngste Novelle BGBl. I Nr. 46/2025. -/
theorem ehegKopfDaten :
    stammfassungJahr = 1938 ∧ beschluss = ⟨1938, 7, 6⟩ ∧ inkrafttreten = ⟨1938, 8, 1⟩ ∧ juengsteNovelleBgbl = (46, 2025) := by decide

end AustrianLawLean.EheG.Gesetzeskopf
