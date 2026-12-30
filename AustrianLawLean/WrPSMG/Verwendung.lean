import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Pflanzenschutzmittelgesetz: Wer darf verwenden, und wo (§ 4 Abs 1 und 2, § 6a Abs 2 und 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Wiener Pflanzenschutzmittelgesetz (Gesetzesnummer `20000418`). Dokumentnummern der geltenden
Fassung: § 2 (`LWI40017155`), § 4 (`LWI40017156`), § 6a (`LWI40017159`) (alle in Kraft seit 14. Dezember 2024). Die frühere Fassung (2014/2015) ist
nicht modelliert.

Zitate (wörtlich, geltende Fassung):
* **§ 4 Abs 1:** „Pflanzenschutzmittel dürfen nur von einer beruflichen Verwenderin bzw. einem beruflichen Verwender verwendet werden,
  es sei denn, die Zulassung (§ 3 Abs. 1) und die Indikation des betreffenden Pflanzenschutzmittels sehen anderes vor.“
* **§ 2 Abs 10 (Satz 2):** „Diesen gleichzuhalten sind jene Personen, die auf Grund der gemäß §§ 9b, 9c und 9d erfolgreich absolvierten
  Aus-, Fort- und Weiterbildungen über die gleiche Qualifikation wie eine berufliche Verwenderin bzw. ein beruflicher Verwender … verfügen.“
* **§ 4 Abs 2:** „Ein beruflicher Verwender bzw. eine berufliche Verwenderin darf nur tätig werden, sofern eine entsprechende
  Ausbildung (§ 9b) bzw. Fortbildung (§ 9c) sowie sobald erforderlich auch eine entsprechende Weiterbildung (§ 9d) absolviert wurden
  und diese durch eine Ausbildungsbescheinigung (§ 9e) nachgewiesen werden.“
* **§ 6a Abs 2:** „Im Landesgebiet von Wien, mit Ausnahme jener Flächen, die für die landwirtschaftliche Produktion genutzt werden
  oder die im Sinne des Forstgesetzes 1975 Waldflächen sind, dürfen neben den zugelassenen Grundstoffen (§ 5 Abs. 1) ausschließlich
  jene zugelassenen Pflanzenschutzmittel verwendet werden, die entweder als Pflanzenschutzmittel mit geringem Risiko (§ 2 Abs. 2) gelten
  oder für die Verwendung in der ökologischen/biologischen Produktion (§ 2 Abs. 3) geeignet sind.“
* **§ 6a Abs 3 (Anfang):** „Abweichend von Abs. 2 dürfen auch zugelassene, chemisch-synthetische Pflanzenschutzmittel zur Erfüllung von
  EU-rechtlichen Vorschriften, internationalen Abkommen, Anordnungen nach dem Wiener Pflanzenschutzgesetz oder der darauf beruhenden
  Rechtsakte der Behörden sowie auf den nachfolgend angeführten Flächen eingesetzt werden:“ (Z 1 bis 6)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

In Kraft seit 14. Dezember 2024 (§ 4 und § 6a, Fassungen oben). Für § 6a Abs 2 gilt aber die Übergangsregel des § 12 Abs 3: chemisch-synthetische Mittel, die vor dem 14. 12. 2024 erworben wurden, durften bis 31. 12. 2025 verwendet werden. Ob ein Mittel so erworben wurde, sagt der Fall nicht; deshalb gibt `zulaessigAm` für jeden Stichtag vor dem 1. 1. 2026 `none` aus.

## Rechtsprechung

Abgefragt im RIS (Titel „Wiener Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh): keine Entscheidung mit diesem Gesetz als
Fundstelle. Der Begriff „Waldfläche“ nach dem Forstgesetz 1975 ist hier eine Eingabe, nicht aus einer Entscheidung übernommen.

## Lesarten

* **Die Ausnahme in § 6a Abs 3, Z 3 (Sportflächen)** verlangt, dass die Fläche „nicht überwiegend der Nutzung durch Kinder und
  Jugendliche bis 14 Jahren“ dient. Das Modell nimmt das als Eingabe (`sportUeberwiegendKinder`). Wie „überwiegend“ zu messen ist,
  sagt das Gesetz nicht.
* **Die Ausnahmen des Abs 3 sind verschieden (Gesetzeswortlaut, Abs 3):** Die Anordnungen und EU-Vorschriften gelten ohne Fläche;
  die Z 1 bis 6 nennen Flächen. Das Modell führt alle als eine Ausnahme und benennt die Art.
* **Übergangsregel des § 12 Abs 3** (Mittel vor dem 14. 12. 2024 erworben, verwendbar bis 31. 12. 2025): ein Ergebnis gilt nur ab dem 1. 1. 2026; die Erwerbsfrage ist nicht im Modell.
* **Keine Zulassung im Modell:** Dass ein Mittel zugelassen ist (§ 3, § 5 Abs 1), wird vorausgesetzt.

## Befunde

* **Nicht berufliche Verwendung braucht die Zulassung (`nichtBeruflich_ohne_zulassung_nein`):** Abs 1 verlangt berufliche Verwender,
  es sei denn Zulassung und Indikation sehen anderes vor. Dann steht Abs 1 nicht entgegen. Wer eine Ausbildungsbescheinigung hat, ist
  nach § 2 Abs 10 Satz 2 einem beruflichen Verwender gleichgehalten und fällt unter die berufliche Regel (`personSteht`).
* **Berufliche Verwendung braucht die Bescheinigung (`wrpsmg_beruflich_ohne_bescheinigung_nein`):** Abs 2 nennt die Ausbildungsbescheinigung als
  notwendige Bedingung für das Tätigwerden.
* **Landwirtschaftliche und Waldflächen sind aus Abs 2 ausgenommen (`landwirtschaft_frei`):** Dort gilt die Beschränkung auf risikoarme
  und biologische Mittel nicht. Das sagt aber nichts über § 6a Abs 1 und 4 (Integrierter Pflanzenschutz); die bleiben nicht modelliert.
* **Im übrigen Stadtgebiet nur risikoarme oder biologische Mittel (`stadt_nur_risikoarm`):** Ohne Ausnahme nach Abs 3 ist ein anderes
  Mittel verboten.

## Nicht modelliert

* **§ 4 Abs 3 und 4** (Mitführen und Vorweisen, Lichtbildausweis): nicht hier; die Strafe für das Fehlen des
  Lichtbildausweises steht in `WrPSMG.Strafen` (Z 2 lit d).
* **Die Ausbildung selbst** (§ 9b bis § 9e): nicht modelliert; der Besitz der Bescheinigung ist Eingabe.
* **§ 12 Abs 3** (Übergang, siehe Lesarten).
* **§ 6a Abs 1 und 4** (guter Pflanzenschutzpraxis, Vorsorgeprinzip, Integrierter Pflanzenschutz): nicht modelliert.
* **Feststellung durch den Magistrat** (§ 6a Abs 3, „Im Zweifel … mit Bescheid“): ein Verfahren, nicht modelliert.
* **Aufzeichnungen** (§ 5 Abs 2): in der Strafe als Z 2 lit a benannt, nicht hier.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p4/abs3: In diesem Paket nicht aufgenommen: Mitführen und Vorweisen der Bescheinigung und des Lichtbildausweises.
* @nicht-modelliert p4/abs4: In diesem Paket nicht aufgenommen: Mitführen und Vorweisen der Bescheinigung und des Lichtbildausweises.
* @nicht-modelliert p6a/abs1: In diesem Paket nicht aufgenommen: allgemeine Grundsätze der sachgerechten Verwendung und des integrierten Pflanzenschutzes (Wertungen ohne Zahl).
* @nicht-modelliert p6a/abs4: In diesem Paket nicht aufgenommen: allgemeine Grundsätze der sachgerechten Verwendung und des integrierten Pflanzenschutzes (Wertungen ohne Zahl).

-/

-- Modultabelle: § 4 Abs 1 und 2, § 6a Abs 2 und 3 Wr. PflSchMG (berufliche Verwendung, Flächen, risikoarme Mittel) | `landwirtschaft_frei`, `stadt_nur_risikoarm`

namespace AustrianLawLean.WrPSMG.Verwendung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Flächen nach § 6a Abs 2: landwirtschaftlich genutzt, Waldfläche nach dem Forstgesetz 1975, oder andere Fläche. -/
inductive Flaeche where
  | landwirtschaft
  | wald
  | sonstige
  deriving DecidableEq, Repr

/-- Die Ausnahmen des § 6a Abs 3: Anordnungen, internationale Abkommen und EU-Vorschriften, und die Flächen Z 1 bis 6. -/
inductive Ausnahme where
  /-- EU-Vorschriften, internationale Abkommen und behördliche Anordnungen. -/
  | behoerdlich
  | forschung
  | gleisOderFlugfeld
  | sport
  | nationaleSicherheit
  | denkmalGarten
  | abfallAbdeckung
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Falls der Pflanzenschutzmittel-Verwendung in Wien. Jedes Feld ist Pflicht. Die Regel gilt für
    Pflanzenschutzmittel; die zugelassenen Grundstoffe (§ 5 Abs 1, „neben den zugelassenen Grundstoffen“) sind nicht Gegenstand
    dieses Falls und werden hier nicht geprüft. -/
structure Fall where
  /-- Tatsache: Art der Fläche (§ 6a Abs 2). -/
  flaeche : Flaeche
  /-- Tatsache: das Mittel gilt als Pflanzenschutzmittel mit geringem Risiko (§ 2 Abs 2). -/
  geringesRisiko : Bool
  /-- Tatsache: das Mittel ist für die ökologische/biologische Produktion geeignet (§ 2 Abs 3). -/
  biologisch : Bool
  /-- Tatsache: welche Ausnahme des § 6a Abs 3 zutrifft, sonst `none`. -/
  ausnahme : Option Ausnahme
  /-- Tatsache: die Fläche dient überwiegend der Nutzung durch Kinder und Jugendliche bis 14 Jahren (§ 6a Abs 3 Z 3). -/
  sportUeberwiegendKinder : Bool

/-- Eine Ausnahme nach § 6a Abs 3 gilt; bei Sportflächen nur, wenn die Fläche nicht überwiegend von Kindern genutzt wird. -/
def ausnahmeGilt (f : Fall) : Bool :=
  match f.ausnahme with
  | none => false
  | some .sport => !f.sportUeberwiegendKinder
  | some _ => true

/-- Ob § 6a Abs 2 und 3 der Verwendung nicht entgegenstehen.

@key p6a/abs2
@key p6a/abs3 -/
def flaecheZulaessig (f : Fall) : Wertung :=
  if f.flaeche = .landwirtschaft ∨ f.flaeche = .wald then .ja
  else if f.geringesRisiko = true ∨ f.biologisch = true then .ja
  else if ausnahmeGilt f = true then .ja
  else .nein

/-- Ob § 4 Abs 1 und 2 einer Person das Verwenden nicht untersagt. -/
structure Person where
  /-- Tatsache: berufliche Verwenderin bzw. beruflicher Verwender. -/
  beruflich : Bool
  /-- Tatsache: die Zulassung und Indikation sehen die Verwendung durch Nichtberufliche vor (§ 4 Abs 1). -/
  zulassungSiehtVor : Bool
  /-- Tatsache: gültige Ausbildungsbescheinigung (§ 4 Abs 2, § 9e). -/
  bescheinigung : Bool

/-- Ob § 4 Abs 1 und 2 dem Verwenden nicht entgegenstehen. Wer eine Bescheinigung hat, ist gleichgehalten (§ 2 Abs 10 Satz 2).

@key p4/abs1
@key p4/abs2 -/
def personSteht (p : Person) : Wertung :=
  if p.bescheinigung = true then .ja
  else if p.beruflich = true then .nein
  else if p.zulassungSiehtVor = true then .ja
  else .nein

/-- Die Regeln am Tag `stichtag`. Vor dem 1. 1. 2026 ist nichts modelliert (`none`), wegen der Übergangsregel des § 12 Abs 3. -/
def zulaessigAm (stichtag : Datum) (f : Fall) : Option Wertung :=
  if Datum.le ⟨2026, 1, 1⟩ stichtag then some (flaecheZulaessig f) else none

/-- Nicht beruflich, ohne Bescheinigung und ohne Zulassung für die Verwendung durch Nichtberufliche: nein. -/
theorem nichtBeruflich_ohne_zulassung_nein (p : Person) (hb : p.beruflich = false) (hs : p.bescheinigung = false)
    (hz : p.zulassungSiehtVor = false) :
    personSteht p = .nein := by
  simp [personSteht, hb, hs, hz]

/-- Beruflich ohne Bescheinigung ist nicht ja. -/
theorem wrpsmg_beruflich_ohne_bescheinigung_nein (p : Person) (hb : p.beruflich = true) (hs : p.bescheinigung = false) :
    personSteht p = .nein := by
  simp [personSteht, hb, hs]

/-- Landwirtschaftliche und Waldflächen sind aus § 6a Abs 2 ausgenommen. -/
theorem landwirtschaft_frei (f : Fall) (h : f.flaeche = .landwirtschaft ∨ f.flaeche = .wald) :
    flaecheZulaessig f = .ja := by
  rcases h with h | h <;> simp [flaecheZulaessig, h]

/-- Im übrigen Stadtgebiet ohne risikoarmes oder biologisches Mittel und ohne Ausnahme ist die Verwendung nicht zulässig. -/
theorem stadt_nur_risikoarm (f : Fall) (h : f.flaeche = .sonstige) (hr : f.geringesRisiko = false)
    (hbio : f.biologisch = false) (ha : f.ausnahme = none) :
    flaecheZulaessig f = .nein := by
  simp [flaecheZulaessig, ausnahmeGilt, h, hr, hbio, ha]

/-- Beispiel: Sportfläche, die überwiegend Kindern dient: die Sportausnahme gilt nicht; Stadtgebiet, chemisch-synthetisch: nein. -/
example : flaecheZulaessig ⟨.sonstige, false, false, some .sport, true⟩ = .nein := rfl

/-- Beispiel: dieselbe Sportfläche ohne überwiegende Kindernutzung: ja. -/
example : flaecheZulaessig ⟨.sonstige, false, false, some .sport, false⟩ = .ja := rfl

/-- Beispiel: Landwirtschaft mit chemisch-synthetischem Mittel: ja. -/
example : flaecheZulaessig ⟨.landwirtschaft, false, false, none, false⟩ = .ja := rfl

/-- Beispiel: Stadtgarten mit biologischem Mittel: ja. -/
example : flaecheZulaessig ⟨.sonstige, false, true, none, false⟩ = .ja := rfl

/-- Beispiel: Berufliche Person mit Bescheinigung: ja. -/
example : personSteht ⟨true, false, true⟩ = .ja := rfl

/-- Beispiel: am 30. 12. 2026 gilt die Regel; vor dem 1. 1. 2026 gibt es keine Antwort (siehe Kopf). -/
example : zulaessigAm ⟨2026, 12, 30⟩ ⟨.sonstige, true, false, none, false⟩ = some .ja := by decide

/-- Beispiel: Grenztag: am 31. 12. 2025 noch keine Antwort, am 1. 1. 2026 die Regel. -/
example : zulaessigAm ⟨2025, 12, 31⟩ ⟨.sonstige, true, false, none, false⟩ = none ∧
    zulaessigAm ⟨2026, 1, 1⟩ ⟨.sonstige, true, false, none, false⟩ = some .ja := by decide

end AustrianLawLean.WrPSMG.Verwendung
