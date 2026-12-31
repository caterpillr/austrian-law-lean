import AustrianLawLean.GSVG.KvAnspruch
import AustrianLawLean.GSVG.UebergangBeitrag
import AustrianLawLean.GSVG.UebergangSpaet

/-!
# Fragen: Spätere Übergangsregeln für Selbständige (GSVG)

Beispielfragen an die Module `GSVG/UebergangBeitrag.lean`, `GSVG/UebergangSpaet.lean` und `GSVG/KvAnspruch.lean`. Wo der Text
schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichAltfaelle

open AustrianLawLean.GSVG.UebergangBeitrag
open AustrianLawLean.GSVG.UebergangSpaet
open AustrianLawLean.GSVG.KvAnspruch (auslandsausschluss)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Beiträge und Befreiung -/

/-- **Frage:** Sie sind 1960 geboren und haben vor 2005 in Österreich Schulzeiten für Ihre Pension nachgekauft, mit einem Aufschlag wegen Ihres Alters. Bekommen Sie den Aufschlag zurück?
    **Antwort:** Ja. Der Aufschlag wird von Amts wegen erstattet, sobald Sie eine Direktpension beziehen, und auf Antrag schon früher (§ 311 Abs 4 GSVG). Das gilt für nach 1954 Geborene. -/
theorem frage_aufschlag :
    nachkaufErstattung311 1960 ⟨2004, 6, 1⟩ true true false = some .vonAmtsWegen ∧
    nachkaufErstattung311 1960 ⟨2004, 6, 1⟩ true false true = some .aufAntrag ∧
    nachkaufErstattung311 1954 ⟨2004, 6, 1⟩ true true false = none := by decide +kernel

/-- **Frage:** Sie mussten sich 2016 in Österreich erstmals in der Pensionsversicherung der Selbständigen versichern und waren damals über 50. Können Sie sich jetzt noch davon befreien lassen?
    **Antwort:** Nein. Der Antrag musste binnen einem Jahr ab der Verständigung und spätestens am 31. Dezember 2019 gestellt sein (§ 359 Abs 3 GSVG). Wer ihn damals rechtzeitig gestellt und die übrigen Bedingungen erfüllt hat, bleibt befreit. -/
theorem frage_befreiung_2016 :
    befreiung359 true ⟨1960, 1, 1⟩ 100 (some ⟨2026, 6, 1⟩) true = nein ∧
    befreiung359 true ⟨1960, 1, 1⟩ 100 (some ⟨2016, 6, 1⟩) true = ja ∧ befreitAm359 ja ⟨2027, 1, 1⟩ = ja := by decide +kernel

/-! ## Angehörige und Pension -/

/-- **Frage:** Ihre Ehefrau war am 31. Juli 2009 in Österreich bei Ihnen mitversichert und bezieht eine Pension aus dem Ausland. Schließt diese Pension sie jetzt aus?
    **Antwort:** Nein, solange sich der maßgebliche Sachverhalt nicht geändert hat (§ 327 Abs 4 GSVG). Nimmt sie zum Beispiel wieder eine Erwerbstätigkeit im Ausland auf, die in Österreich versicherungspflichtig wäre, gilt die Ausnahme nicht. -/
theorem frage_auslandspension :
    auslandsausschluss true ja nein ja nein nein = nein ∧ auslandsausschluss true ja ja nein nein nein = ja := by decide

/-- **Frage:** Sie sind 2005 in Österreich in die Alterspension gegangen, obwohl Sie schon Ende 2003 die Voraussetzungen für die vorzeitige Alterspension erfüllt hatten. Kann noch das alte Recht von 2003 gelten?
    **Antwort:** Ja, auf Antrag, und nur wenn es für Sie günstiger ist (§ 318 Abs 3 mit § 298 Abs 7 GSVG). Eine Frist für den Antrag nennt der Text nicht; auch ein früherer rechtskräftiger Bescheid steht nicht entgegen. Ohne Antrag gilt diese Erweiterung nicht. -/
theorem frage_altes_recht_318 :
    wahlrecht318 ⟨2005, 1, 1⟩ true false true true ja = some ja ∧ wahlrecht318 ⟨2005, 1, 1⟩ false false true true ja = none ∧
    wahlrecht318 ⟨2005, 1, 1⟩ true false true true nein = some nein := by decide +kernel

end AustrianLawLean.Fragen.GewerblichAltfaelle
