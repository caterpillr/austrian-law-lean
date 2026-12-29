import AustrianLawLean.ASVG.Invaliditaet255
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASVG.Witwenpension258

/-!
# Fragen: Invaliditätspension und Witwenpension in Österreich

Beispielfragen an die Module zu §§ 254, 255 und 258 ASVG. Die Antworten gelten im Modell (siehe Dateikopf der Module), nicht für jeden
Fall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.InvaliditaetWitwenpension

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Invaliditätspension und Witwenpension nach dem ASVG -/

open AustrianLawLean.ASVG.Invaliditaet255 in
/-- **Frage:** Ich kann meinen erlernten Beruf in Österreich nicht mehr ausüben: Bekomme ich eine Invaliditätspension?
    **Antwort:** Das allein reicht nicht. Sie haben Berufsschutz, wenn Sie in diesem Beruf zuletzt genug Pflichtversicherungsmonate hatten,
    in der Regel 90 in 15 Jahren. Dann gelten Sie als invalid, wenn Ihre Arbeitsfähigkeit in jedem dieser Berufe unter die Hälfte sinkt.
    Für die Pension braucht es außerdem weitere Voraussetzungen, etwa die Wartezeit (§§ 254, 255 ASVG). -/
theorem frage_erlernter_beruf :
    berufsschutz ja 200 90 = ja ∧ berufsschutz ja 200 89 = nein ∧
    invalid ⟨2026, 3, 1⟩ { musterFall with berufsschutz := ja, unterHaelfteBeruf := ja } = ja := by decide

open AustrianLawLean.ASVG.Invaliditaet255 in
/-- **Frage:** Ich bin 60 und kann in Österreich meine bisherige Arbeit nicht mehr machen: Muss ich eine andere annehmen?
    **Antwort:** Nein, wenn Sie diese eine Tätigkeit in den letzten 180 Monaten mindestens 120 Monate ausgeübt haben. Zumutbare
    Änderungen der Tätigkeit müssen Sie aber hinnehmen. Bis zu 24 Monate Krankengeld zählen dazu (§ 255 Abs 4 ASVG). -/
theorem frage_sechzig :
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with ausgeuebt := 120 } = ja ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with ausgeuebt := 119 } = nein ∧
    taetigkeitsMonate 96 24 = 120 := by decide

open AustrianLawLean.ASVG.Invaliditaet255 in
/-- **Frage:** Ich habe nie einen Beruf erlernt: Wann gelte ich in Österreich als invalid?
    **Antwort:** Wenn Sie durch keine zumutbare Arbeit mehr die Hälfte des üblichen Entgelts verdienen können. Ab 50 gibt es
    zusätzlich eine Härtefallregel: ein Jahr arbeitslos gemeldet, 360 Versicherungsmonate (davon 240 Beitragsmonate aus Arbeit), nur
    noch leichte Tätigkeiten im Sitzen und in einem Jahr kein passender Arbeitsplatz (§ 255 Abs 3 und 3a ASVG). -/
theorem frage_ohne_beruf :
    invalid ⟨2026, 3, 1⟩ { musterFall with unterHaelfteEntgelt := ja } = ja ∧ haertefall ⟨2026, 5, 1⟩ musterHaertefall = ja ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with versicherungsmonate := 359 } = nein := by decide

open AustrianLawLean.ASVG.Invaliditaetspension254 in
/-- **Frage:** Darf ich in Österreich neben der Invaliditätspension arbeiten?
    **Antwort:** Ja. Verdienen Sie mehr als die Geringfügigkeitsgrenze, wird die Pension für diesen Monat zur Anteilspension. Sie wird
    gekürzt, sobald Pension und Verdienst zusammen 2026 mehr als 1 599,99 Euro sind, höchstens um die halbe Pension (§ 254 Abs 6 und 7
    ASVG). -/
theorem frage_arbeiten :
    istAnteilspension 100000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 = true ∧
    anteilspension 2026 100000 59999 = some 10000000 ∧ anteilspension 2026 200000 1000000 = some 10000000 := by decide

open AustrianLawLean.ASVG.Invaliditaetspension254 in
/-- **Frage:** Bekomme ich in Österreich zuerst eine Umschulung statt der Invaliditätspension?
    **Antwort:** Wenn Sie Anspruch auf zumutbare und zweckmäßige berufliche Rehabilitation haben, gibt es keine Invaliditätspension.
    Das gilt für alle, die ab dem 1. Jänner 2014 fünfzig geworden sind. Für Ältere gilt altes Recht, das hier offen bleibt (§§ 253e, 254
    ASVG). -/
theorem frage_umschulung :
    anspruch { muster with rechtsanspruchRehabilitation := ja } = nein ∧ anspruch muster = ja ∧
    anspruch { muster with geburtstag := ⟨1962, 1, 1⟩ } = offen := by decide

open AustrianLawLean.ASVG.Witwenpension258 in
/-- **Frage:** Wir haben erst geheiratet, als mein Mann schon in Pension war: Wie lange bekomme ich in Österreich die Witwenpension?
    **Antwort:** Oft nur 30 Monate. Unbefristet ist sie etwa nach drei Ehejahren bei höchstens 20 Jahren Altersunterschied, nach fünf bei
    höchstens 25 und nach zehn auch darüber, oder wenn ein gemeinsames Kind geboren wurde (§ 258 Abs 2 und 3 ASVG). -/
theorem frage_spaete_heirat :
    befristet musterPensionistenehe = nein ∧ befristet { musterPensionistenehe with ehemonate := 35 } = ja ∧
    befristet { musterPensionistenehe with ehemonate := 12, kindInEhe := true } = nein := by decide +kernel

open AustrianLawLean.ASVG.Witwenpension258 in
/-- **Frage:** Ich bin in Österreich geschieden, und mein früherer Mann ist gestorben: Bekomme ich eine Pension?
    **Antwort:** Nur, wenn er Ihnen Unterhalt zu zahlen hatte oder gezahlt hat und Sie nicht wieder geheiratet haben. Es genügt ein Urteil,
    ein Vergleich oder ein Vertrag vor der Scheidung mit bestimmter Höhe. Ohne solchen Titel braucht es regelmäßige Zahlungen mindestens im
    letzten Jahr und eine Ehe von zehn Jahren (§ 258 Abs 4 ASVG). -/
theorem frage_geschieden_witwenpension :
    geschiedenAnspruch musterGeschieden = ja ∧ geschiedenAnspruch { musterGeschieden with neueEhe := true } = nein ∧
    geschiedenAnspruch { musterGeschieden with titel := none, regelmaessigGeleistetImLetztenJahr := ja, ehemonate := 120 } = ja := by decide

open AustrianLawLean.ASVG.Witwenpension258 in
/-- **Frage:** Meine befristete Witwenpension in Österreich läuft aus: Kann sie weitergehen?
    **Antwort:** Ja, wenn Sie dann wie eine invalide Person nach § 255 Abs 3 ASVG anzusehen sind. Den Antrag müssen Sie spätestens drei
    Monate nach dem Wegfall stellen (§ 258 Abs 2 ASVG). -/
theorem frage_weitergewaehrung :
    weitergewaehrung ⟨2028, 7, 31⟩ ja ⟨2028, 10, 31⟩ = ja ∧ weitergewaehrung ⟨2028, 7, 31⟩ ja ⟨2028, 11, 3⟩ = nein := by decide +kernel

end AustrianLawLean.Fragen.InvaliditaetWitwenpension
