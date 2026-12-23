import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf der Jurisdiktionsnorm (§ 0 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, Jurisdiktionsnorm (JN, RGBl. Nr. 111/1895, Gesetzesnummer `10001697`):
§ 0 (`NOR30004069`).

Zitate:
* **§ 0 JN (Kopfdokument), Titel:** „Gesetz vom 1. August 1895, über die Ausübung der Gerichtsbarkeit und die Zuständigkeit der
  ordentlichen Gerichte in bürgerlichen Rechtssachen (Jurisdiktionsnorm – JN).“
* **§ 0 JN, Stammfassung:** „StF: RGBl. Nr. 111/1895“.
* **§ 0 JN, Erfassungsstichtag:** „1. Erfassungsstichtag: 1.7.1993“.
* **§ 0 JN, Wirksamkeit:** „2. Die JN ist durch Art. I EGJN (RGBl. Nr. 110/1895) gleichzeitig mit der ZPO am 1.1.1898 in Wirksamkeit
  getreten.“
* **§ 0 JN, Übergangsrecht:** „4. ÜR: § 16, BGBl. Nr. 20/1949; Art. XVII § 2, BGBl. Nr. 135/1983 idF BGBl. Nr. 70/1985“.
* **§ 0 JN, jüngste genannte Novelle:** „BGBl. I Nr. 62/2026“ (Budgetbegleitgesetz 2027-2028).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen, Vermerke und die Liste der Novellen.

## Befunde

* **Die Wirksamkeit liegt nach dem Tag des Gesetzes (`jnKopf_wirksamkeit_nach_beschluss`):** Der Titel nennt den 1. August 1895, der
  Vermerk 2 den 1. 1. 1898.
* **Die jüngste genannte Novelle liegt nach der Stammfassung (`jnKopf_juengste_novelle_nach_stammfassung`).**

**Annahme:** Der Tag des Beschlusses ist dem Titel entnommen, die Wirksamkeit dem Vermerk 2 des Kopfdokuments. Das Übergangsrecht aus
Vermerk 4 rechnen `JN.UebergangZVN1983` und `JN.Uebergangsartikel`.

## Nicht modelliert

* @nicht-modelliert 10001697/p0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten
  Daten; die Fundstellen der einzelnen Novellen und ihre Namen sind nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 JN (Kopf: Stammfassung, Erfassungsstichtag, Wirksamkeit) | `jnKopf_wirksamkeit_nach_beschluss`, `jnKopf_juengste_novelle_nach_stammfassung`

namespace AustrianLawLean.JN.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: RGBl. Nr. 111/1895“): Nummer 111 des Jahres 1895. -/
def stammfassungRgbl : Nat × Nat := (111, 1895)

/-- Tag des Gesetzes laut Titel („Gesetz vom 1. August 1895“). -/
def beschluss : Datum := ⟨1895, 8, 1⟩

/-- In Wirksamkeit getreten am 1. 1. 1898 (Vermerk 2 des Kopfdokuments: Art. I EGJN, RGBl. Nr. 110/1895). -/
def wirksamkeit : Datum := ⟨1898, 1, 1⟩

/-- Erfassungsstichtag (Vermerk 1 des Kopfdokuments: „1.7.1993“). -/
def erfassungsstichtag : Datum := ⟨1993, 7, 1⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 62/2026“): Nummer 62 des Jahres 2026. -/
def juengsteNovelleBgbl : Nat × Nat := (62, 2026)

/-- Befund (§ 0): Die Wirksamkeit liegt nach dem Tag des Gesetzes. -/
theorem jnKopf_wirksamkeit_nach_beschluss : Datum.lt beschluss wirksamkeit = true := by decide

/-- Befund (§ 0): Das Jahr der jüngsten genannten Novelle liegt nach dem Jahr der Stammfassung. -/
theorem jnKopf_juengste_novelle_nach_stammfassung : stammfassungRgbl.2 < juengsteNovelleBgbl.2 := by decide

/-- Die Werte des Kopfes, je einzeln festgehalten. -/
theorem jnKopf_werte :
    beschluss = ⟨1895, 8, 1⟩ ∧ wirksamkeit = ⟨1898, 1, 1⟩ ∧ erfassungsstichtag = ⟨1993, 7, 1⟩ := by decide

/-- Nummer 111 des Jahres 1895, gültige Daten, Beschluss im Jahr der Kundmachung, Novelle 62/2026. -/
theorem jnKopf_beispiel :
    stammfassungRgbl = (111, 1895) ∧ Datum.gueltig beschluss = true ∧ Datum.gueltig wirksamkeit = true ∧
      Datum.gueltig erfassungsstichtag = true ∧ beschluss.jahr = stammfassungRgbl.2 ∧ juengsteNovelleBgbl = (62, 2026) := by decide

end AustrianLawLean.JN.Gesetzeskopf
