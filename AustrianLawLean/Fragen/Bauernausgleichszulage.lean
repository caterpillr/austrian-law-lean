import AustrianLawLean.BSVG.PvAusgleichszulage
import AustrianLawLean.BSVG.PvAusgleichszulageBetrieb
import AustrianLawLean.BSVG.PvAusgleichszulageVerfahren

/-!
# Fragen: Ausgleichszulage und Bonus für Bäuerinnen und Bauern (BSVG)

Beispielfragen an die Module `BSVG/PvAusgleichszulage.lean`, `BSVG/PvAusgleichszulageBetrieb.lean` und
`BSVG/PvAusgleichszulageVerfahren.lean`. Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernausgleichszulage

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BSVG

/-! ## Anspruch und Höhe -/

/-- **Frage:** Sie leben allein in Österreich, haben eine eigene Bauernpension von 1 200 Euro im Monat und sonst kein Einkommen. Wie viel Ausgleichszulage bekommen Sie 2027?
    **Antwort:** 151,57 Euro im Monat, denn der Richtsatz beträgt 1 351,57 Euro (§§ 141 und 144 BSVG). Voraussetzung ist, dass Sie sich rechtmäßig und gewöhnlich in Österreich aufhalten. Bei mehr als der Hälfte des Jahres im Ausland ist das nach der Rechtsprechung zum gewerblichen Recht nicht mehr der Fall. -/
theorem frage_bauern_az_hoehe :
    PvAusgleichszulage.grundrichtsatz 2027 (.eigene false) = some 135157 ∧
    PvAusgleichszulageVerfahren.hoehe 135157 120000 0 0 = 15157 ∧
    PvAusgleichszulage.anspruch 120000 0 0 135157 (PvAusgleichszulage.aufenthalt ja nein) .keiner = ja ∧
    PvAusgleichszulage.anspruch 120000 0 0 135157 (PvAusgleichszulage.aufenthalt ja ja) .keiner = nein := by decide

/-- **Frage:** Sie bekommen in Österreich eine Bauernpension und wohnen mit Ihrem Ehepartner, der sich rechtmäßig in Österreich aufhält. Sein Einkommen legen Sie nicht offen. Womit wird gerechnet?
    **Antwort:** Mit der Höchstbeitragsgrundlage der gewerblichen Sozialversicherung, 2027 sind das 8 645 Euro im Monat (§ 142 Abs 4 BSVG). Damit gibt es keine Ausgleichszulage, solange das Einkommen nicht nachgewiesen ist. -/
theorem frage_bauern_az_partner :
    PvAusgleichszulage.partnerEinkommen none ASVG.Beitragsgrundlage.hbgTag2027 = 864500 ∧
    PvAusgleichszulage.anspruch 120000 0 0 213224 ja (.imHaushalt true none ASVG.Beitragsgrundlage.hbgTag2027 .keine) = nein ∧
    PvAusgleichszulage.anspruch 120000 0 0 213224 ja (.imHaushalt true (some 0) ASVG.Beitragsgrundlage.hbgTag2027 .keine) = ja := by
  decide

/-! ## Der Hof -/

/-- **Frage:** Sie haben in Österreich Ihren Hof vor wenigen Jahren an Ihr Kind übergeben, leben allein und bekommen nun die Bauernpension. Zählt Ihr Ausgedinge bei der Ausgleichszulage?
    **Antwort:** Nein, angerechnet wird ein Pauschalbetrag, egal wie viel Sie tatsächlich bekommen (§ 140 Abs 7 BSVG). Ab 3 900 Euro Einheitswert sind das 2027 für Sie 101,37 Euro im Monat, darunter anteilig, bei Miteigentum nur Ihr Anteil. Das gilt, wenn Sie Eigentümer waren, die Übergabe höchstens zehn Jahre vor dem Stichtag liegt und ein Einheitswert festgestellt ist. Eine Ausnahme gibt es, wenn das Ausgedinge ohne Ihr Zutun ganz unmöglich ist. -/
theorem frage_bauern_az_ausgedinge :
    PvAusgleichszulageBetrieb.pauschale .ueberlassen true true false ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 3900 false false 1 1 nein nein nein
      = some (.pauschal 10137) ∧
    PvAusgleichszulageBetrieb.pauschale .ueberlassen true true false ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 1950 false false 1 1 nein nein nein
      = some (.pauschal 5069) ∧
    PvAusgleichszulageBetrieb.einkommenAusUebergabe 2027 (.pauschal 10137) 40000 = some 10137 := by decide

/-- **Frage:** Sie haben Ihren Hof in Österreich vor mehr als zehn Jahren vor dem Pensionsstichtag übergeben. Was zählt dann vom Ausgedinge?
    **Antwort:** Was Sie tatsächlich bekommen (§ 140 Abs 3 und 7 BSVG). Die Pauschale aus dem Einheitswert gilt nur für Übergaben in den zehn Jahren vor dem Stichtag oder später. -/
theorem frage_bauern_az_alte_uebergabe :
    PvAusgleichszulageBetrieb.pauschale .ueberlassen true true false ⟨2016, 12, 31⟩ ⟨2027, 1, 1⟩ 2027 10000 false false 1 1 nein nein
      nein = some .nicht ∧ PvAusgleichszulageBetrieb.einkommenAusUebergabe 2027 .nicht 40000 = some 40000 := by decide

/-- **Frage:** Sie mussten Ihren Hof in Österreich vor Kurzem verkaufen und konnten aus zwingenden Gründen gar kein Ausgedinge vereinbaren. Wird Ihnen trotzdem etwas pauschal angerechnet?
    **Antwort:** Nein, solange das so bleibt und Ihnen das Fehlen nicht zuzurechnen ist (§ 140 Abs 8 BSVG). Hätten Sie ein Ausgedinge vereinbaren können und haben es nicht getan, hilft Ihnen diese Ausnahme nach der Rechtsprechung nicht. -/
theorem frage_bauern_az_notverkauf :
    PvAusgleichszulageBetrieb.pauschale .ueberlassen true true false ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 ja nein nein
      = some .unterbleibt ∧
    PvAusgleichszulageBetrieb.pauschale .ueberlassen true true false ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 ja ja nein
      = some (.pauschal 10137) := by decide

/-! ## Bonus bei langer Versicherung -/

/-- **Frage:** Sie leben allein in Österreich, haben eine eigene Bauernpension und mit Ausgleichszulage zusammen 1 351,57 Euro, sonst nichts. Bis zum Stichtag haben Sie 40 Jahre mit Beiträgen aus Arbeit. Bekommen Sie 2027 zusätzlich einen Bonus?
    **Antwort:** Ja, 399,36 Euro im Monat (§ 147a Abs 3 und 4 BSVG). Dafür müssen Sie sich rechtmäßig und gewöhnlich in Österreich aufhalten. Präsenz- oder Zivildienst zählt bis zu einem Jahr mit, Kindererziehung bis zu fünf Jahren. -/
theorem frage_bauern_az_bonus :
    PvAusgleichszulageVerfahren.bonus ASVG.Pensionsbonus299a.b2027 ja true false 480 135157 0 = .hoehe 39936 ∧
    PvAusgleichszulageVerfahren.bonus ASVG.Pensionsbonus299a.b2027 nein true false 480 135157 0 = .keiner ∧
    PvAusgleichszulageVerfahren.beitragsmonate 420 24 90 = 492 := by decide +kernel

end AustrianLawLean.Fragen.Bauernausgleichszulage
