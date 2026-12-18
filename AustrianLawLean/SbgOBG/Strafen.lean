/-!
# Salzburger Ortsbildschutzgesetz 1999: Strafbestimmungen (§ 37)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000004, Abruf am 16. Dezember 2026; § 37 mit der
Dokumentnummer `LSB40009893`.

Zitat § 37 Abs 1 (Auszug, wörtlich): „Eine Verwaltungsübertretung begeht, wer 1. Ankündigungen entgegen
den §§ 4, 5 und 9 anbringt oder ändert oder Ankündigungen nach Ablauf der Berechtigungsdauer nicht
entfernt; 2. Ankündigungsanlagen entgegen den §§ 6 Abs. 1 und 9 errichtet oder ändert … 3. eine
Antennentragmastenanlage entgegen § 10 Abs. 1 errichtet oder ändert; 4. Bauten oder Bauteile entgegen § 12
Abs. 2 oder § 31 Abs. 1 beseitigt oder ändert, wenn nicht eine Verwaltungsübertretung nach dem
Baupolizeigesetz vorliegt; 5. Umgestaltungen entgegen § 15 Abs. 1 oder § 34 Abs. 1 vornimmt oder zulässt;
6. die Ortsbildbesichtigung (§ 16 Abs. 2), … behindert; 7. den auf Grund dieses Gesetzes ergangenen
Bescheiden oder behördlichen Anordnungen zuwiderhandelt.“

Zitat § 37 Abs 2 (Auszug, wörtlich): „… 1. in den Fällen des Abs. 1 Z 1 und 6 mit Geldstrafe bis 5.000 €
und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche; 2. in den Fällen des
Abs. 1 Z 2 und 7 mit Geldstrafe bis 10.000 € und für den Fall der Uneinbringlichkeit mit
Ersatzfreiheitsstrafe bis zu zwei Wochen; 3. in den Fällen des Abs. 1 Z 3, 4 und 5 mit Geldstrafe bis
25.000 € und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu fünf Wochen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Modell:** Jeder der sieben Verstöße hat eine Geldstrafe und eine Ersatzfreiheitsstrafe, beide nach der
Gruppe in Abs 2. Die Höchstgrenzen sind Obergrenzen: das Gesetz verlangt, dass die Behörde die Strafe nach
der Schwere bemisst; das Modell rechnet keine konkrete Strafe aus (Lesart: „bis zu“ = Höchstgrenze).
Abs 3 (der strafbare Tatbestand endet erst mit der Beseitigung des rechtswidrigen Zustandes) und Abs 4
(Verfall) sind nicht modelliert.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Ortsbild" --gericht Vwgh` und `--gericht Lvwg` (je 0 Treffer). Keine Rechtssätze
zitiert.

## Befunde

* **Die Ersatzfreiheitsstrafe ist monoton in der Geldstrafe (`ersatz_monoton`):** Die drei Gruppen des
  Abs 2 haben zugleich steigende Geldstrafen (5 000, 10 000, 25 000 Euro) und steigende Ersatzfreiheitsstrafen
  (eine, zwei, fünf Wochen).
* **Die Obergrenze der Ersatzfreiheitsstrafe liegt bei fünf Wochen (`ersatz_hoechstens_fuenf`).**
* **Für jeden Verstoß liegt die Höchstgrenze der Ersatzfreiheitsstrafe bei mindestens einer Woche (`ersatz_hoechstgrenze_mindestens_eine`).** Das Gesetz sagt „bis zu“: Gemeint ist das Höchstmaß, kein Mindestmaß.
* **Konkurrenz nicht modelliert:** Ein Verstoß gegen einen Bescheid (Z 7) kann mit einem Verstoß nach Z 1 bis 5
  zusammentreffen (etwa eine Ankündigung, die durch Bescheid zu entfernen ist). Das Gesetz regelt das nicht; die
  Aussagen gelten für den Einzeltatbestand.

## Nicht modelliert

* Die Subsidiarität in Abs 1 Z 4 („wenn nicht eine Verwaltungsübertretung nach dem Baupolizeigesetz vorliegt“).
* Abs 1 Z 1 bis 5: die Tatbestände werden benannt, nicht geprüft (Ankündigungen, Antennen, Umgestaltung).
* Abs 3 und 4 (Dauer des Tatbestands, Verfall der Ankündigungen).
* Abs 2 Satz 2 (Erschwerungsgrund: verschuldete, nicht mehr vollständig behebbare Beeinträchtigung des Ortsbildes).
  Die Obergrenzen gelten also auch ohne diesen Grund; die Bemessung im Einzelfall ist nicht modelliert.
-/

-- Modultabelle: § 37 Abs 1 und 2 OSchG (Salzburg) | `ersatz_monoton`, `ersatz_hoechstens_fuenf`, `geldstrafe_gruppen_geordnet`

namespace AustrianLawLean.SbgOBG.Strafen

/-- Die sieben Verstöße des § 37 Abs 1 Z 1 bis 7. -/
inductive Verstoss where
  /-- Z 1: Ankündigungen entgegen §§ 4, 5, 9 anbringen oder ändern, oder nach Ablauf nicht entfernen. -/
  | ankuendigung
  /-- Z 2: Ankündigungsanlagen entgegen §§ 6 Abs 1, 9 errichten oder ändern, oder nicht entfernen. -/
  | ankuendigungsanlage
  /-- Z 3: Antennentragmastenanlage entgegen § 10 Abs 1 errichten oder ändern. -/
  | antennentragmast
  /-- Z 4: Bauten oder Bauteile entgegen § 12 Abs 2 oder § 31 Abs 1 beseitigen oder ändern (ohne Baupolizei-Übertretung). -/
  | bauteilBeseitigt
  /-- Z 5: Umgestaltung entgegen § 15 Abs 1 oder § 34 Abs 1 vornehmen oder zulassen. -/
  | umgestaltung
  /-- Z 6: Ortsbildbesichtigung, Evidenz des Baubestandes oder Besichtigung von Liegenschaften behindern. -/
  | behinderung
  /-- Z 7: Bescheiden oder behördlichen Anordnungen nach diesem Gesetz zuwiderhandeln. -/
  | bescheidZuwider
  deriving DecidableEq, Repr

/-- Geldstrafe in Euro, Obergrenze nach § 37 Abs 2 (Z 1 und 6: 5 000; Z 2 und 7: 10 000; Z 3, 4, 5: 25 000). -/
def geldstrafeBis : Verstoss → Nat
  | .ankuendigung => 5000
  | .behinderung => 5000
  | .ankuendigungsanlage => 10000
  | .bescheidZuwider => 10000
  | .antennentragmast => 25000
  | .bauteilBeseitigt => 25000
  | .umgestaltung => 25000

/-- Höchstmaß der Ersatzfreiheitsstrafe in Wochen („bis zu“) für den Fall der Uneinbringlichkeit (§ 37 Abs 2). -/
def ersatzWochen : Verstoss → Nat
  | .ankuendigung => 1
  | .behinderung => 1
  | .ankuendigungsanlage => 2
  | .bescheidZuwider => 2
  | .antennentragmast => 5
  | .bauteilBeseitigt => 5
  | .umgestaltung => 5

/-- **Satz:** Die Ersatzfreiheitsstrafe ist monoton in der Geldstrafe: Ist die Geldstrafe-Obergrenze eines
    Verstoßes nicht höher als die eines zweiten, ist seine Ersatzfreiheitsstrafe nicht länger. -/
theorem ersatz_monoton (v w : Verstoss) (h : geldstrafeBis v ≤ geldstrafeBis w) :
    ersatzWochen v ≤ ersatzWochen w := by
  cases v <;> cases w <;> revert h <;> decide

/-- **Satz:** Für jeden Verstoß liegt das Höchstmaß der Ersatzfreiheitsstrafe („bis zu“) bei mindestens einer Woche;
    es ist kein Mindestmaß. -/
theorem ersatz_hoechstgrenze_mindestens_eine (v : Verstoss) : 1 ≤ ersatzWochen v := by
  cases v <;> decide

/-- **Satz:** Keine Ersatzfreiheitsstrafe nach § 37 Abs 2 geht über fünf Wochen. -/
theorem ersatz_hoechstens_fuenf (v : Verstoss) : ersatzWochen v ≤ 5 := by
  cases v <;> decide

/-- **Satz:** Die Gruppen sind geordnet: Z 1/6 unter Z 2/7 unter Z 3/4/5 bei der Geldstrafe. -/
theorem geldstrafe_gruppen_geordnet :
    geldstrafeBis .ankuendigung < geldstrafeBis .ankuendigungsanlage ∧
    geldstrafeBis .ankuendigungsanlage < geldstrafeBis .antennentragmast := by
  decide

/-- Beispiel: Eine Ankündigung ohne Berechtigung kostet bis zu 5 000 Euro und höchstens eine Woche Ersatz. -/
example : geldstrafeBis .ankuendigung = 5000 ∧ ersatzWochen .ankuendigung = 1 := by decide

/-- Beispiel: Eine Umgestaltung entgegen § 15 Abs 1 ist mit bis zu 25 000 Euro und fünf Wochen Ersatz bedroht. -/
example : geldstrafeBis .umgestaltung = 25000 ∧ ersatzWochen .umgestaltung = 5 := by decide

/-- Beispiel: Die Missachtung eines Bescheides (Z 7) gehört zur Gruppe mit 10 000 Euro. -/
example : geldstrafeBis .bescheidZuwider = 10000 := rfl

end AustrianLawLean.SbgOBG.Strafen
