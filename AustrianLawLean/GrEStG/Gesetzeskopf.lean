import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Grunderwerbsteuergesetzes 1987 (§ 0 GrEStG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (GrEStG 1987, BGBl. Nr. 309/1987,
Gesetzesnummer `10004531`): § 0 (`NOR30000020`), das Kopfdokument; als Inkrafttreten wird der 17. 7. 1987 angezeigt.

Zitate:
* **§ 0 GrEStG (Kopfdokument), Titel:** „Bundesgesetz vom 2. Juli 1987 betreffend die Erhebung einer Grunderwerbsteuer (Grunderwerbsteuergesetz 1987 – GrEStG 1987)“.
* **§ 0 GrEStG, Stammfassung:** „StF: BGBl. Nr. 309/1987“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Das Kopfdokument ist im RIS nach dem Tag des Beschlusses angezeigt (`grest_inkrafttreten_nach_beschluss`):** Der Titel nennt den
  2. Juli 1987, das Dokument das Inkrafttreten am 17. 7. 1987. Für Erwerbsvorgänge gilt das Gesetz nach § 18 Abs 1 aber schon für solche,
  die nach dem 30. Juni 1987 verwirklicht werden (`GrEStG/Uebergang`).

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 GrEStG (Kopf: Stammfassung, Beschluss, angezeigtes Inkrafttreten) | `grest_inkrafttreten_nach_beschluss`

namespace AustrianLawLean.GrEStG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Tag des Gesetzesbeschlusses laut Titel („Bundesgesetz vom 2. Juli 1987“). -/
def beschluss : Datum := ⟨1987, 7, 2⟩

/-- Im Kopfdokument angezeigtes Inkrafttreten (17. 7. 1987). -/
def inkrafttreten : Datum := ⟨1987, 7, 17⟩

/-- Befund (§ 0): Das angezeigte Inkrafttreten liegt nach dem Tag des Beschlusses. -/
theorem grest_inkrafttreten_nach_beschluss : Datum.lt beschluss inkrafttreten = true := by decide

/-- Die beiden Tage, wie sie im Kopfdokument stehen. -/
theorem grest_kopf_tage : beschluss = ⟨1987, 7, 2⟩ ∧ inkrafttreten = ⟨1987, 7, 17⟩ := by decide

end AustrianLawLean.GrEStG.Gesetzeskopf
