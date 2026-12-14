/-!
# Leistungen aus der Impfschadenentschädigung (§ 2 und § 2a ImpfSchG)

Fassung: RIS, Impfschadengesetz (Gesetzesnummer 10010356), Abfrage vom 14. Dezember 2026.
§ 2 (`NOR40065042`), § 2a (`NOR40020001`).

Zitate (wörtlich, Auszüge):
* **§ 2a Abs 1 ImpfSchG:** „Hat die Schädigung Dauerfolgen nicht bewirkt, gebührt eine Entschädigung im Sinne
  des § 2 Abs. 1 lit. a und b nur, wenn durch die Impfung eine schwere Körperverletzung im Sinne des § 84
  Abs. 1 StGB bewirkt worden ist.“
* **§ 2a Abs 2 ImpfSchG:** „Die Entschädigung nach Abs. 1 ist grundsätzlich als einmalige pauschalierte
  Geldleistung im Betrag von 883,56 Euro zu leisten. Dieser Betrag erhöht sich für jeden Tag, an dem beim
  Geschädigten Anstaltsbedürftigkeit gegeben war, um ein Dreißigstel der Pflegezulage der höchsten Stufe.“
* **§ 2a Abs 3 ImpfSchG:** „Eine über den im Abs. 2 genannten Betrag hinausgehende Entschädigung setzt voraus,
  daß der Geschädigte den Pauschalbetrag übersteigende Kosten im Sinne des § 2 Abs. 1 lit. a und b nachweist.“
* **§ 2 Abs 1 lit a ImpfSchG** (Auszug): „Übernahme der Kosten für die Behandlung zur Besserung oder Heilung
  des Impfschadens“ (Ärztliche Hilfe, Arznei- und Heilmittel, Pflege und Behandlung in Krankenanstalten
  und Reisekosten).

Rechtsprechung: keine (siehe `ImpfSchG/Anspruch.lean`).

Keine Rechtsauskunft. Siehe README.

## Befunde

* `heilkostenAnspruch`: Ohne Dauerfolgen gibt es Heilkosten nur bei einer schweren Körperverletzung im Sinne
  des § 84 Abs 1 StGB (`heilkosten_ohne_dauerfolge_nur_schwer`). Die Dauerfolge ist also der Schalter, nicht
  der Betrag.
* `pauschale_mono_tage`: Die Pauschale steigt mit jedem Tag der Anstaltsbedürftigkeit nie ab; ihre Untergrenze ist
  der Grundbetrag des Textes, 883,56 Euro (`pauschale_untergrenze`; zur Geltung des Betrags siehe unten).

## Nicht modelliert

* Der Betrag der Pflegezulage der höchsten Stufe ist ein Parameter (`pflegezulage`, in Cent). Der Betrag 883,56 €
  steht im RIS-Text der Fassung ab 1. Jänner 2002 (`NOR40020001`). Die Betragsanpassungen nach der Kopfzeile des
  Gesetzes (BGBl. II Nr. 419/2022, 402/2023, 364/2024 und 247/2025) sind **nicht geprüft**; ob sie § 2a betreffen,
  ist offen. Bis dahin gilt 883,56 € nur als Wert des Gesetzestextes, nicht als geltender Betrag.
* § 2a Abs 3 (Mehrbetrag bei Nachweis der Kosten): nicht modelliert (kein Feld, keine Berechnung).
* Die Leistungen nach § 2 Abs 1 lit c und d (Heeresversorgung, Renten, Pflegezulage) und die Einschränkungen
  des § 2 Abs 2 sind nicht modelliert.
* Die Steuerfreiheit nach § 6 Abs 1 und die Gebührenbefreiung nach § 6 Abs 2 sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ImpfSchG.Leistungen

/-- § 2a Abs 2 Satz 1 ImpfSchG: 883,56 € in Cent, der Betrag des RIS-Textes (Fassung ab 2002; Geltung der Betragsanpassungen offen). -/
def pauschaleCent : Nat := 88356

/-- § 2a Abs 2 Satz 2 ImpfSchG: Pauschale mit `tage` Tagen Anstaltsbedürftigkeit; je Tag ein Dreißigstel
der Pflegezulage der höchsten Stufe (`pflegezulageCent`, in Cent). Lesart: Bruch in ganzen Cent abgeschnitten. -/
def pauschaleMitAnstalt (tage pflegezulageCent : Nat) : Nat :=
  pauschaleCent + tage * pflegezulageCent / 30

/-- Ohne Anstaltsbedürftigkeit ist es genau die Pauschale. -/
theorem pauschale_ohne_tage (p : Nat) : pauschaleMitAnstalt 0 p = pauschaleCent := by
  simp [pauschaleMitAnstalt]

/-- Die Pauschale liegt nie unter dem Grundbetrag des Gesetzestextes (883,56 €, zur Geltung siehe Dateikopf). -/
theorem pauschale_untergrenze (t p : Nat) : pauschaleCent ≤ pauschaleMitAnstalt t p := by
  unfold pauschaleMitAnstalt; omega

/-- Mehr Tage ergeben nie einen kleineren Betrag. -/
theorem pauschale_mono_tage {t1 t2 : Nat} (p : Nat) (h : t1 ≤ t2) :
    pauschaleMitAnstalt t1 p ≤ pauschaleMitAnstalt t2 p := by
  unfold pauschaleMitAnstalt
  apply Nat.add_le_add_left
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_right _ h

/-- Beispiel: 30 Tage bei einer Pflegezulage von 300 € ergeben genau 30 Dreißigstel, also 300 €
mehr (Rest 0): 883,56 € + 300 € = 1 183,56 €. -/
example : pauschaleMitAnstalt 30 30000 = 118356 := by decide

/-- Beispiel: ein Tag bei einer Pflegezulage von 300 € ist 10 €, also 893,56 €. -/
example : pauschaleMitAnstalt 1 30000 = 89356 := by decide

/-- Heilkosten (§ 2a Abs 1): mit Dauerfolgen immer, ohne Dauerfolgen nur bei schwerer Körperverletzung
im Sinne des § 84 Abs 1 StGB. -/
def heilkostenAnspruch (dauerfolgen schwereKoerperverletzung : Bool) : Bool :=
  dauerfolgen || schwereKoerperverletzung

theorem heilkosten_ohne_dauerfolge_nur_schwer :
    heilkostenAnspruch false false = false ∧ heilkostenAnspruch false true = true := by
  decide

theorem heilkosten_mit_dauerfolge :
    heilkostenAnspruch true false = true := by
  decide

end AustrianLawLean.ImpfSchG.Leistungen
