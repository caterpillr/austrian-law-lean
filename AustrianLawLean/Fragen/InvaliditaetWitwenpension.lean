import AustrianLawLean.ASVG.Invaliditaet255
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.ASVG.Pensionsanfall86
import AustrianLawLean.ASVG.Bemessungsgrundlage242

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
    Für die Pension braucht es außerdem weitere Voraussetzungen, etwa die Wartezeit (§§ 254, 255 ASVG). Für Angestellte gilt stattdessen
    die Berufsunfähigkeit (§ 273 ASVG); dafür brauchen Sie keine Lehre, es zählen auch die Monate als Angestellte. -/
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
/-- **Frage:** Ich habe weder einen Beruf erlernt noch angelernt: Wann gelte ich in Österreich als invalid?
    **Antwort:** Wenn Sie durch keine zumutbare Arbeit mehr die Hälfte des üblichen Entgelts verdienen können. Ab 50 gibt es eine
    Härtefallregel (ein Jahr arbeitslos gemeldet, 360 Versicherungsmonate, nur noch leichte Arbeit im Sitzen, kein passender
    Arbeitsplatz), ab 60 zählt die Tätigkeit, die Sie lange ausgeübt haben (§ 255 Abs 3, 3a und 4 ASVG). -/
theorem frage_ohne_beruf :
    invalid ⟨2026, 3, 1⟩ { musterFall with unterHaelfteEntgelt := ja } = ja ∧ haertefall ⟨2026, 5, 1⟩ musterHaertefall = ja ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with versicherungsmonate := 359 } = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with ausgeuebt := 120 } = ja := by decide

open AustrianLawLean.ASVG.Invaliditaetspension254 AustrianLawLean.ASVG.Pensionsanfall86 in
/-- **Frage:** Darf ich in Österreich neben der Invaliditätspension arbeiten?
    **Antwort:** Nicht in der Arbeit, wegen der Sie als invalid gelten: Diese müssen Sie vorher aufgeben oder karenzieren (Ausnahme:
    Pflegegeld ab Stufe 3). Andere Arbeit ist möglich; über der Geringfügigkeitsgrenze wird die Pension für diesen Monat zur
    Anteilspension. Gekürzt wird, wenn Pension und Verdienst 2026 zusammen mehr als 1 599,99 Euro sind, höchstens um die halbe Pension
    (§§ 86, 254 ASVG). -/
theorem frage_arbeiten :
    taetigkeitAufgegebenGenug false 0 = false ∧ taetigkeitAufgegebenGenug false 3 = true ∧
    anteilspension 2026 400000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 = some 40000000 ∧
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
    **Antwort:** Oft nur 30 Monate. Sind Sie beim Tod noch keine 35, braucht es zehn Ehejahre. Ab 35 braucht es drei Ehejahre bei
    höchstens 20 Jahren Altersunterschied, fünf bei höchstens 25, zehn darüber. Unbefristet ist sie auch etwa, wenn ein gemeinsames
    Kind geboren wurde (§ 258 Abs 2 und 3 ASVG). -/
theorem frage_spaete_heirat :
    befristet musterPensionistenehe = nein ∧ befristet { musterPensionistenehe with ehemonate := 35 } = ja ∧
    befristet { musterPensionistenehe with ehemonate := 12, kindInEhe := true } = nein ∧
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1996, 6, 1⟩, geburtVerstorben := ⟨1977, 6, 1⟩ } = ja ∧
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1996, 6, 1⟩, geburtVerstorben := ⟨1977, 6, 1⟩, ehemonate := 120 } = nein := by
  decide +kernel

open AustrianLawLean.ASVG.Witwenpension258 in
/-- **Frage:** Ich bin in Österreich geschieden, und mein früherer Mann ist gestorben: Bekomme ich eine Pension?
    **Antwort:** Nur, wenn er Ihnen Unterhalt zu zahlen hatte oder gezahlt hat und Sie nicht wieder geheiratet haben. Als Titel zählen ein
    Urteil, ein Vergleich oder ein Vertrag vor der Scheidung mit bestimmter Höhe; sonst braucht es regelmäßige Zahlungen mindestens im
    letzten Jahr und zehn Jahre Ehe. Dazu kommen die Wartezeit und allenfalls eine Befristung, auch durch einen befristeten Unterhalt
    (§ 258 Abs 4 ASVG). -/
theorem frage_geschieden_witwenpension :
    geschiedenAnspruch musterGeschieden = ja ∧ geschiedenAnspruch { musterGeschieden with neueEhe := true } = nein ∧
    geschiedenAnspruch { musterGeschieden with titel := none, regelmaessigGeleistetImLetztenJahr := ja, ehemonate := 120 } = ja := by decide

open AustrianLawLean.ASVG.Witwenpension258 in
/-- **Frage:** Meine befristete Witwenpension in Österreich läuft aus: Kann sie weitergehen?
    **Antwort:** Ja, wenn Sie dann wie eine invalide Person nach § 255 Abs 3 ASVG anzusehen sind, und das voraussichtlich dauerhaft. Den Antrag müssen Sie spätestens drei
    Monate nach dem Wegfall stellen (§ 258 Abs 2 ASVG). Warten Sie nicht auf das letzte mögliche Datum: Stellen Sie ihn spätestens am
    selben Kalendertag drei Monate nach dem letzten Tag der Pension. -/
theorem frage_weitergewaehrung :
    weitergewaehrung ⟨2028, 7, 31⟩ ja ja ⟨2028, 10, 31⟩ = ja ∧ weitergewaehrung ⟨2028, 7, 31⟩ ja ja ⟨2028, 11, 3⟩ = nein ∧
    weitergewaehrung ⟨2028, 7, 31⟩ ja nein ⟨2028, 10, 31⟩ = nein := by decide +kernel

open AustrianLawLean.ASVG.Bemessungsgrundlage242 in
/-- **Frage:** Kann ich meine Schwerarbeitszeiten in Österreich schon vor der Pension feststellen lassen?
    **Antwort:** Ja, auf Antrag, aber frühestens zehn Jahre vor Ihrem frühesten Antrittsalter. Außerdem muss anzunehmen sein, dass Sie die
    Voraussetzungen vor dem Regelpensionsalter erfüllen. Auch Ihre Versicherungszeiten können Sie feststellen lassen (§ 247 ASVG). -/
theorem frage_schwerarbeit_feststellen :
    schwerarbeitFeststellen ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ ja = ja ∧ schwerarbeitFeststellen ⟨2027, 2, 28⟩ ⟨2037, 3, 1⟩ ja = nein ∧
    feststellungStichtag (some ⟨2027, 3, 2⟩) = some ⟨2027, 4, 1⟩ := by decide

end AustrianLawLean.Fragen.InvaliditaetWitwenpension
