import AustrianLawLean.GSVG.UebergangPflicht

/-!
# Fragen: Alte Regeln für Selbständige (GSVG)

Beispielfragen an das Modul `GSVG/UebergangPflicht.lean`. Wo der Text schweigt, ist die Antwort offen. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichUebergang

open AustrianLawLean.GSVG.UebergangPflicht
open AustrianLawLean.GSVG.Pflicht (kommanditistAlt)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Pflichtversicherung -/

/-- **Frage:** Sie sind in Österreich seit 1996 Kommanditist einer KG und arbeiten dort mit. Müssen Sie sich deshalb als sogenannter neuer Selbständiger versichern?
    **Antwort:** Nein. Diese Regel gilt für Kommanditisten nur, wenn das Gesellschaftsverhältnis nach dem 30. Juni 1998 begründet wurde (§ 276 Abs 4 GSVG). Eine Versicherung aus einem anderen Grund, etwa weil Sie wie ein Angestellter arbeiten, ist damit nicht ausgeschlossen. -/
theorem frage_kommanditist_alt :
    kommanditistAlt ⟨1996, 5, 1⟩ = true ∧ kommanditistAlt ⟨1998, 7, 1⟩ = false := by decide

/-- **Frage:** Sie waren Ende 1998 in Österreich als Gesellschafter-Geschäftsführer einer GmbH nach dem GSVG versichert, und seit 1999 fiele diese Tätigkeit eigentlich unter die Versicherung der Angestellten. Bleiben Sie bei der Versicherung der Selbständigen?
    **Antwort:** Ja, solange Sie diese Tätigkeit weiter ausüben und sich am maßgeblichen Sachverhalt nichts ändert (§ 276 Abs 3 GSVG). Ändert sich etwas Wesentliches, gilt diese Ausnahme nicht mehr. Ob eine Änderung wesentlich ist, entscheidet der Einzelfall. -/
theorem frage_gf_alt :
    fortbestandGf true true true nein = ja ∧ fortbestandGf true true true ja = nein ∧
    fortbestandGf true true true offen = offen := by decide

/-- **Frage:** Sie sind Tierärztin in Österreich, waren schon 1999 bei der Krankenversicherung der Angestellten teilversichert und beziehen jetzt eine Pension, arbeiten aber unverändert weiter. Endet diese Versicherung durch die Pension?
    **Antwort:** Nein. Der Anfall einer Pension ist keine Änderung des maßgeblichen Sachverhalts, auch wenn die Pension dann Ihre wichtigste Einnahme ist (§ 273 Abs 6 GSVG, VwGH Ra 2021/08/0085). Die übrigen Voraussetzungen müssen weiter erfüllt sein. -/
theorem frage_tierarzt_pension :
    fortbestandAsvg273 .tierarzt true true true .pensionOderRuhen = ja ∧
    fortbestandAsvg273 .tierarzt true true true .andere = nein := by decide

/-- **Frage:** Sie machen sich 2027 in Österreich selbständig und haben eine private Krankenversicherung. Können Sie diese wegen der neuen Pflichtversicherung nach dem GSVG kündigen?
    **Antwort:** Das ist offen. Das GSVG nennt eine Kündigung innerhalb von sechs Monaten ab Beginn der Pflichtversicherung zum Ablauf des folgenden Kalendermonats (§ 273 Abs 13). Diese Regel steht aber im Übergangsrecht von 1997. Ob das auch heute gilt, sagt der Text nicht. Kündigen Sie vorsorglich innerhalb der sechs Monate und fragen Sie Ihre Versicherung oder eine Beratungsstelle. -/
theorem frage_private_krankenversicherung :
    kvVertragKuendbar .spaeter true ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = offen ∧
    kvVertragKuendbar .uebergang true ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = ja := by decide +kernel

end AustrianLawLean.Fragen.GewerblichUebergang
