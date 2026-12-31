import AustrianLawLean.GSVG.PvZeiten
import AustrianLawLean.GSVG.PvWartezeit
import AustrianLawLean.GSVG.PvWanderversicherung

/-!
# Fragen: Pension für Gewerbetreibende und Selbständige (§§ 115 bis 129 GSVG)

Beispielfragen an die Module `GSVG/PvZeiten.lean`, `GSVG/PvWartezeit.lean` und `GSVG/PvWanderversicherung.lean`. Wo der Text
schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichPension

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG

/-! ## Welche Monate zählen -/

/-- **Frage:** Sie sind in Österreich als Gewerbetreibende pflichtversichert, haben die Pensionsbeiträge für ein Jahr aber nie bezahlt. Zählen diese Monate für die Pension?
    **Antwort:** Nein. Eine Pflichtversicherung allein reicht in der gewerblichen Pensionsversicherung nicht, die Beiträge müssen wirksam bezahlt sein (§ 115 Abs 1 Z 1 GSVG). Zahlen Sie im Rahmen eines Insolvenz-Zahlungsplans nur eine Quote, ist offen, welche Monate zählen. -/
theorem frage_unbezahlte_beitraege : PvZeiten.beitragszeit true nein false = nein := by decide

/-- **Frage:** Ihre Pension in Österreich beginnt mit Stichtag 1. April 2027. Danach zahlen Sie noch alte Beiträge nach. Zählen diese noch?
    **Antwort:** Meist nur für die letzten Monate. Beiträge für das Kalendervierteljahr des Stichtags und das Vierteljahr davor, also ab Jänner 2027, sind noch wirksam. Für frühere Zeiten, etwa September 2026, sind sie es nicht, außer eine der gesetzlichen Ausnahmen trifft zu (§ 118 GSVG). -/
theorem frage_nachzahlung_nach_stichtag :
    PvZeiten.beitragUnwirksam ⟨2027, 5, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ none = nein ∧
    PvZeiten.beitragUnwirksam ⟨2027, 5, 15⟩ ⟨2027, 4, 1⟩ ⟨2026, 9, 1⟩ none = ja := by decide +kernel

/-- **Frage:** Sie wollen in Österreich 2027 Studienmonate nachkaufen und sind noch keine 40. Was kostet ein Monat?
    **Antwort:** 1 689,48 Euro, 2026 waren es 1 580,04 Euro (§ 116 Abs 9 GSVG). Zahlen Sie erst nach dem 40. Geburtstag, kommt ein Faktor aus einer Verordnung dazu. Nachkaufen lassen sich nur Zeiten vor 2005. Den Antrag müssen Sie bis zum Pensionsstichtag stellen (§ 116 Abs 10 GSVG). -/
theorem frage_nachkauf_kosten :
    PvZeiten.nachkaufBeitrag 2027 false none = some 168948 ∧ PvZeiten.nachkaufBeitrag 2026 false none = some 158004 := by
  decide +kernel

/-! ## Wartezeit und zuständige Versicherung -/

/-- **Frage:** Sie sind 1962 geboren, haben in Österreich 180 Versicherungsmonate, davon nur 50 aus Erwerbstätigkeit, und mindestens einen Monat vor 2005. Reicht das für die Alterspension?
    **Antwort:** Ja, wenn die 180 Monate im Zeitraum der letzten 30 Jahre vor dem Pensionsbeginn liegen. Das neue Pensionsrecht verlangt zwar 84 Monate aus Erwerbstätigkeit, für Sie gelten aber daneben die früheren Regeln, wenn sie günstiger sind (§ 16 Abs 3 APG, § 120 GSVG). Ob Sie das Pensionsalter erreicht haben, ist damit nicht gesagt. -/
theorem frage_wartezeit_alte_regeln :
    PvWartezeit.alterspensionWartezeit
      { leistung := .alterspension, geburt := ⟨1962, 1, 1⟩, stichtag := ⟨2027, 4, 1⟩, versicherungsfall := ⟨2027, 3, 10⟩,
        folgeUnfallOderBK := nein, versichertBeimUnfall := nein, dienstbeschaedigung := nein, lebensmonate := 783,
        monateImRahmen := 180, beitragsmonate := 100, versicherungsmonateNach1955 := 180,
        monateBisVersicherungsfallOhne16a := 0 }
      { versicherungsmonate := 180, erwerbsmonate := 50 } true = ja := by decide +kernel

/-- **Frage:** Sie waren in Österreich in den letzten 15 Jahren zuerst neun Jahre angestellt und dann sechs Jahre selbständig mit Gewerbeschein. Wer zahlt die Pension, die Pensionsversicherung der Angestellten oder die der Selbständigen?
    **Antwort:** Die für Angestellte, also nach dem ASVG. Es zählt die größere Zahl der Versicherungsmonate in den letzten 15 Jahren, nicht die letzte Tätigkeit (§ 129 Abs 3 GSVG). Die Monate aus der selbständigen Zeit zählen mit. -/
theorem frage_zustaendige_versicherung :
    PvWanderversicherung.zugehoerigkeit ⟨108, 72, 0⟩ (some .gsvg) = some .asvg := by decide

/-- **Frage:** Sie haben in Österreich ein Gewerbe, das Sie das ganze Jahr über ausüben, und melden es nun für einige Monate ruhend. Werden diese Monate bei der Wartezeit übersprungen?
    **Antwort:** Nein, nicht wegen des Ruhens. Als neutral gilt das Ruhen nur bei einem Betrieb, der seiner Art nach bloß vorübergehend, aber mindestens vier Monate im Jahr ausgeübt wird und von dem Sie auch während des Ruhens überwiegend leben (§ 121 Z 5 GSVG). Andere Gründe für neutrale Zeiten bleiben möglich. -/
theorem frage_ruhendes_gewerbe :
    PvWartezeit.neutral ⟨2027, 1, 1⟩ (.ruhen false 12 ja) false = nein := by decide

end AustrianLawLean.Fragen.GewerblichPension
