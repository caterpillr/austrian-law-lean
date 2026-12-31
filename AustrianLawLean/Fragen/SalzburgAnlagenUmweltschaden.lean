import AustrianLawLean.SbgUIG.Anlagen
import AustrianLawLean.SbgUIG.Umweltschaden
import AustrianLawLean.SbgUIG.Strafen

/-!
# Fragen: Große Betriebsanlagen und Umweltschäden in Salzburg

Beispielfragen an die Module zum Salzburger Umweltschutz- und Umweltinformationsgesetz (§§ 1 bis 15 und 35 bis 45). Die Antworten gelten
im Modell (siehe Dateikopf der Module), mit Stand 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SalzburgAnlagenUmweltschaden

/-! ## Große Betriebsanlagen und Umweltschäden in Salzburg -/

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgUIG

/-- **Frage:** Sie planen in Salzburg einen Stall mit genau 40 000 Plätzen für Geflügel. Gelten für ihn die Salzburger Regeln für große
Anlagen (IPPC-Anlagen)?
    **Antwort:** Das ist offen. § 1 Abs 1 lit b verlangt mehr als 40 000 Plätze; lit f verweist aber auch auf die EU-Verordnung über das
Schadstofffreisetzungsregister, die 40 000 Plätze nennt. Die Salzburger Regeln gelten nur, soweit das Land zuständig ist und nicht der Bund (§ 1 Salzburger
UUIG). -/
theorem frage_gefluegel : Anlagen.erfasstNachAbs1 (.gefluegel 40000) = .offen := by decide

/-- **Frage:** Sie erweitern in Salzburg eine große Feuerungsanlage, für die das Land zuständig ist (keine gewerbliche Betriebsanlage),
um einen Teil, der für sich allein 50 Megawatt leistet. Brauchen Sie eine Genehmigung?
    **Antwort:** Ja. Eine Erweiterung, die für sich die Schwelle erreicht, ist immer wesentlich und braucht eine Genehmigung
(§§ 2 Z 2 und 3 Abs 1 Salzburger UUIG). Gewerbliche Betriebsanlagen regelt der Bund, dafür gilt das nicht (§ 1 Abs 2). -/
theorem frage_erweiterung :
    Anlagen.aenderung (Anlagen.aenderungErreicht (.feuerung 50000)) .offen .offen = .genehmigung := by decide

/-- **Frage:** Sie ändern in Salzburg an einer großen Geflügel- oder Schweinehaltung (oder einer anderen IPPC-Anlage, für die das Land zuständig ist) etwas, das die Umwelt berühren kann, aber keine wesentliche Änderung ist. Müssen
Sie das melden?
    **Antwort:** Ja. Sie müssen die Änderung spätestens vier Wochen vorher bei der Bezirksverwaltungsbehörde anzeigen (§ 3 Abs 2
Salzburger UUIG). Gewerbliche Betriebsanlagen regelt der Bund, dafür gilt das nicht (§ 1 Abs 2). -/
theorem frage_sbg_aenderungsanzeige : Anlagen.aenderung .nein .nein .ja = .anzeige := by decide

/-- **Frage:** Die Behörde legt in Salzburg den Antrag für eine große Schweinehaltung (oder eine andere IPPC-Anlage, für die das Land zuständig ist) ab 2. März 2026 sechs Wochen auf. Sie geben Ihre Stellungnahme erst am
14. April 2026 persönlich bei der Behörde ab. Ist das noch rechtzeitig?
    **Antwort:** Nein. Die sechs Wochen endeten am 13. April 2026 (§ 4 Abs 4 und 7 Salzburger UUIG). Bei Betriebsanlagen, die der Bund regelt, gelten diese Fristen nicht (§ 1 Abs 2). -/
theorem frage_stellungnahme : Anlagen.stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by decide +kernel

/-- **Frage:** Sie betreiben in Salzburg eine große Geflügel- oder Schweinehaltung (oder eine andere IPPC-Anlage, für die das Land zuständig ist) und schicken den Jahresbericht für 2025 am 15. Mai 2026. Ist das rechtzeitig?
    **Antwort:** Nein. Der Bericht muss seit 2021 bis 30. April des Folgejahres vorliegen (§ 12 Abs 2 Salzburger UUIG). Gewerbliche Betriebsanlagen regelt der Bund, dafür gilt das nicht (§ 1 Abs 2). -/
theorem frage_bericht : Anlagen.berichtRechtzeitig 2025 ⟨2026, 5, 15⟩ = .nein := by decide +kernel

/-- **Frage:** Sie betreiben in Salzburg eine große Geflügel- oder Schweinehaltung (oder eine andere IPPC-Anlage, für die das Land zuständig ist) ohne die nötige Genehmigung. Kann die Strafe beim ersten Mal 30 000 Euro betragen?
    **Antwort:** Nein. Beim ersten Mal sind es höchstens 20 000 Euro, im Wiederholungsfall höchstens 35 000 Euro; ist die Tat gerichtlich
strafbar, gibt es keine Verwaltungsstrafe (§ 15 Abs 1 und 2 Salzburger UUIG). Gewerbliche Betriebsanlagen regelt der Bund, dafür gilt das nicht (§ 1 Abs 2). -/
theorem frage_strafe_anlage :
    Strafen.strafe15 ⟨2026, 1, 1⟩ .ohneGenehmigung .nein .nein = .rahmen 20000 6 ∧
      Strafen.strafe15 ⟨2026, 1, 1⟩ .ohneGenehmigung .nein .ja = .rahmen 35000 6 := by decide +kernel

/-- **Frage:** Sie haben in Salzburg bei einer beruflichen Tätigkeit, die nicht in der Liste des Gesetzes steht, fahrlässig einen
geschützten Lebensraum erheblich geschädigt. Gelten für Sie die Regeln zur Sanierung von Umweltschäden?
    **Antwort:** Ja. Bei Lebensräumen und Arten genügt bei beruflichen Tätigkeiten Verschulden, auch ohne gelistete Tätigkeit, wenn kein Ausschlussgrund vorliegt
(§ 35 Abs 1 Z 1 lit b Salzburger UUIG). -/
theorem frage_fahrlaessig :
    Umweltschaden.sachlich .natur ⟨.nein, .nein, .ja, .ja⟩ Umweltschaden.musterOhneAusschluss = .anzuwenden := by decide

/-- **Frage:** Ein Umweltschaden in Salzburg geht auf eine Emission aus dem Jahr 2009 zurück. Gelten dafür die Sanierungsregeln des
Salzburger UUIG?
    **Antwort:** Nein. Sie gelten nicht für Schäden aus Emissionen vor dem 1. Juli 2010 (§ 52 Abs 4 Z 1 Salzburger UUIG). -/
theorem frage_altschaden :
    Umweltschaden.abschnitt4 .natur ⟨.ja, .nein, .ja, .ja⟩ Umweltschaden.musterOhneAusschluss
      ⟨⟨2009, 5, 1⟩, none, .offen, ⟨2026, 12, 31⟩⟩ = .vorInkraft := by decide

/-- **Frage:** Sie mussten in Salzburg auf Ihrem Grundstück Messungen wegen eines Umweltschadens dulden und haben am 16. März 2024 von
Ihrem Schaden erfahren. Sie geben Ihren Ersatzantrag am 18. Juni 2024 persönlich
bei der Behörde ab. Ist das noch rechtzeitig?
    **Antwort:** Nein. Die drei Monate endeten am 17. Juni 2024, danach ist der Anspruch verloren (§ 39 Abs 3 Salzburger UUIG). -/
theorem frage_ersatz : Umweltschaden.ersatzRechtzeitig ⟨2024, 3, 16⟩ ⟨2024, 6, 18⟩ = .nein := by decide +kernel

/-- **Frage:** Ein Umweltschaden in Salzburg mindert vielleicht nur den Verkaufswert Ihres Grundstücks. Können Sie deshalb eine
Umweltbeschwerde erheben?
    **Antwort:** Nein. Die bloße Möglichkeit, dass der Wert sinkt, genügt nicht (§ 42 Abs 2 Z 1 Salzburger UUIG). -/
theorem frage_verkehrswert :
    Umweltschaden.umweltbeschwerde ⟨2026, 12, 31⟩ .ja (.person .nein .ja .ja .nein .nein) .nein = .zurueckweisen := by
  decide +kernel

/-- **Frage:** Sie haben in Salzburg trotz eines eingetretenen Umweltschadens die Behörde nicht informiert. Kann Sie dafür eine Strafe nach
dem Umweltschutzgesetz treffen?
    **Antwort:** Das ist offen. Die Strafbestimmung nennt dafür eine Ziffer, die eine andere Pflicht regelt (§ 45 Abs 1 Z 1
Salzburger UUIG). -/
theorem frage_information : Strafen.strafe45 ⟨2026, 1, 1⟩ .informationSchaden .nein = .offen := by decide +kernel

end AustrianLawLean.Fragen.SalzburgAnlagenUmweltschaden
