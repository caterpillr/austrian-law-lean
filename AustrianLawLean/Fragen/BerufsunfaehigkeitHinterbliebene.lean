import AustrianLawLean.ASVG.Berufsunfaehigkeit273
import AustrianLawLean.ASVG.Witwenpensionsausmass264
import AustrianLawLean.ASVG.HinterbliebeneAbfindung266
import AustrianLawLean.ASVG.Kinderzuschuss262

/-!
# Fragen: Berufsunfähigkeit und Pension für Hinterbliebene in Österreich

Beispielfragen an die Module zu §§ 262, 264 bis 266, 269 und 273 ASVG. Die Antworten gelten im Modell (siehe Dateikopf der Module), nicht
für jeden Fall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsunfaehigkeitHinterbliebene

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Berufsunfähigkeit -/

open AustrianLawLean.ASVG.Berufsunfaehigkeit273 in
/-- **Frage:** Ich arbeite in Österreich im Büro und kann nicht mehr: Wann bin ich berufsunfähig?
    **Antwort:** Es kommt auf Ihre Monate an. Haben Sie in den letzten 15 Jahren mindestens 90 Monate als Angestellte oder im erlernten
    Beruf gearbeitet (bei kurzem Berufsleben weniger), genügt, dass Ihre Arbeitsfähigkeit unter die Hälfte einer gesunden Person mit ähnlicher Ausbildung gesunken ist. Sonst
    zählt, ob Sie durch eine zumutbare Arbeit noch die Hälfte des üblichen Entgelts verdienen können. Für die Pension braucht es auch die
    Wartezeit und eine voraussichtlich dauerhafte Einschränkung (§§ 271, 273 ASVG). -/
theorem frage_berufsunfaehig :
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with unterHaelfteBeruf := ja } = ja ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with monateAngestellt := 89, unterHaelfteBeruf := ja } = nein ∧
    berufsunfaehig ⟨2026, 3, 1⟩ { musterFall with monateAngestellt := 89, unterHaelfteEntgelt := ja } = ja ∧
    anspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ musterBu nein nein true false false = nein := by decide

/-! ## Witwenpension und Waisenpension -/

open AustrianLawLean.ASVG.Witwenpensionsausmass264 in
/-- **Frage:** Mein Ehemann ist in Österreich gestorben, und ich verdiene selbst: Wie hoch ist die Witwenpension?
    **Antwort:** Zwischen 0 und 60 Prozent seiner Pension. Verglichen wird Ihr Einkommen der letzten zwei Kalenderjahre mit seinem. Bei
    gleichem Einkommen sind es 40 Prozent, bei halb so viel wie er 55 Prozent, bei doppelt so viel 10 Prozent. War sein Einkommen zuletzt wegen
    Krankheit oder Arbeitslosigkeit niedriger, zählen vier Jahre, wenn das für Sie günstiger ist (§ 264 ASVG). -/
theorem frage_witwenpension_hoehe :
    hundertsatz 2000 2000 = some 40 ∧ hundertsatz 1000 2000 = some 55 ∧ hundertsatz 4000 2000 = some 10 ∧
    hundertsatz 0 2000 = some 60 ∧ hundertsatz 6000 2000 = some 0 ∧ grundlageVerstorben 48000 144000 ja = some 3000 := by decide +kernel

open AustrianLawLean.ASVG.Witwenpensionsausmass264 in
/-- **Frage:** Meine Witwenpension in Österreich ist klein, und ich habe kaum eigenes Einkommen: Wird sie erhöht?
    **Antwort:** Oft ja. Erreichen Ihr Einkommen und die Witwenpension zusammen nicht den Schutzbetrag (2027: 2 705,67 Euro im Monat), steigt
    der Prozentsatz, höchstens auf 60. Mehr als 60 Prozent der Pension Ihres Mannes gibt es so nicht (§ 264 Abs 6 ASVG). -/
theorem frage_witwenpension_schutz :
    schutzbetrag 2027 = some 270567 ∧ erhoehterSatz 200000 100000 270567 40 = 60 ∧ erhoehterSatz 100000 0 270567 40 = 60 ∧
    erhoehterSatz 200000 200000 270567 40 = 40 := by decide +kernel

open AustrianLawLean.ASVG.HinterbliebeneAbfindung266 AustrianLawLean.ASVG.Kindeseigenschaft in
/-- **Frage:** Wie hoch ist die Waisenpension in Österreich, und wie lange gibt es sie?
    **Antwort:** Ohne besondere Zuschläge 24 Prozent der Pension des verstorbenen Elternteils, sind beide Elternteile tot, 36 Prozent. Sie
    läuft bis 18. Danach gibt es sie auf Antrag, zum Beispiel in einer Ausbildung bis 27 (§§ 260, 266 ASVG). -/
theorem frage_waisenpension :
    waisenpension 200000 0 .einfach = 48000 ∧ waisenpension 200000 0 .doppelt = 72000 ∧
    anspruchWaise (ohneGrund 17) false false nein = ja ∧ anspruchWaise (lernend 26) false true nein = ja ∧
    anspruchWaise (lernend 27) false true nein = nein := by decide +kernel

open AustrianLawLean.ASVG.HinterbliebeneAbfindung266 in
/-- **Frage:** Ich heirate in Österreich wieder: Was passiert mit meiner Witwenpension?
    **Antwort:** Sie endet, und Sie bekommen als Abfertigung das 35fache der monatlichen Witwenpension, außer die Pension war befristet. Endet
    die neue Ehe ohne Ihr überwiegendes Verschulden, kann die Pension auf Antrag wieder aufleben, frühestens nach zweieinhalb Jahren. Einkünfte
    aus der neuen Ehe werden angerechnet (§ 265 ASVG). -/
theorem frage_wieder_heiraten :
    abfertigung false 100000 = some 3500000 ∧ abfertigung true 100000 = none ∧
    wiederaufleben .scheidung true false false = true ∧ wiederaufleben .scheidung true true false = false ∧
    wiederauflebenAb 24010 24000 = 24031 ∧ nachAnrechnung 150000 100000 = 50000 := by decide +kernel

/-! ## Kinderzuschuss und Abfindung -/

open AustrianLawLean.ASVG.Kinderzuschuss262 in
/-- **Frage:** Gibt es in Österreich zur Pension einen Zuschlag für Kinder?
    **Antwort:** Ja, zur Alters-, Invaliditäts- und Berufsunfähigkeitspension 29,07 Euro im Monat je Kind. Je Kind gibt es ihn nur einmal, ab
    18 nur mit Grund und auf Antrag (§ 262 ASVG). -/
theorem frage_kinderzuschuss :
    anspruch .alterspension (AustrianLawLean.ASVG.Kindeseigenschaft.ohneGrund 17) false nein = ja ∧
    anspruch .berufsunfaehigkeitspension (AustrianLawLean.ASVG.Kindeseigenschaft.ohneGrund 17) false nein = ja ∧
    anspruch .alterspension (AustrianLawLean.ASVG.Kindeseigenschaft.ohneGrund 18) true nein = nein ∧
    monatlich 1 0 = 2907 ∧ monatlich 1 1 = 0 := by decide

open AustrianLawLean.ASVG.HinterbliebeneAbfindung266 in
/-- **Frage:** Mein Partner ist in Österreich gestorben, aber die Wartezeit war nicht erfüllt: Gibt es wenigstens etwas?
    **Antwort:** Ja, für Ehegatten, eingetragene Partner und Kinder gibt es eine Abfindung, wenn mindestens ein Beitragsmonat vorliegt. Sie
    beträgt das Sechsfache der Bemessungsgrundlage, bei weniger als sechs Versicherungsmonaten die Summe der Beitragsgrundlagen. Lebensgefährten
    ohne Eintragung nennt das Gesetz nicht (§ 269 ASVG). -/
theorem frage_asvg_abfindung :
    fall true false true 1 false = some .ohneWartezeit ∧ fall true false true 0 false = none ∧
    abfindungHoehe .ohneWartezeit 200000 6 999 = 1200000 ∧ abfindungHoehe .ohneWartezeit 200000 5 999000 = 999000 := by decide

end AustrianLawLean.Fragen.BerufsunfaehigkeitHinterbliebene
