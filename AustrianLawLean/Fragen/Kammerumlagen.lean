import AustrianLawLean.WKG.Kammerumlage
import AustrianLawLean.WKG.Grundumlage
import AustrianLawLean.AKG.Umlage
import AustrianLawLean.LWKammer.Umlage

/-!
# Fragen: Kammerumlagen

Beispielfragen an die Module von AP 122 (Wirtschaftskammer, Arbeiterkammer, Landwirtschaftskammer). Die Antworten gelten im Modell (siehe Dateikopf der Module; Hundertsätze der Kammern und Schwellenwerte sind nicht im RIS und hier
erfunden oder als gesetzliche Höchstsätze angenommen), Stand 7.12.2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kammerumlagen

/-! ## Kleiner Betrieb und die Kammerumlage 1 -/

open WKG.Kammerumlage in
/-- **Frage:** Mein Betrieb hat im Jahr 2026 Umsätze von 120 000 Euro und 20 000 Euro Umsatzsteuer aus Eingangsrechnungen. Muss ich Kammerumlage 1 zahlen?
    **Antwort:** Nein: Bis 150 000 Euro Jahresumsatz wird die Umlage 1 nicht erhoben (§ 122 Abs 6 Z 4 WKG), gleich wie hoch die Vorsteuern sind. Mit 150 000,01 Euro Umsatz wäre sie voll fällig
    (bei den gesetzlichen Höchstsätzen 38,00 Euro an die Landeskammer und 26,00 Euro an die Bundeskammer, die tatsächlichen Hundertsätze beschließt die Kammer). -/
theorem frage_kleinbetrieb :
    ku1Gesamt ⟨200000000, 400000000⟩ hoechstSaetze 12000000 2000000 = 0 ∧
    ku1 ⟨200000000, 400000000⟩ hoechstLand 15000001 2000000 = 3800 ∧
    ku1 ⟨200000000, 400000000⟩ hoechstBund 15000001 2000000 = 2600 := by
  decide

/-! ## Zuschlag zum Dienstgeberbeitrag für Ältere -/

open WKG.Kammerumlage in
/-- **Frage:** Ich beschäftige einen Mitarbeiter, der älter als 60 ist, mit 4 000 Euro im Monat. Zahle ich dafür 2027 den Zuschlag zum Dienstgeberbeitrag (Umlage 2) an die Wirtschaftskammer, und 2028?
    **Antwort:** Nein für 2027, Ja ab 2028: Die Umlage 2 hat die Beitragsgrundlage des Dienstgeberbeitrags (§ 122 Abs 8 WKG, § 41 FLAG), und für Arbeitslöhne von Personen ab dem 60. Lebensjahr entfällt diese bis Ende 2027. Mit dem Außerkrafttreten von
    § 41 Abs 4 lit f FLAG am 1. Jänner 2028 fällt die Umlage 2 auch für ihn an (bei 0,29 vH der Landeskammer 11,60 Euro im Monat, wenn sie den Höchstsatz beschließt). -/
theorem frage_aelterer_mitarbeiter :
    ku2 2027 400000 true hoechstKu2Land = 0 ∧ ku2 2028 400000 true hoechstKu2Land = 1160 ∧
    ku2 2027 400000 false hoechstKu2Land = 1160 := by
  decide

/-! ## Arbeiterkammerumlage bei hohem Gehalt -/

open AKG.Umlage ASVG.Beitragsgrundlage in
/-- **Frage:** Ich verdiene 8 000 Euro brutto im Monat (kein Lehrling, kammerzugehörig). Zahle ich mehr Arbeiterkammerumlage als eine Kollegin mit 6 930 Euro?
    **Antwort:** Nein: Die Umlage wird nur bis zur Höchstbeitragsgrundlage der Krankenversicherung berechnet (2026: 6 930 Euro im Monat; § 61 Abs 2 AKG), beide zahlen bei einem Satz von 0,5 Prozent 34,65 Euro. Bei 3 000 Euro wären es 15,00 Euro, ein Lehrling zahlt nichts (§ 17 Abs 2 AKG).
    Der Satz ist der Höchstsatz; den tatsächlichen Satz beschließt die Hauptversammlung der Bundesarbeitskammer. Gerechnet ist nur das laufende Entgelt; ob und bis zu welcher Grenze Sonderzahlungen (13. und 14. Gehalt) einbezogen sind, ist offen (siehe `AKG.Umlage`). -/
theorem frage_ak_umlage :
    umlageMonat ⟨true, false, false, true⟩ hoechstBp hbgTag2026 ⟨800000, 0⟩ = 3465 ∧
    umlageMonat ⟨true, false, false, true⟩ hoechstBp hbgTag2026 ⟨693000, 0⟩ = 3465 ∧
    umlageMonat ⟨true, false, false, true⟩ hoechstBp hbgTag2026 ⟨300000, 0⟩ = 1500 ∧
    umlageMonat ⟨true, true, false, true⟩ hoechstBp hbgTag2026 ⟨300000, 0⟩ = 0 := by
  decide

/-! ## Grundumlage im ersten Jahr -/

open WKG.Grundumlage in
/-- **Frage:** Ich habe mein Gewerbe im Jahr 2025 erstmals angemeldet (keine Umgründung). Muss ich 2026 Grundumlage an die Fachgruppe zahlen, und 2027?
    **Antwort:** Nein für 2026, Ja für 2027: Im Kalenderjahr nach dem Erwerb der Berechtigung entfällt die Grundumlage (§ 123 Abs 14 WKG); 2027 ist sie wieder voll fällig (hier mit erfundenen 120 Euro Normalsatz; für 2025 selbst
    zahlt, wer nicht länger als 31 Tage Mitglied war, nichts, sonst anteilig). -/
theorem frage_grundumlage_erstjahr :
    hoechstbetragFest 12000 false .physischOderPersonengesellschaft 2025 2026 true 365 365 false = 0 ∧
    hoechstbetragFest 12000 false .physischOderPersonengesellschaft 2025 2027 true 365 365 false = 12000 ∧
    hoechstbetragFest 12000 false .physischOderPersonengesellschaft 2025 2025 true 31 365 false = 0 := by
  decide

/-! ## Landwirtschaftskammer in Niederösterreich -/

open LWKammer.Umlage in
/-- **Frage:** Mir gehört in Niederösterreich ein kleiner land- und forstwirtschaftlicher Betrieb mit 8 000 Quadratmetern, den ich verpachtet habe und nicht selbst bewirtschafte. Bin ich als Eigentümer umlagepflichtig bei der Landwirtschaftskammer?
    **Antwort:** Nein: Die Eigentümerumlage in Niederösterreich (§ 29 Abs 1 lit a und b NÖ Landwirtschaftskammergesetz) ist erst von Eigentümern mit mindestens einem Hektar zu entrichten; mit 10 000 Quadratmetern wäre ich es. Wer den Betrieb selbst bewirtschaftet, kann
    nach lit c (Einheitswert(anteil) von mindestens 150 Euro) oder lit d (Betriebsführer nach dem BSVG, nur Grundbetrag) auch unter einem Hektar pflichtig sein; das ist nicht modelliert. Im Burgenland gibt es diese Mindestgröße in § 25 des Burgenländischen Landwirtschaftskammergesetzes nicht
    (die Mitgliedschaft nach § 3 ist nicht geprüft). -/
theorem frage_landwirtschaftskammer_hektar :
    pflichtig .niederoesterreich true 8000 = false ∧ pflichtig .niederoesterreich true 10000 = true ∧
    pflichtig .burgenland true 8000 = true := by
  decide

end AustrianLawLean.Fragen.Kammerumlagen
