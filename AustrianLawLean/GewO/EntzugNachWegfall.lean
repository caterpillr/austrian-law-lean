import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Entziehung binnen zwei Monaten nach einem Wegfall (gemeinsamer Baustein)

Fällt eine vorgeschriebene Versicherung, Haftungsabsicherung oder ein Vertretungsverhältnis weg, hat die Behörde längstens binnen zwei Monaten zu entziehen, wenn nicht unverzüglich neu nachgewiesen
wird. Gleich gebaut: § 99 Abs 10, § 117 Abs 10, § 136a Abs 5, 10 und 12, § 136b Abs 3 und § 137c Abs 5 GewO 1994. Die Module dieser Stellen benützen diesen Baustein, damit sie bei gleicher
Lage gleich antworten.

Mit sofort neu nachgewiesener Absicherung verlangen diese Absätze keine Entziehung, § 87 Abs 1 Z 4a bis 4d und 5 verlangen sie aber beim Wegfall. Welche Regel vorgeht, ist offen.

## Befunde

* **Wer die Versicherung oder den Nachweis sofort neu bringt, hat keine sichere Antwort, ob die Berechtigung trotzdem zu entziehen ist (`neuer_nachweis_offen`).**

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GewO.EntzugNachWegfall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Ergebnis nach dem Wegfall. -/
inductive Entzug where
  /-- Unverzüglich neu nachgewiesen: Ob dennoch zu entziehen ist (§ 87 Abs 1 Z 4a bis 4d und 5), ist offen. -/
  | offen
  /-- Die Entziehung ist binnen zwei Monaten vorzunehmen; ist der Bescheidtag in der Frist? -/
  | entzugInDerFrist (w : Wertung)
  deriving DecidableEq, Repr

/-- **Entziehung binnen zwei Monaten nach einem Wegfall.** Die Stellen sagen nicht, ab wann die zwei Monate laufen (Wegfall oder Einleitung des Verfahrens): `ja`, wenn beide Lesarten
    eingehalten sind, `nein`, wenn keine, sonst `offen`. Ein freier letzter Tag macht ebenfalls `offen`. Mit unverzüglich neuem Nachweis ist das Ergebnis `.offen`. -/
def entzugBinnenZweiMonaten (wegfall einleitung bescheid : Datum) (neuNachgewiesenUnverzueglich : Bool) : Entzug :=
  if neuNachgewiesenUnverzueglich then .offen
  else
    let abWegfall := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wegfall 2) bescheid
    let abEinleitung := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einleitung 2) bescheid
    .entzugInDerFrist (if abWegfall = .ja then .ja else if abEinleitung = .nein then .nein else .offen)

/-- Mit unverzüglich neuem Nachweis bleibt es immer offen, ob zu entziehen ist. -/
theorem neuer_nachweis_offen (w e b : Datum) : entzugBinnenZweiMonaten w e b true = .offen := rfl

end AustrianLawLean.GewO.EntzugNachWegfall
